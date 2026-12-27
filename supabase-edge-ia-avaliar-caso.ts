
// Edge Function: ia-avaliar-caso (Estudo Turbo) — versão corrigida 2026-12-26
// Auditoria provou: corrigir questão por foto e gabarito comentado caíam na
// avaliação genérica de caso (formato ignorado, gabarito errado, nota 0-10
// exibida /100). Esta versão mantém os contratos atuais e adiciona:
// - acao "corrigir_questao": {alternativaCorreta, acertou, explicacao}
// - acao "comentar_gabarito": {comentario} questão a questão
// - avaliação de caso com nota 0-100 e critérios somando a nota
// - gerar_temas / gerar_caso / ideias_do_que_colocar
// Publicar: Supabase > Edge Functions > ia-avaliar-caso > colar e Deploy,
// mantendo Verify JWT como está. Segredos só por variáveis de ambiente.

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


const SISTEMA="Você é corretor de concurso público brasileiro, rigoroso e claro. Fale direto com a pessoa (use você, nunca o candidato). Use legislação vigente (Lei 14.133/2021, nunca 8.666/93 nem 10.520/02 como vigentes). Não invente artigo: se não tiver certeza do número, cite a lei e o conteúdo.";

Deno.serve(async (req)=>{
  if(req.method==="OPTIONS") return new Response("ok",{headers:cors});
  let d:any={}; try{d=await req.json();}catch(_){return json({erro:"JSON inválido"},400);}
  const acao=String(d.acao||"");
  try{
    if(acao==="corrigir_questao"){
      const marcada=String(d.marcada||"").trim();
      const bruto=await gerarTexto(
        "Corrija esta questão de prova. A pessoa marcou a alternativa "+marcada+". "+
        "Pense na alternativa certa a partir do enunciado e das alternativas, conferindo a regra aplicável antes de responder. "+
        'Responda SOMENTE em JSON válido: {"alternativaCorreta":"C","acertou":true,"explicacao":"..."}. '+
        "alternativaCorreta é só a letra certa (A-E, Certo ou Errado). acertou é true somente se igual à marcada ("+marcada+"). "+
        "Explicação coerente: se acertou, diga que você acertou e por quê; se errou, diga a certa e por que a marcada está errada.\n\nQUESTÃO:\n"+String(d.enunciado||""),
        SISTEMA);
      const r=extrairJson(bruto); if(!r||!r.alternativaCorreta) throw new Error("sem gabarito");
      r.acertou=String(r.alternativaCorreta).toLowerCase()===marcada.toLowerCase();
      return json(r);
    }
    if(acao==="comentar_gabarito"){
      const qs=Array.isArray(d.questoes)?d.questoes:[];
      const bruto=await gerarTexto(
        "Comente o gabarito para a pessoa estudar. Para CADA questão abaixo, na ordem, escreva: número, por que a alternativa correta é a certa e qual foi o provável erro de quem marcou a outra (ou deixou em branco). Não invente questão nem gabarito; use a explicacaoBase quando houver. "+
        'Responda SOMENTE em JSON válido: {"comentario":"Questão 1: ...\\n\\nQuestão 2: ..."}\n\nQUESTÕES:\n'+JSON.stringify(qs).slice(0,30000),
        SISTEMA);
      const r=extrairJson(bruto); if(!r||!r.comentario) throw new Error("sem comentário");
      return json(r);
    }
    if(acao==="gerar_temas"||acao==="gerar_caso"){
      const n=acao==="gerar_caso"?1:2;
      const bruto=await gerarTexto(
        "Gere "+n+" tema(s) de estudo de caso"+(d.materia?" de "+d.materia:"")+(d.assunto?", assunto "+d.assunto:"")+(d.cargo?", para o cargo "+d.cargo:"")+(d.banca?", banca "+d.banca:"")+
        ". Cada um com enunciado completo (fatos + perguntas numeradas) e 2 textos motivadores curtos e diferentes, com legislação vigente. "+
        'Responda SOMENTE em JSON válido: {"temas":[{"tema":"...","enunciado":"...","textosMotivadores":["...","..."]}]}',
        SISTEMA);
      const r=extrairJson(bruto); if(!r?.temas?.length) throw new Error("sem temas");
      if(acao==="gerar_caso") return json({...r.temas[0],temas:r.temas});
      return json(r);
    }
    if(acao==="ideias_do_que_colocar"){
      const bruto=await gerarTexto(
        "A partir do caso e da resposta, retorne o que a pessoa poderia ter colocado: fundamentos, artigos/lei, teses e estrutura da resposta ideal. "+
        'Responda SOMENTE em JSON válido: {"ideias":{"fundamentos":["..."],"artigos":["..."],"teses":["..."],"estrutura":["..."]}}'+
        "\n\nCASO:\n"+String(d.enunciado||"")+"\n\nRESPOSTA:\n"+String(d.resposta||""),
        SISTEMA);
      const r=extrairJson(bruto); if(!r?.ideias) throw new Error("sem ideias");
      return json(r);
    }
    // Avaliação de estudo de caso (contrato atual), nota 0-100
    const bruto=await gerarTexto(
      "Avalie esta resposta de estudo de caso"+(d.materia?" de "+d.materia:"")+(d.cargo?", cargo "+d.cargo:"")+(d.banca?", banca "+d.banca:"")+". "+
      "Nota de 0 a 100. Critérios com max somando 100 e notas somando a nota final. "+
      'Responda SOMENTE em JSON válido: {"nota":70,"criterios":[{"nome":"...","nota":0,"max":25,"comentario":"..."}],'+
      '"errosConteudo":["..."],"pontosFortes":["..."],"ajustes":["..."],"comentario":"...",'+
      '"ideias":{"fundamentos":["..."],"artigos":["..."],"teses":["..."],"estrutura":["..."]}}'+
      "\n\nCASO:\n"+String(d.enunciado||"")+"\n\nRESPOSTA:\n"+String(d.resposta||""),
      SISTEMA);
    const r=extrairJson(bruto); if(!r||r.nota==null) throw new Error("sem nota");
    let nota=Number(r.nota); if(nota<=10) nota=nota*10; r.nota=Math.max(0,Math.min(100,Math.round(nota*10)/10));
    return json(r);
  }catch(e){
    return json({erro:"Não consegui concluir agora. Tente de novo em instantes.",detalhe:String(e).slice(0,200)},502);
  }
});
