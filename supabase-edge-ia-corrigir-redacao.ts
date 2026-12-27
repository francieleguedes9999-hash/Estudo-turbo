// Edge Function: ia-corrigir-redacao (Estudo Turbo) — VERSÃO COM VISÃO
//
// POR QUE TROCAR A ATUAL (testado em 2026-12-26): a função atual ignora a
// foto. Sem "texto" ela devolve 400 "texto é obrigatório"; com texto,
// corrige só esse texto e não devolve textoTranscrito. No app, esse texto
// era a leitura do OCR local (Tesseract, feito para texto impresso), que
// troca palavras da letra manuscrita — a correção saía sobre palavras
// erradas, como a Franciele relatou.
//
// Esta versão:
// - acao "corrigir_redacao_foto": lê a foto com IA de visão (Gemini,
//   chave que já está nos segredos), transcreve em duas passadas
//   (linha por linha + conferência palavra por palavra, [ilegível] em
//   vez de chute, sem corrigir/inventar), devolve textoTranscrito e
//   corrige a partir dessa transcrição.
// - Sem acao (texto digitado): corrige como antes.
// - acao "gerar_temas": 2 temas com 2 textos motivadores cada.
// - acao "ideias_do_que_colocar": ideias no formato que o app lê.
//
// COMO PUBLICAR (painel do Supabase do app, projeto lhndwituyzxuvubsxhck):
// Edge Functions > ia-corrigir-redacao > Edit/Code: apagar o código
// atual, colar este arquivo inteiro e Deploy. Manter Verify JWT como está.
//
// CONTRATO COM O APP (index.html):
// - Foto: {acao:"corrigir_redacao_foto", fotos:[dataUrl original,
//   dataUrl realçada, ...], tipo, tema, cargo, nivel, banca, concurso}
//   -> {textoTranscrito, nota, notaMax, competencias[], pontosFortes[],
//       ajustes[], comentario, ideias{...}}
// - Texto: {texto, tipo, tema, cargo, nivel, banca, concurso}
//   -> mesma correção, sem textoTranscrito.
// - Temas: {acao:"gerar_temas", tipo, banca, cargo, concurso}
//   -> {temas:[{tema, textosMotivadores:[t1,t2]}]}

const cors = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

function json(body: unknown, status = 200) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...cors, "Content-Type": "application/json" },
  });
}

function segredo(...nomes: string[]): string {
  for (const n of nomes) {
    const v = Deno.env.get(n);
    if (v && v.trim()) return v.trim();
  }
  return "";
}

async function comTimeout(url: string, opts: RequestInit, ms: number): Promise<Response> {
  const ctrl = new AbortController();
  const t = setTimeout(() => ctrl.abort(), ms);
  try {
    return await fetch(url, { ...opts, signal: ctrl.signal });
  } finally {
    clearTimeout(t);
  }
}

function extrairJson(texto: string): any {
  const limpo = String(texto || "").replace(/```json|```/g, "").trim();
  try { return JSON.parse(limpo); } catch (_) { /* tenta recortar */ }
  const ini = limpo.indexOf("{"), fim = limpo.lastIndexOf("}");
  if (ini >= 0 && fim > ini) {
    try { return JSON.parse(limpo.slice(ini, fim + 1)); } catch (_) { /* nada */ }
  }
  return null;
}

