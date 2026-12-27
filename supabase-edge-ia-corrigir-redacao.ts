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

// ---- Texto (rodízio que já existe nos segredos) ----
async function gerarTexto(prompt: string, sistema: string): Promise<string> {
  const erros: string[] = [];
  const groqKey = segredo("GROQ_API_KEY", "GROQ_KEY", "GROQ_TOKEN");
  const openrouterKey = segredo("OPENROUTER_API_KEY", "OPENROUTER_KEY", "OPENROUTER_TOKEN");
  const geminiKey = segredo("GEMINI_API_KEY", "GOOGLE_GEMINI_API_KEY", "GOOGLE_API_KEY", "GEMINI_KEY");

  const compativeis: { nome: string; url: string; key: string; model: string }[] = [];
  if (groqKey) compativeis.push({
    nome: "groq", url: "https://api.groq.com/openai/v1/chat/completions",
    key: groqKey, model: segredo("GROQ_MODEL") || "llama-3.3-70b-versatile",
  });
  if (openrouterKey) compativeis.push({
    nome: "openrouter", url: "https://openrouter.ai/api/v1/chat/completions",
    key: openrouterKey, model: segredo("OPENROUTER_MODEL") || "meta-llama/llama-3.3-70b-instruct:free",
  });

  for (const p of compativeis) {
    try {
      const r = await comTimeout(p.url, {
        method: "POST",
        headers: { "Content-Type": "application/json", "Authorization": `Bearer ${p.key}` },
        body: JSON.stringify({
          model: p.model, temperature: 0.2, max_tokens: 6000,
          messages: [
            { role: "system", content: sistema },
            { role: "user", content: prompt },
          ],
        }),
      }, 55000);
      if (!r.ok) { erros.push(`${p.nome} HTTP ${r.status}`); continue; }
      const d = await r.json();
      const texto = String(d?.choices?.[0]?.message?.content || "").trim();
      if (texto.length > 80) return texto;
      erros.push(`${p.nome} resposta curta`);
    } catch (e) { erros.push(`${p.nome} ${String(e).slice(0, 80)}`); }
  }

  if (geminiKey) {
    const texto = await gemini([{ text: sistema + "\n\n" + prompt }], 0.2).catch((e) => {
      erros.push(`gemini ${String(e).slice(0, 80)}`); return "";
    });
    if (texto.length > 80) return texto;
  }
  throw new Error("Rodízio de IAs não respondeu agora: " + erros.join("; "));
}

async function gemini(parts: unknown[], temperature: number): Promise<string> {
  const key = segredo("GEMINI_API_KEY", "GOOGLE_GEMINI_API_KEY", "GOOGLE_API_KEY", "GEMINI_KEY");
  if (!key) throw new Error("sem chave Gemini");
  const modelos = [
    segredo("GEMINI_MODEL") || "gemini-3.5-flash-lite",
    "gemini-2.5-flash-lite",
    "gemini-2.5-flash",
  ];
  let ultimoErro = "";
  for (const model of [...new Set(modelos)]) {
    try {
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
        90000,
      );
      if (!r.ok) { ultimoErro = `HTTP ${r.status}`; continue; }
      const d = await r.json();
      const texto = String(d?.candidates?.[0]?.content?.parts?.map((p: any) => p.text || "").join("") || "").trim();
      if (texto) return texto;
      ultimoErro = "resposta vazia";
    } catch (e) { ultimoErro = String(e).slice(0, 80); }
  }
  throw new Error("Gemini não respondeu: " + ultimoErro);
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
