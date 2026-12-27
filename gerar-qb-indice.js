/* Gera qb-indice-1..6.js: indice leve do banco de questoes reais para os
   filtros abrirem rapido no celular, sem baixar o banco inteiro
   (88 mil+ questoes, 89 paginas) a cada abertura da tela.
   O indice guarda so os campos de filtro + hash do enunciado +
   flags (precisa de texto-base / tem texto-base / prova completa).
   As questoes completas continuam sendo buscadas sob demanda no
   Supabase, pelos ids escolhidos. Questoes novas (id maior que o
   maxId do indice) o app busca sozinhas ao abrir; rode este script
   de novo a cada leva grande para atualizar o indice:
     node gerar-qb-indice.js
*/
const fs = require('fs');
const vm = require('vm');
const zlib = require('zlib');

const SUPABASE_URL = 'https://lhndwituyzxuvubsxhck.supabase.co';
const ANON = 'sb_publishable_VBaQWjz-A3C1K3DBYGSZbg_p8aU2UBm';

/* --- extrai as funcoes/mapas reais do index.html para o indice
       bater exatamente com o comportamento do app --- */
const html = fs.readFileSync(__dirname + '/index.html', 'utf8');
function extrair(inicio) {
  const i = html.indexOf(inicio);
  if (i < 0) throw new Error('nao achei: ' + inicio);
  let j = html.indexOf('{', i), prof = 0;
  for (let k = j; k < html.length; k++) {
    if (html[k] === '{') prof++;
    else if (html[k] === '}') { prof--; if (!prof) return html.slice(i, k + 1); }
  }
  throw new Error('sem fim: ' + inicio);
}
const sandbox = { window: {} };
vm.createContext(sandbox);
for (const f of ['textos-base.js', 'materias-corrigidas.js', 'provas-completas.js']) {
  vm.runInContext(fs.readFileSync(__dirname + '/' + f, 'utf8'), sandbox);
}
vm.runInContext([
  extrair('function qbNormTxt'),
  extrair('function qbHashTxt'),
  extrair('function qbCanonBanca'),
  extrair('function qbSepararOrgaoCargo'),
  extrair('function qbNivelDe'),
  extrair('function qbTipoProvaDe'),
  extrair('function qbLimparTextoBase'),
  extrair('function qbPrecisaTexto'),
  extrair('function qbCorteComando'),
  extrair('function qbLimparComando'),
  extrair('function qbPareceTruncado'),
  extrair('function qbSepararTextoBase'),
  extrair('function qbSepararTextoBaseInterno'),
  extrair('var QB_MATERIA_MAE='),
  extrair('var QB_ASSUNTO_PREFIXO='),
  extrair('var QB_ASSUNTO_CANONICO='),
  extrair('var QB_ASSUNTO_SINONIMO='),
  extrair('function qbAssuntoClassificar'),
  extrair('function qbLimparAssunto'),
  extrair('var QB_ASSUNTO_MATERIA_CANONICA='),
  extrair('function qbMateriaDoAssuntoEstranho'),
  extrair('function qbMateriaPorConteudo'),
  extrair('function qbNormalizarMateriaAssunto'),
  'this.qbMateriaDoAssuntoEstranho=qbMateriaDoAssuntoEstranho;this.qbHashTxt=qbHashTxt;this.qbNormTxt=qbNormTxt;this.qbPrecisaTexto=qbPrecisaTexto;this.qbNormalizarMateriaAssunto=qbNormalizarMateriaAssunto;this.qbLimparTextoBase=qbLimparTextoBase;this.qbSepararTextoBase=qbSepararTextoBase;this.qbMateriaPorConteudo=qbMateriaPorConteudo;'+'this.qbCanonBanca=qbCanonBanca;this.qbSepararOrgaoCargo=qbSepararOrgaoCargo;this.qbNivelDe=qbNivelDe;this.qbTipoProvaDe=qbTipoProvaDe;'
].join('\n'), sandbox);
const { qbMateriaDoAssuntoEstranho, qbNormTxt, qbPrecisaTexto, qbNormalizarMateriaAssunto, qbCanonBanca, qbSepararOrgaoCargo, qbNivelDe, qbTipoProvaDe, qbLimparTextoBase, qbSepararTextoBase, qbMateriaPorConteudo } = sandbox;
const W = sandbox.window;
const MATERIA_CORRIGIDA = Object.assign({}, W.QB_MATERIA_CORRIGIDA || {}, W.QB_MATERIA_CORRIGIDA_EXTRA || {});
const TEXTOS_BASE = Object.assign({}, W.QB_TEXTOS_BASE || {}, W.QB_TEXTOS_BASE_EXTRA || {});

const qbHashTxt = sandbox.qbHashTxt;

async function fetchPaginaApos(lastId) {
  const cols = 'id,banca,orgao,cargo,materia,assunto,ano,tipo,enunciado,nivel,area,regiao,numero,prova_completa,tipo_prova,texto_base';
  const url = SUPABASE_URL + '/rest/v1/questoes_banco?select=' + cols + '&id=gt.' + lastId + '&order=id.asc&limit=1000';
  for (let tent = 1; tent <= 8; tent++) {
    try {
      const r = await fetch(url, { headers: { apikey: ANON, Authorization: 'Bearer ' + ANON } });
      if (!r.ok) throw new Error('HTTP ' + r.status + ' apos id ' + lastId);
      return await r.json();
    } catch (e) {
      console.log('retry', tent, e.message);
      if (tent === 8) throw e;
      await new Promise(res => setTimeout(res, 2000 * tent));
    }
  }
}