// ---- Rodízio inteligente de IAs (2026-12-27) ----
// Provedores: Gemini, Gemini 2, Groq, Groq 2, Cloudflare Workers AI,
// NVIDIA e OpenRouter. Chaves SOMENTE nos segredos do Supabase:
// GEMINI_API_KEY, GEMINI2_API_KEY, GROQ_API_KEY, GROQ2_API_KEY,
// CLOUDFLARE_API_TOKEN + CLOUDFLARE_ACCOUNT_ID, NVIDIA_API_KEY,
// OPENROUTER_API_KEY. Modelos opcionais: GEMINI_MODEL, GEMINI2_MODEL,
// GROQ_MODEL, GROQ2_MODEL, CLOUDFLARE_MODEL, NVIDIA_MODEL, OPENROUTER_MODEL.
//
// Inteligência do rodízio:
// - começo ponderado (quem tem mais cota/qualidade começa mais vezes,
//   sem queimar sempre a mesma chave): Gemini 30, Gemini2 25, Groq 20,
//   Groq2 15, Cloudflare 12, NVIDIA 10, OpenRouter 5 (último recurso);
// - se o primeiro falhar/limitar/devolver curto, cai para os demais em
//   ordem de peso; 429/402 põe o provedor em descanso nesta instância
//   (10 min), chave recusada 60 min, erro 5xx 1 min;
// - timeout curto por provedor para o usuário não esperar um travado.
type OpcoesIA = { temperatura?: number; maxTokens?: number; timeoutMs?: number };
type ProvedorIA = {
  nome: string; peso: number;
  gerar: (prompt: string, sistema: string, op?: OpcoesIA) => Promise<string>;
};
const descansoIA = new Map<string, number>();
function descansarIA(nome: string, erro: string) {
  const ms = /HTTP (429|402)/.test(erro) ? 10 * 60_000
    : /HTTP (401|403)/.test(erro) ? 60 * 60_000
    : /HTTP 5\d\d|abort|timeout/i.test(erro) ? 60_000 : 0;
  if (ms) descansoIA.set(nome, Date.now() + ms);
}
function ordemRodizioIA(lista: ProvedorIA[]): ProvedorIA[] {
  const agora = Date.now();
  const vivos = lista.filter((p) => (descansoIA.get(p.nome) || 0) <= agora);
  const pool = vivos.length ? vivos : lista;
  const total = pool.reduce((s, p) => s + p.peso, 0);
  let sorteio = Math.random() * total;
  let primeiro = pool[0];
  for (const p of pool) { sorteio -= p.peso; if (sorteio <= 0) { primeiro = p; break; } }
  const resto = pool.filter((p) => p !== primeiro).sort((a, b) => b.peso - a.peso);
  const dormindo = lista.filter((p) => !pool.includes(p));
  return [primeiro, ...resto, ...dormindo];
}
function provedorCompativelIA(nome: string, peso: number, url: string, key: string, model: string, extraHeaders: Record<string, string> = {}): ProvedorIA {
  return {
    nome, peso,
    gerar: async (prompt, sistema, op = {}) => {
      const r = await comTimeout(url, {
        method: "POST",
        headers: { "Content-Type": "application/json", "Authorization": `Bearer ${key}`, ...extraHeaders },
        body: JSON.stringify({
          model, temperature: op.temperatura ?? 0.2,
          max_tokens: Math.min(op.maxTokens ?? 6000, 8192),
          messages: [
            { role: "system", content: sistema },
            { role: "user", content: prompt },
          ],
        }),
      }, op.timeoutMs ?? 35000);
      if (!r.ok) throw new Error(`HTTP ${r.status}`);
      const d = await r.json();
      const texto = String(
        d?.choices?.[0]?.message?.content || d?.result?.response || d?.response || "",
      ).trim();
      if (!texto) throw new Error("resposta vazia");
      return texto;
    },
  };
}
function provedorGeminiIA(nome: string, peso: number, key: string, modelEnv: string): ProvedorIA {
  return {
    nome, peso,
    gerar: (prompt, sistema, op = {}) =>
      geminiComChaveIA(key, [{ text: sistema + "\n\n" + prompt }], op.temperatura ?? 0.2, modelEnv, op.timeoutMs ?? 40000),
  };
}
async function geminiComChaveIA(key: string, parts: unknown[], temperature: number, modelEnv = "GEMINI_MODEL", timeoutMs = 60000): Promise<string> {
  const modelos = [...new Set([
    segredo(modelEnv) || segredo("GEMINI_MODEL") || "gemini-3.5-flash-lite",
    "gemini-2.5-flash-lite",
  ])];
  let ultimoErro = "";
  for (const model of modelos) {
    const r = await comTimeout(
      `https://generativelanguage.googleapis.com/v1beta/models/${model}:generateContent`,
      {
        method: "POST",
        headers: { "Content-Type": "application/json", "x-goog-api-key": key },
        body: JSON.stringify({
          contents: [{ parts }],
          generationConfig: { temperature, maxOutputTokens: 8192 },
        }),
      },
      timeoutMs,
    );
    if (!r.ok) {
      ultimoErro = `HTTP ${r.status}`;
      if (r.status !== 404 && r.status !== 429) break;
      continue;
    }
    const d = await r.json();
    const texto = String(d?.candidates?.[0]?.content?.parts?.map((p: any) => p.text || "").join("") || "").trim();
    if (texto) return texto;
    ultimoErro = "resposta vazia";
  }
  throw new Error(ultimoErro || "sem resposta");
}
function provedoresIA(): ProvedorIA[] {
  const lista: ProvedorIA[] = [];
  const geminiKey = segredo("GEMINI_API_KEY", "GOOGLE_GEMINI_API_KEY", "GOOGLE_API_KEY", "GEMINI_KEY");
  if (geminiKey) lista.push(provedorGeminiIA("gemini", 30, geminiKey, "GEMINI_MODEL"));
  const gemini2Key = segredo("GEMINI2_API_KEY", "GEMINI_API_KEY_2", "GOOGLE_GEMINI_API_KEY_2", "GEMINI_KEY_2");
  if (gemini2Key && gemini2Key !== geminiKey) lista.push(provedorGeminiIA("gemini2", 25, gemini2Key, "GEMINI2_MODEL"));
  const groqKey = segredo("GROQ_API_KEY", "GROQ_KEY", "GROQ_TOKEN");
  if (groqKey) lista.push(provedorCompativelIA("groq", 20,
    "https://api.groq.com/openai/v1/chat/completions", groqKey,
    segredo("GROQ_MODEL") || "llama-3.3-70b-versatile"));
  const groq2Key = segredo("GROQ2_API_KEY", "GROQ_API_KEY_2", "GROQ_KEY_2", "GROQ_TOKEN_2");
  if (groq2Key && groq2Key !== groqKey) lista.push(provedorCompativelIA("groq2", 15,
    "https://api.groq.com/openai/v1/chat/completions", groq2Key,
    segredo("GROQ2_MODEL") || segredo("GROQ_MODEL") || "llama-3.3-70b-versatile"));
  const cfToken = segredo("CLOUDFLARE_API_TOKEN", "CLOUDFLARE_API_KEY", "CLOUDFLARE_TOKEN");
  const cfConta = segredo("CLOUDFLARE_ACCOUNT_ID", "CLOUDFLARE_CONTA_ID");
  if (cfToken && cfConta) lista.push(provedorCompativelIA("cloudflare", 12,
    `https://api.cloudflare.com/client/v4/accounts/${cfConta}/ai/v1/chat/completions`, cfToken,
    segredo("CLOUDFLARE_MODEL") || "@cf/meta/llama-3.3-70b-instruct-fp8-fast"));
  const nvidiaKey = segredo("NVIDIA_API_KEY", "NVIDIA_KEY", "NVIDIA_TOKEN");
  if (nvidiaKey) lista.push(provedorCompativelIA("nvidia", 10,
    "https://integrate.api.nvidia.com/v1/chat/completions", nvidiaKey,
    segredo("NVIDIA_MODEL") || "meta/llama-3.3-70b-instruct"));
  const openrouterKey = segredo("OPENROUTER_API_KEY", "OPENROUTER_KEY", "OPENROUTER_TOKEN");
  if (openrouterKey) lista.push(provedorCompativelIA("openrouter", 5,
    "https://openrouter.ai/api/v1/chat/completions", openrouterKey,
    segredo("OPENROUTER_MODEL") || "meta-llama/llama-3.3-70b-instruct:free",
    { "HTTP-Referer": "https://estudo-turbo-30.vercel.app", "X-Title": "Estudo Turbo IA" }));
  return lista;
}
async function gerarTextoRodizioIA(
  prompt: string, sistema: string, minChars = 80, op: OpcoesIA = {},
): Promise<{ texto: string; provedor: string }> {
  const provedores = provedoresIA();
  if (!provedores.length) throw new Error("Nenhuma chave de IA nos segredos do Supabase");
  const erros: string[] = [];
  for (const p of ordemRodizioIA(provedores)) {
    try {
      const texto = await p.gerar(prompt, sistema, op);
      if (texto.length > minChars) return { texto, provedor: p.nome };
      erros.push(`${p.nome} resposta curta`);
    } catch (e) {
      const msg = String(e).slice(0, 80);
      descansarIA(p.nome, msg);
      erros.push(`${p.nome} ${msg}`);
    }
  }
  throw new Error("Rodízio de IAs não respondeu agora: " + erros.join("; "));
}

