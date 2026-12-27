// Edge Function: ia-gerar-questoes (Estudo Turbo) — RODÍZIO DE IAs
//
// POR QUE TROCAR A ATUAL (testado em 2026-12-27): pedindo Português /
// Concordância verbal, a função devolveu as mesmas 5 questões guardadas
// de Crase (doBanco:true), ignorando o assunto escolhido, e com mais de
// uma alternativa defensável. A tabela ia_questoes_banco está vazia (0),
// ou seja, a reutilização errada está dentro da função atual.
//
// Esta versão gera SEMPRE questões novas, no assunto pedido, com rodízio
// de provedores já configurados nos segredos (Groq -> OpenRouter ->
// Gemini; quem falhar ou devolver formato inválido passa para o próximo).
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

// ---- Provedores (rodízio; segredos que já existem) ----
type Provedor = { nome: string; gerar: (prompt: string, sistema: string) => Promise<string> };

function provedores(): Provedor[] {
  const lista: Provedor[] = [];
  const compativeis: { nome: string; url: string; key: string; model: string }[] = [];
  const groqKey = segredo("GROQ_API_KEY", "GROQ_KEY", "GROQ_TOKEN");
  const openrouterKey = segredo("OPENROUTER_API_KEY", "OPENROUTER_KEY", "OPENROUTER_TOKEN");
  if (groqKey) compativeis.push({
    nome: "groq", url: "https://api.groq.com/openai/v1/chat/completions",
    key: groqKey, model: segredo("GROQ_MODEL") || "llama-3.3-70b-versatile",
  });
  if (openrouterKey) compativeis.push({
    nome: "openrouter", url: "https://openrouter.ai/api/v1/chat/completions",
    key: openrouterKey, model: segredo("OPENROUTER_MODEL") || "meta-llama/llama-3.3-70b-instruct:free",
  });
  for (const p of compativeis) {
    lista.push({
      nome: p.nome,
      gerar: async (prompt, sistema) => {
        const r = await comTimeout(p.url, {
          method: "POST",
          headers: { "Content-Type": "application/json", "Authorization": `Bearer ${p.key}` },
          body: JSON.stringify({
            model: p.model, temperature: 0.4, max_tokens: 8000,
            messages: [
              { role: "system", content: sistema },
              { role: "user", content: prompt },
            ],
          }),
        }, 55000);
        if (!r.ok) throw new Error(`HTTP ${r.status}`);
        const d = await r.json();
        return String(d?.choices?.[0]?.message?.content || "").trim();
      },
    });
  }
  const geminiKey = segredo("GEMINI_API_KEY", "GOOGLE_GEMINI_API_KEY", "GOOGLE_API_KEY", "GEMINI_KEY");
  if (geminiKey) {
    lista.push({
      nome: "gemini",
      gerar: async (prompt, sistema) => {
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
                headers: { "Content-Type": "application/json", "x-goog-api-key": geminiKey },
                body: JSON.stringify({
                  contents: [{ parts: [{ text: sistema + "\n\n" + prompt }] }],
                  generationConfig: { temperature: 0.4, maxOutputTokens: 8192 },
                }),
              },
              60000,
            );
            if (!r.ok) { ultimoErro = `HTTP ${r.status}`; continue; }
            const d = await r.json();
            const texto = String(d?.candidates?.[0]?.content?.parts?.map((p: any) => p.text || "").join("") || "").trim();
            if (texto) return texto;
            ultimoErro = "resposta vazia";
          } catch (e) { ultimoErro = String(e).slice(0, 80); }
        }
        throw new Error(ultimoErro || "sem resposta");
      },
    });
  }
  return lista;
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
  for (const p of provedores()) {
    try {
      const texto = await p.gerar(prompt, sistema);
      const questoes = validar(extrairJson(texto), tipoQ, qtd);
      if (questoes.length >= qtd) {
        return json({ questoes, doBanco: false, historicoSalvo: false });
      }
      erros.push(`${p.nome}: ${questoes.length}/${qtd} válidas`);
    } catch (e) {
      erros.push(`${p.nome}: ${String(e).slice(0, 80)}`);
    }
  }
  return json({
    erro: "Não consegui gerar agora. Tente de novo em instantes.",
    detalhe: erros.join("; ").slice(0, 300),
  }, 502);
});
