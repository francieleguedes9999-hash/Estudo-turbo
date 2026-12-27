// Edge Function: ia-gerar-questoes (Estudo Turbo) — RODÍZIO DE IAs
//
// POR QUE TROCAR A ATUAL (testado em 2026-12-27): pedindo Português /
// Concordância verbal, a função devolveu as mesmas 5 questões guardadas
// de Crase (doBanco:true), ignorando o assunto escolhido, e com mais de
// uma alternativa defensável. A tabela ia_questoes_banco está vazia (0),
// ou seja, a reutilização errada está dentro da função atual.
//
// Esta versão gera SEMPRE questões novas, no assunto pedido, com rodízio
// de provedores nos segredos (Gemini, Gemini2, Groq, Groq2,
// Cloudflare, NVIDIA, OpenRouter; começo ponderado + fallback).
// Não grava em ia_questoes_banco: nada de encher a tabela esvaziada nem
// de devolver questão guardada de outro assunto.
//
// COMO PUBLICAR (painel do Supabase, projeto lhndwituyzxuvubsxhck):
// Edge Functions > ia-gerar-questoes > Edit/Code: apagar o código atual,
// colar este arquivo inteiro e Deploy. Manter Verify JWT como está
// (o app chama logado; sem login continua 401, como hoje).
//
// CONTRATO COM O APP (index.html, qgGerarIA / gerarQuestoesDoTexto):
// - Entrada: {materia, assunto, banca, tipoProva, contexto, tipoQuestao
//   ("multipla"|"ce"), quantidade (5|10|15|20), nivel, idioma}
// - Saída: {questoes:[{pergunta, opcoes:[...], correta:<índice>,
//   explicacao}], doBanco:false, historicoSalvo:false}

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

// ---- Validação: só questão completa, única e no formato do app ----
function validar(bruto: any, tipoQ: string, qtd: number): any[] {
  const arr = Array.isArray(bruto?.questoes) ? bruto.questoes : [];
  const vistas = new Set<string>();
  const out: any[] = [];
  for (const q of arr) {
    const pergunta = String(q?.pergunta || q?.enunciado || "").trim();
    if (pergunta.length < 15) continue;
    const chave = pergunta.toLowerCase().replace(/\s+/g, " ");
    if (vistas.has(chave)) continue;
    let opcoes: string[] = [];
    if (Array.isArray(q?.opcoes)) opcoes = q.opcoes.map((o: any) => String(o ?? "").trim());
    else if (q?.opcoes && typeof q.opcoes === "object") {
      opcoes = ["A", "B", "C", "D", "E"].map((k) => String(q.opcoes[k] ?? "").trim());
    } else if (Array.isArray(q?.alternativas)) {
      opcoes = q.alternativas.map((o: any) => String(o ?? "").trim());
    }
    opcoes = opcoes.map((o) => o.replace(/^\s*[A-E]\)\s*/, "").trim());
    let correta = q?.correta ?? q?.gabarito;
    if (tipoQ === "ce") {
      if (typeof correta === "string") {
        if (/^(certo|true|verdadeiro|c)$/i.test(correta.trim())) correta = 0;
        else if (/^(errado|false|falso|e)$/i.test(correta.trim())) correta = 1;
      }
      if (correta !== 0 && correta !== 1) continue;
      opcoes = ["Certo", "Errado"];
    } else {
      if (typeof correta === "string" && /^[A-E]$/i.test(correta.trim())) {
        correta = "ABCDE".indexOf(correta.trim().toUpperCase());
      }
      if (!Number.isInteger(correta) || correta < 0 || correta > 4) continue;
      if (opcoes.length !== 5 || opcoes.some((o) => o.length < 1)) continue;
      if (new Set(opcoes.map((o) => o.toLowerCase())).size !== 5) continue;
    }
    const explicacao = String(q?.explicacao || "").trim();
    if (explicacao.length < 20) continue;
    vistas.add(chave);
    out.push({ pergunta, opcoes, correta, explicacao });
    if (out.length >= qtd) break;
  }
  return out;
}