async function gerarTexto(prompt: string, sistema: string): Promise<string> {
  return (await gerarTextoRodizioIA(prompt, sistema, 80, { temperatura: 0.2, maxTokens: 6000 })).texto;
}
// Visão (foto): só Gemini lê imagem aqui; tenta chave 1 e depois chave 2.
async function gemini(parts: unknown[], temperature: number): Promise<string> {
  const chaves: [string, string][] = [];
  const k1 = segredo("GEMINI_API_KEY", "GOOGLE_GEMINI_API_KEY", "GOOGLE_API_KEY", "GEMINI_KEY");
  const k2 = segredo("GEMINI2_API_KEY", "GEMINI_API_KEY_2", "GOOGLE_GEMINI_API_KEY_2", "GEMINI_KEY_2");
  if (k1) chaves.push([k1, "GEMINI_MODEL"]);
  if (k2 && k2 !== k1) chaves.push([k2, "GEMINI2_MODEL"]);
  if (!chaves.length) throw new Error("sem chave Gemini");
  let ultimo = "";
  for (const [key, modelEnv] of chaves) {
    try { return await geminiComChaveIA(key, parts, temperature, modelEnv, 90000); }
    catch (e) { ultimo = String(e).slice(0, 80); }
  }
  throw new Error("Gemini não respondeu: " + ultimo);
}