(async () => {
  const t0 = Date.now();
  const rCount = await fetch(SUPABASE_URL + '/rest/v1/questoes_banco?select=id', {
    headers: { apikey: ANON, Authorization: 'Bearer ' + ANON, Prefer: 'count=exact', Range: '0-0' }
  });
  const total = parseInt((rCount.headers.get('content-range') || '0/0').split('/')[1], 10);
  console.log('total no banco:', total);
  if (!total) throw new Error('contagem zerada, nao gerar indice vazio');
  const rows = [];
  let lastId = 0;
  while (rows.length < total) {
    const pagina = await fetchPaginaApos(lastId);
    if (!pagina.length) break;
    rows.push(...pagina);
    lastId = pagina[pagina.length - 1].id;
    if (rows.length % 10000 < 1000) console.log('baixadas', rows.length, 'ultimo id', lastId);
  }
  console.log('baixadas:', rows.length, 'em', ((Date.now() - t0) / 1000).toFixed(1) + 's');

  const camposDict = ['banca', 'orgao', 'cargo', 'materia', 'assunto', 'tipo', 'nivel', 'area', 'regiao', 'tipo_prova'];
  const dict = {}, dictIdx = {};
  for (const c of camposDict) { dict[c] = ['']; dictIdx[c] = { '': 0 }; }
  function di(campo, valor) {
    const v = String(valor == null ? '' : valor);
    let i = dictIdx[campo][v];
    if (i === undefined) { i = dict[campo].length; dict[campo].push(v); dictIdx[campo][v] = i; }
    return i;
  }
  let maxId = 0, semTexto = 0;
  const out = rows.map(q => {
    if (q.id > maxId) maxId = q.id;
    let ma = qbNormalizarMateriaAssunto(q.materia, q.assunto);
    let materiaFinal = (MATERIA_CORRIGIDA[q.id] && !qbMateriaDoAssuntoEstranho(MATERIA_CORRIGIDA[q.id], ma.assunto)) ? MATERIA_CORRIGIDA[q.id] : ma.materia;
    /* Conteúdo manda: questão de outra matéria não fica em Português
       só porque o assunto gravado era interpretação/gramática. */
    const porConteudo = qbMateriaPorConteudo(q.materia, q.assunto, q.enunciado);
    if (porConteudo && materiaFinal === 'Português') { materiaFinal = porConteudo.materia; ma = porConteudo; }
    /* Texto-base de verdade: limpo da capa/instruções e separado do
       enunciado quando embutido; citação interna não conta. */
    const sep = qbSepararTextoBase(String(q.enunciado || ''), qbLimparTextoBase(q.texto_base || TEXTOS_BASE[q.id] || ''));
    const precisa = qbPrecisaTexto(String(q.enunciado || '').trim(), materiaFinal, ma.assunto) || !!sep.textoBase;
    const temTexto = !!sep.textoBase;
    if (precisa && !temTexto) semTexto++;
    /* Campos ja normalizados como o app exibe (materia-mae, nivel,
       orgao/cargo separados): o celular nao refaz esse trabalho
       para 88 mil questoes. */
    const oc = qbSepararOrgaoCargo(q.orgao, q.cargo);
    const tipoN = qbNormTxt(q.tipo || '');
    const tipo = tipoN.indexOf('certo') >= 0 ? 'certo_errado' : 'multipla';
    const nivel = qbNivelDe({ nivel: q.nivel, cargo: oc.cargo, orgao: oc.orgao, ano: q.ano });
    const enem = qbTipoProvaDe(q) === 'enem';
    const flags = (q.prova_completa ? 1 : 0) | (precisa ? 2 : 0) | (temTexto ? 4 : 0) | (enem ? 8 : 0);
    return [q.id, di('banca', qbCanonBanca(q.banca)), di('orgao', oc.orgao), di('cargo', oc.cargo),
      di('materia', materiaFinal), di('assunto', ma.assunto), q.ano || 0, di('tipo', tipo),
      di('nivel', nivel), di('area', String(q.area || '').trim()), di('regiao', String(q.regiao || '').trim()),
      q.numero || 0, flags, qbHashTxt(qbNormTxt(q.enunciado))];
  });
  /* Dividido em partes: arquivo unico de ~6 MB nao passa no push
     do GitHub (413). O app carrega as partes em paralelo. */
  const PARTES = 6;
  const porParte = Math.ceil(out.length / PARTES);
  let maior = 0;
  for (let p = 0; p < PARTES; p++) {
    const parte = { rows: out.slice(p * porParte, (p + 1) * porParte), total: rows.length, maxId: maxId };
    if (p === 0) { parte.geradoEm = new Date().toISOString().slice(0, 10); parte.total = rows.length; parte.maxId = maxId; parte.dict = dict; parte.partes = PARTES; }
    const js = '/* Indice leve do banco de questoes, parte ' + (p + 1) + '/' + PARTES +
      ' (gerar-qb-indice.js): ' + rows.length + ' questoes, maxId ' + maxId + '. */\n' +
      'window.QB_INDICE_PARTES=window.QB_INDICE_PARTES||[];window.QB_INDICE_PARTES[' + p + ']=' +
      JSON.stringify(parte) + ';\n';
    fs.writeFileSync(__dirname + '/qb-indice-' + (p + 1) + '.js', js);
    maior = Math.max(maior, js.length);
    console.log('qb-indice-' + (p + 1) + '.js:', (js.length / 1048576).toFixed(2) + ' MB, gzip ' +
      (zlib.gzipSync(js).length / 1048576).toFixed(2) + ' MB');
  }
  console.log('maxId', maxId, '| interpretacao sem texto (ocultas):', semTexto, '| maior parte', (maior/1048576).toFixed(2)+' MB');
  for (const c of camposDict) console.log(' dict', c, dict[c].length - 1);
})().catch(e => { console.error(e); process.exit(1); });