function promptGeracao(d: any, qtd: number, tipoQ: string): string {
  const materia = String(d.materia || "Conhecimentos gerais");
  const assunto = String(d.assunto || "Conhecimentos gerais");
  const contexto = String(d.contexto || "").slice(0, 6000);
  return (
    `Gere EXATAMENTE ${qtd} questões NOVAS de concurso público, todas sobre o assunto "${assunto}" ` +
    `da matéria "${materia}"` +
    (d.banca ? `, no estilo da banca ${d.banca}` : "") +
    (d.tipoProva ? `, tipo de prova ${d.tipoProva}` : "") +
    (d.nivel ? `, nível ${d.nivel}` : "") +
    (d.idioma && !/^pt/i.test(String(d.idioma)) ? `, no idioma ${d.idioma}` : ", em português do Brasil") +
    ". " +
    (contexto
      ? `Baseie-se SOMENTE neste trecho de estudo:\n"""\n${contexto}\n"""\n`
      : "") +
    (tipoQ === "ce"
      ? "Cada questão é um item para julgar CERTO ou ERRADO (opcoes: [\"Certo\",\"Errado\"], correta: 0 para Certo, 1 para Errado), misturando itens certos e errados. "
      : "Cada questão tem 5 alternativas (A a E, sem a letra no texto da alternativa) e UMA ÚNICA correta (correta: índice 0 a 4). Varie a posição da correta. ") +
    "REGRAS OBRIGATÓRIAS: todas as questões são do assunto pedido, sem exceção; " +
    "nenhuma questão repetida ou parecida com outra da lista; " +
    "antes de responder, confira cada questão: só uma alternativa pode estar certa " +
    "(se outra também estiver certa ou errada pelo mesmo motivo, reescreva); " +
    "nada de questão que dependa de imagem, tabela ou texto que não esteja no enunciado; " +
    "legislação vigente, sem artigo inventado (se não tiver certeza do número, não cite número); " +
    "explicação curta dizendo por que a correta está certa e as outras erradas. " +
    "Responda SOMENTE em JSON válido, sem markdown, neste formato exato: " +
    `{"questoes":[{"pergunta":"...","opcoes":${tipoQ === "ce" ? '["Certo","Errado"]' : '["...","...","...","...","..."]'},"correta":0,"explicacao":"..."}]}`
  );
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  let d: any = {};
  try { d = await req.json(); } catch (_) { return json({ erro: "JSON inválido" }, 400); }

  const tipoQ = String(d.tipoQuestao || "multipla") === "ce" ? "ce" : "multipla";
  const qtd = Math.max(1, Math.min(20, Math.trunc(Number(d.quantidade) || 5)));
  const sistema = "Você cria questões de concurso público corretas, atuais e bem formuladas, " +
    "sempre no assunto pedido e com uma única resposta defensável.";
  const prompt = promptGeracao(d, qtd, tipoQ);

  const erros: string[] = [];
  for (const p of ordemRodizioIA(provedoresIA())) {
    try {
      const texto = await p.gerar(prompt, sistema, { temperatura: 0.4, maxTokens: 8000, timeoutMs: 45000 });
      const questoes = validar(extrairJson(texto), tipoQ, qtd);
      if (questoes.length >= qtd) {
        return json({ questoes, doBanco: false, historicoSalvo: false });
      }
      erros.push(`${p.nome}: ${questoes.length}/${qtd} válidas`);
    } catch (e) {
      const msg = String(e).slice(0, 80); descansarIA(p.nome, msg); erros.push(`${p.nome}: ${msg}`);
    }
  }
  return json({
    erro: "Não consegui gerar agora. Tente de novo em instantes.",
    detalhe: erros.join("; ").slice(0, 300),
  }, 502);
});
