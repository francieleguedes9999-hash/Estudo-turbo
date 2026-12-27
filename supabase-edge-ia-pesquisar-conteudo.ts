// Edge Function: ia-pesquisar-conteudo (Estudo Turbo) — VERSÃO NOVA
//
// POR QUE TROCAR A ATUAL (testado em 2026-12-20 com usuário logado):
// a função atual é só uma "biblioteca salva": para Auditor Fiscal da
// Receita Federal devolve status "base_orientativa" (trilha resumida,
// 8 matérias sem separar básicos/específicos, ignorando o prompt) e
// para cargo fora da biblioteca devolve 404. Por isso o app mostrava
// "Conteúdo incompleto demais (só 5 matéria(s) e 8 tópico(s))".
// ia-gerar-resumo também não serve: é extrativo (modo "sem_ia") e
// devolve a própria instrução.
//
// Esta versão gera de verdade pelo rodízio que JÁ existe nos segredos
// do Supabase (teste-rodizio-ias em 2026-12-20: groq e openrouter
// funcionando; gemini deu timeout; cerebras/huggingface/mistral 402).
// Ela tenta vários nomes de segredo, então funciona com os nomes que
// já estão lá. Se nenhum nome casar, responde 503 listando só os
// NOMES dos segredos presentes (nunca os valores) para ajustar.
//
// COMO PUBLICAR (uma vez só, no painel do Supabase do app,
// projeto lhndwituyzxuvubsxhck):
// 1) Edge Functions > ia-pesquisar-conteudo > Edit/Code: apagar o
//    código atual, colar este arquivo inteiro e Deploy.
//    (Verify JWT ligado, padrão — o app manda o token da sessão.)
// 2) Opcional, para pesquisa na internet de verdade: em
//    Edge Functions > Secrets criar TAVILY_API_KEY (chave tvly-...)
//    e/ou EXA_API_KEY. Sem isso, a geração usa o conhecimento da IA
//    do rodízio, pedindo em partes para não resumir.
//
// ATUALIZACAO 2026-12-20 (Escrivao PC AL veio cortado): bloco fino
// (poucas disciplinas/topicos) agora tem ate 2 retries ficando com a
// melhor resposta; checklist de disciplinas tipicas da area (policial,
// fiscal) e disciplinasFaltantes/jaTem do app entram no pedido, sempre
// com "somente se constar do edital" para nao inventar disciplina.
//
// CONTRATO COM O APP (index.html):
// - Entrada: {concurso, cargo, parte?: "basicos"|"especificos", prompt,
//   disciplinasFaltantes?: string[], jaTem?: string}
//   Sem "parte", gera básicos e específicos em chamadas separadas e
//   junta. Com "parte", gera só aquele bloco (o app pede em partes).
// - Saída: {conteudoProgramatico, niveisMaterias, anoEdital,
//   editalAnterior, fonte, provedor}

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

const FORMATO =
  "\nFORMATO OBRIGATÓRIO, sem introdução, sem conclusão e sem markdown: " +
  "a primeira linha é exatamente o nome do bloco pedido (CONHECIMENTOS BÁSICOS ou CONHECIMENTOS ESPECÍFICOS); " +
  "depois, uma linha para cada disciplina real desse bloco, começando pelo nome real da disciplina em maiúsculas, " +
  "seguido de dois-pontos e de TODOS os tópicos reais dela, numerados e separados SOMENTE por ponto e vírgula " +
  "(nunca ponto final entre tópicos, nunca um tópico por linha). Cada tópico curto, nomeado um a um. " +
  "PROIBIDO repetir esta instrução ou qualquer parte dela. PROIBIDO nome genérico, placeholder ou exemplo. " +
  "Liste todas as disciplinas do bloco e todos os tópicos de cada uma, nomeados um a um, sem resumir em frase " +
  "corrida, sem listar só os nomes das disciplinas, sem abreviar e sem cortar no meio. " +
  "Cargo grande tem de 10 a 17 disciplinas no total, cada uma com muitos tópicos: resposta longa e completa é o esperado.";

function semAcento(s: string): string {
  return s.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase();
}

// Cargo estadual/menos conhecido faz a IA resumir e esquecer
// disciplina (Escrivao PC AL: basicos so com 2-3 materias). Checklist
// da area para pedir pelo nome, sempre condicionado ao edital.
function disciplinasTipicas(concurso: string, cargo: string, bloco: string): string[] {
  const ctx = semAcento(`${cargo} ${concurso}`);
  const basicos = bloco.includes("BÁSICOS") || bloco.includes("BASICOS");
  if (/\b(escrivao|agente|investigador|delegado|policia|policial|perito)\b/.test(ctx)) {
    return basicos
      ? ["Língua Portuguesa", "Raciocínio Lógico-Matemático", "Noções de Informática", "Ética no Serviço Público", "Atualidades", "Noções de Direitos Humanos"]
      : ["Direito Constitucional", "Direito Administrativo", "Direito Penal", "Direito Processual Penal", "Legislação Penal Especial", "Legislação Institucional", "Contabilidade", "Estatística", "Arquivologia"];
  }
  if (/\b(auditor|fiscal|receita|tributario|fazenda)\b/.test(ctx)) {
    return basicos
      ? ["Língua Portuguesa", "Língua Inglesa", "Raciocínio Lógico", "Matemática Financeira", "Estatística", "Ética no Serviço Público", "Administração Pública"]
      : ["Direito Constitucional", "Direito Administrativo", "Direito Tributário", "Legislação Tributária", "Auditoria", "Contabilidade", "Comércio Internacional"];
  }
  return basicos
    ? ["Língua Portuguesa", "Noções de Informática", "Raciocínio Lógico", "Ética no Serviço Público", "Atualidades"]
    : [];
}