// ---- Visão: transcrição manuscrita fiel, em duas passadas ----
const PROMPT_TRANSCRICAO =
  "TRANSCRIÇÃO MANUSCRITA — faça em duas passadas. " +
  "Passada 1: leia a foto linha por linha, de cima para baixo, e transcreva EXATAMENTE o que está escrito, " +
  "palavra por palavra, incluindo título, acentos, pontuação, erros de ortografia e gramática e quebras de parágrafo. " +
  "Não corrija, não complete, não troque por sinônimo e não invente palavra nenhuma. " +
  "Passada 2: releia a foto conferindo cada palavra transcrita contra a letra; se uma palavra estiver realmente " +
  "ilegível, escreva [ilegível] no lugar dela em vez de chutar. " +
  "Se forem enviadas duas versões da mesma foto (original e realçada em preto e branco), são a MESMA redação: " +
  "use a realçada para enxergar os traços e a original para confirmar. Se houver mais de uma página, transcreva " +
  "na ordem, sem repetir página. Retorne SOMENTE a transcrição final, sem comentários.";

function parteImagem(dataUrl: string): unknown | null {
  const m = String(dataUrl || "").match(/^data:(image\/[a-zA-Z0-9.+-]+);base64,(.+)$/);
  if (!m) return null;
  return { inlineData: { mimeType: m[1], data: m[2] } };
}

async function transcreverFoto(fotos: string[]): Promise<string> {
  const partes: unknown[] = [{ text: PROMPT_TRANSCRICAO }];
  for (const f of fotos.slice(0, 6)) {
    const p = parteImagem(f);
    if (p) partes.push(p);
  }
  if (partes.length < 2) throw new Error("foto inválida");
  // Temperatura 0: transcrição não é lugar de criatividade.
  const texto = await gemini(partes, 0);
  const limpo = texto.replace(/```[a-z]*|```/g, "").trim();
  if (limpo.split(/\s+/).length < 20) throw new Error("transcrição curta demais");
  return limpo;
}

