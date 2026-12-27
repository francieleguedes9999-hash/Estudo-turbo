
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