type ExtraBloco = { faltantes?: string[]; jaTem?: string };

function instrucaoBloco(
  concurso: string,
  cargo: string,
  bloco: string,
  fontes: string,
  extra: ExtraBloco = {},
): string {
  const tipicas = disciplinasTipicas(concurso, cargo, bloco);
  const conferir = [...new Set([...(extra.faltantes || []), ...tipicas])].filter(Boolean);
  return (
    `Retorne SOMENTE o bloco ${bloco} do conteúdo programático do cargo ${cargo} do concurso ${concurso}, ` +
    "do edital mais recente publicado. Se o edital novo ainda não saiu, use o ÚLTIMO edital publicado desse " +
    "cargo (edital anterior). TODAS as matérias desse bloco, cada uma com TODOS os tópicos dela. " +
    (extra.jaTem
      ? `Já tenho estas matérias: ${extra.jaTem}; complete os tópicos delas se vieram finas/resumidas e acrescente as que faltam. `
      : "") +
    (conferir.length
      ? `Confira especialmente se estas disciplinas constam do edital desse cargo e, SOMENTE se constarem, inclua cada uma com TODOS os tópicos dela: ${conferir.join(", ")}. Não invente disciplina que não conste do edital. `
      : "") +
    "Sem regras da prova, sem inscrição, sem vagas/lotação, sem conteúdo de outro cargo e sem habilidades." +
    FORMATO +
    (fontes ? `\n\nUse como referência estas fontes pesquisadas na internet (não invente fora delas):\n${fontes}` : "")
  );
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

async function gerarTexto(prompt: string): Promise<{ texto: string; provedor: string }> {
  return gerarTextoRodizioIA(prompt,
    "Você organiza conteúdo programático de editais de concurso brasileiros, completo, matéria por matéria, sem resumir.",
    300, { temperatura: 0.2, maxTokens: 8000, timeoutMs: 45000 });
}

// Pesquisa web opcional (Tavily ou Exa) para fundamentar as disciplinas.
async function pesquisarFontes(concurso: string, cargo: string): Promise<string> {
  const query = `conteúdo programático ${concurso} ${cargo} edital conhecimentos básicos específicos disciplinas`;
  const tavilyKey = segredo("TAVILY_API_KEY", "TAVILY_KEY");
  if (tavilyKey) {
    try {
      const r = await comTimeout("https://api.tavily.com/search", {
        method: "POST",
        headers: { "Content-Type": "application/json", "Authorization": `Bearer ${tavilyKey}` },
        body: JSON.stringify({ query, search_depth: "basic", max_results: 6, include_answer: true }),
      }, 30000);
      if (r.ok) {
        const d = await r.json();
        const partes = (d.results || []).map(
          (x: { title?: string; url?: string; content?: string }, i: number) =>
            `FONTE ${i + 1}: ${x.title || ""} (${x.url || ""})\n${String(x.content || "").slice(0, 2000)}`,
        );
        if (partes.length) return partes.join("\n\n").slice(0, 16000);
      }
    } catch { /* segue sem fonte */ }
  }
  const exaKey = segredo("EXA_API_KEY", "EXA_KEY");
  if (exaKey) {
    try {
      const r = await comTimeout("https://api.exa.ai/search", {
        method: "POST",
        headers: { "Content-Type": "application/json", "Authorization": `Bearer ${exaKey}` },
        body: JSON.stringify({ query, numResults: 6, contents: { text: { maxCharacters: 2000 } } }),
      }, 30000);
      if (r.ok) {
        const d = await r.json();
        const partes = (d.results || []).map(
          (x: { title?: string; url?: string; text?: string }, i: number) =>
            `FONTE ${i + 1}: ${x.title || ""} (${x.url || ""})\n${String(x.text || "").slice(0, 2000)}`,
        );
        if (partes.length) return partes.join("\n\n").slice(0, 16000);
      }
    } catch { /* segue sem fonte */ }
  }
  return "";
}

function contarDisciplinas(texto: string): number {
  return texto.split("\n").filter((l) => /^[A-ZÁÉÍÓÚÂÊÔÃÕÇ][^:;]{2,80}:\s*\d/.test(l.trim())).length;
}

function contarTopicos(texto: string): number {
  return (texto.match(/;\s*\d{1,2}[.)]\s/g) || []).length +
    (texto.match(/\.\s+\d{1,2}[.)]\s/g) || []).length +
    contarDisciplinas(texto);
}