// ---- Correção ----
function promptCorrecao(d: any, texto: string): string {
  const tipo = String(d.tipo || "enem");
  const ehEnem = /enem/i.test(tipo);
  return (
    `Corrija esta redação ${ehEnem ? "do ENEM (5 competências, nota de 0 a 1000, cada competência de 0 a 200)" : "de concurso público (nota de 0 a 100)"}. ` +
    (d.tema ? `Tema proposto: "${d.tema}". ` : "") +
    (d.cargo ? `Cargo: ${d.cargo}. ` : "") +
    (d.banca ? `Banca: ${d.banca}. ` : "") +
    "Fale direto com a pessoa (use \"você\", nunca \"o candidato\"). " +
    "Responda SOMENTE em JSON válido, sem markdown, neste formato exato: " +
    `{"nota":${ehEnem ? 640 : 64},"notaMax":${ehEnem ? 1000 : 100},` +
    `"competencias":[{"nome":"...","nota":0,"max":${ehEnem ? 200 : 20}}],` +
    `"pontosFortes":["..."],"ajustes":["..."],"comentario":"...",` +
    `"ideias":{"argumentos":["..."],"repertorio":["..."],"exemplos":["..."],` +
    `"propostaIntervencao":["..."],"fraseAbertura":"...","fraseFechamento":"..."}}` +
    "\n\nREDAÇÃO:\n" + texto
  );
}

async function corrigir(d: any, texto: string): Promise<any> {
  const bruto = await gerarTexto(
    promptCorrecao(d, texto),
    "Você corrige redações de ENEM e concurso com rigor e clareza, sem inventar o que a pessoa não escreveu.",
  );
  const r = extrairJson(bruto);
  if (!r || r.nota == null) throw new Error("correção sem nota");
  return r;
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  let d: any = {};
  try { d = await req.json(); } catch (_) { return json({ erro: "JSON inválido" }, 400); }
  const acao = String(d.acao || "");

  try {
    if (acao === "corrigir_redacao_foto" || acao === "transcrever_redacao_foto") {
      const fotos: string[] = Array.isArray(d.fotos) && d.fotos.length
        ? d.fotos
        : [d.imagem || d.foto].filter(Boolean);
      if (!fotos.length) return json({ erro: "foto é obrigatória" }, 400);
      const textoTranscrito = await transcreverFoto(fotos);
      if (acao === "transcrever_redacao_foto") return json({ textoTranscrito });
      const correcao = await corrigir(d, textoTranscrito);
      return json({ ...correcao, textoTranscrito });
    }

    if (acao === "gerar_temas") {
      const bruto = await gerarTexto(
        `Gere 2 temas de redação ${/enem/i.test(String(d.tipo || "")) ? "do ENEM" : "de concurso público"}` +
        (d.cargo ? ` para o cargo ${d.cargo}` : "") + (d.banca ? `, banca ${d.banca}` : "") +
        ". Cada tema com 2 textos motivadores curtos e diferentes. Responda SOMENTE em JSON válido: " +
        `{"temas":[{"tema":"...","textosMotivadores":["...","..."]},{"tema":"...","textosMotivadores":["...","..."]}]}`,
        "Você cria temas de redação atuais e bem formulados.",
      );
      const r = extrairJson(bruto);
      if (!r?.temas?.length) throw new Error("sem temas");
      return json(r);
    }

    if (acao === "ideias_do_que_colocar") {
      const bruto = await gerarTexto(
        "A partir desta redação, retorne ideias do que a pessoa poderia ter colocado. " +
        "Responda SOMENTE em JSON válido: " +
        `{"ideias":{"argumentos":["..."],"repertorio":["..."],"exemplos":["..."],` +
        `"propostaIntervencao":["..."],"fraseAbertura":"...","fraseFechamento":"..."}}` +
        "\n\nREDAÇÃO:\n" + String(d.texto || ""),
        "Você ajuda a melhorar redações com ideias concretas, sem inventar dados.",
      );
      const r = extrairJson(bruto);
      if (!r?.ideias) throw new Error("sem ideias");
      return json(r);
    }

    const texto = String(d.texto || "").trim();
    if (!texto) return json({ erro: "texto é obrigatório" }, 400);
    return json(await corrigir(d, texto));
  } catch (e) {
    return json({ erro: "Não consegui concluir agora. Tente de novo em instantes.", detalhe: String(e).slice(0, 200) }, 502);
  }
});