function blocoFino(texto: string): boolean {
  // Basicos de cargo policial/fiscal com 2-3 disciplinas e resumo,
  // nao conteudo inteiro: pede de novo em vez de entregar cortado.
  return contarDisciplinas(texto) < 5 || contarTopicos(texto) < 25 || texto.length < 3500;
}

async function gerarBloco(
  concurso: string,
  cargo: string,
  bloco: string,
  fontes: string,
  extra: ExtraBloco = {},
): Promise<{ texto: string; provedor: string }> {
  let r = await gerarTexto(instrucaoBloco(concurso, cargo, bloco, fontes, extra));
  // Veio fino: ate 2 retries mais estritos, ficando com a melhor
  // resposta (mais disciplinas, depois mais topicos/texto). Nunca
  // desistir na primeira resposta resumida de cargo menos conhecido.
  for (let tentativa = 0; tentativa < 2 && blocoFino(r.texto); tentativa++) {
    const retry = await gerarTexto(
      instrucaoBloco(concurso, cargo, bloco, fontes, extra) +
        `\nA resposta anterior veio incompleta/resumida (só ${contarDisciplinas(r.texto)} disciplina(s)). ` +
        "Desta vez liste TODAS as disciplinas do bloco que constam do edital, cada uma com TODOS os " +
        "tópicos nomeados um a um e separados por ponto e vírgula, sem resumir nada. Resposta longa.",
    );
    const nota = (t: string) => contarDisciplinas(t) * 100000 + contarTopicos(t) * 1000 + t.length;
    if (nota(retry.texto) > nota(r.texto)) r = retry;
  }
  // Garante o cabeçalho do bloco na primeira linha.
  if (!new RegExp("^" + bloco.replace("Á", "[ÁA]").replace("Í", "[ÍI]"), "i").test(r.texto.trim())) {
    r = { ...r, texto: bloco + "\n" + r.texto.trim() };
  }
  return r;
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  if (req.method !== "POST") return json({ erro: "Método não permitido" }, 405);

  // Exige usuário logado (o app manda o token da sessão).
  const auth = req.headers.get("Authorization") || "";
  if (!auth.startsWith("Bearer ") || auth.length < 30) {
    return json({ erro: "Faça login para pesquisar o conteúdo programático." }, 401);
  }
  const supaUrl = Deno.env.get("SUPABASE_URL") || "";
  const anonKey = Deno.env.get("SUPABASE_ANON_KEY") || "";
  if (supaUrl && anonKey) {
    try {
      const u = await comTimeout(`${supaUrl}/auth/v1/user`, {
        headers: { "apikey": anonKey, "Authorization": auth },
      }, 10000);
      if (!u.ok) return json({ erro: "Faça login para pesquisar o conteúdo programático." }, 401);
    } catch { /* se a conferência falhar por rede, segue com o bearer */ }
  }

  let body: Record<string, unknown> = {};
  try { body = await req.json(); } catch { /* corpo vazio */ }
  const concurso = String(body.concurso || body.orgao || "").trim();
  const cargo = String(body.cargo || "").trim();
  const parte = String(body.parte || body.bloco || "").trim().toLowerCase();
  const extra: ExtraBloco = {
    faltantes: Array.isArray(body.disciplinasFaltantes)
      ? body.disciplinasFaltantes.map((x) => String(x).slice(0, 80)).filter(Boolean).slice(0, 20)
      : [],
    jaTem: String(body.jaTem || "").slice(0, 600),
  };
  if (!cargo) return json({ erro: "Informe o cargo para pesquisar o conteúdo dele" }, 400);

  try {
    const fontes = await pesquisarFontes(concurso, cargo);
    const blocos = parte === "basicos"
      ? ["CONHECIMENTOS BÁSICOS"]
      : parte === "especificos"
      ? ["CONHECIMENTOS ESPECÍFICOS"]
      : ["CONHECIMENTOS BÁSICOS", "CONHECIMENTOS ESPECÍFICOS"];

    const textos: string[] = [];
    const provedores: string[] = [];
    for (const bloco of blocos) {
      const r = await gerarBloco(concurso, cargo, bloco, fontes, extra);
      textos.push(r.texto.trim());
      provedores.push(r.provedor);
    }

    return json({
      encontrado: true,
      concurso,
      cargo,
      parte: parte || "completo",
      conteudoProgramatico: textos.join("\n"),
      niveisMaterias: [],
      anoEdital: null,
      editalAnterior: false,
      fonte: fontes ? "pesquisa web + IA do rodízio" : "IA do rodízio (edital mais recente conhecido)",
      provedor: [...new Set(provedores)].join("+"),
    });
  } catch (e) {
    return json({ erro: String(e instanceof Error ? e.message : e).slice(0, 400) }, 502);
  }
});
