import json, re, unicodedata, collections, os, shutil, glob, sys
BASE=os.path.expanduser('~/workspace/estudo-turbo')
LEVA=sys.argv[1] if len(sys.argv)>1 else '18'
FILES=sorted([os.path.basename(f) for f in glob.glob(f'{BASE}/leva{LEVA}-[a-z]-*.json')])
FIELDS=['materia','assunto','cargo','banca','orgao','ano','enunciado','alternativas','gabarito','explicacao','tipo','fonte','nivel','area','regiao']
def norm(s):
    s=unicodedata.normalize('NFKD',str(s)).encode('ascii','ignore').decode().lower()
    return re.sub(r'\s+',' ',re.sub(r'[^a-z0-9 ]',' ',s)).strip()
def clean(s):
    return ''.join(ch for ch in s if ch in '\n\t' or ord(ch)>=32).strip() if isinstance(s,str) else s
bank_keys=set()
for fn in ['questoes-reais-todas.json','leva14-todas-novas.json','leva15-todas-novas.json','leva16-todas-novas.json','leva17-todas-novas.json']:
    p=f'{BASE}/{fn}'
    if os.path.exists(p):
        for q in json.load(open(p)): bank_keys.add(norm(q['enunciado']))
if LEVA!='18' and os.path.exists(f'{BASE}/leva18-todas-novas.json'):
    for q in json.load(open(f'{BASE}/leva18-todas-novas.json')): bank_keys.add(norm(q['enunciado']))
print('banco_keys',len(bank_keys),'arquivos',FILES)
seen,out,stats=set(),[],collections.Counter()
MAT={'Ética':'Ética no Serviço Público','Ética e Compliance':'Ética no Serviço Público','Administração':'Administração Geral'}
for fn in FILES:
    data=json.load(open(f'{BASE}/{fn}')); print(fn,len(data))
    for q in data:
        stats['coletadas']+=1
        q={k:clean(v) for k,v in q.items()}; q['materia']=MAT.get(q.get('materia'),q.get('materia'))
        if set(q.keys())!=set(FIELDS): stats['invalidas_campos']+=1; continue
        if q['tipo']=='multipla_escolha': q['tipo']='multipla'
        q['nivel']=norm(q['nivel']).replace(' ','')
        if q['nivel'] not in ('medio','superior','fundamental'): stats['invalidas_nivel']+=1; continue
        if q['tipo'] not in ('multipla','certo_errado'): stats['invalidas_tipo']+=1; continue
        if not isinstance(q['alternativas'],dict) or q['gabarito'] not in q['alternativas']: stats['invalidas_gabarito']+=1; continue
        if not q['enunciado'] or not q['materia'] or not isinstance(q['ano'],int) or not (2017<=q['ano']<=2026): stats['invalidas_basico']+=1; continue
        k=norm(q['enunciado'])
        if k in bank_keys: stats['ja_no_banco']+=1; continue
        if k in seen: stats['dup_entre_frentes']+=1; continue
        seen.add(k); out.append(q)
print(stats,'unicas',len(out))
provas=collections.defaultdict(list)
for q in out: provas[(q['banca'],q['orgao'],q['cargo'],q['ano'])].append(q)
print('provas',len(provas))
for key,qs in provas.items():
    for field in ('area','regiao'):
        vals=collections.Counter(q[field] for q in qs)
        if len(vals)>1:
            best=vals.most_common(1)[0][0]
            for q in qs: q[field]=best
out.sort(key=lambda q:(q['banca'],q['orgao'],q['cargo'],q['ano']))
json.dump(out,open(f'{BASE}/leva{LEVA}-todas-novas.json','w'),ensure_ascii=False,indent=1)
# split json parts ~100 each for publish
for i in range(0,len(out),100):
    json.dump(out[i:i+100],open(f'{BASE}/leva{LEVA}-todas-{i//100+1:03d}.json','w'),ensure_ascii=False)
print('anos',dict(sorted(collections.Counter(q['ano'] for q in out).items())))
print('tipos',dict(collections.Counter(q['tipo'] for q in out)))
print('nivel',dict(collections.Counter(q['nivel'] for q in out)))
print('area',dict(collections.Counter(q['area'] for q in out).most_common()))
for k,v in collections.Counter(q['materia'] for q in out).most_common(40): print('MAT',v,k)
def esc(s): return "'"+str(s).replace("'","''")+"'"
outdir=f'{BASE}/sql-leva{LEVA}'
if os.path.isdir(outdir): shutil.rmtree(outdir)
os.makedirs(outdir)
# parts max 10q and <16000 bytes
parts=[]; cur=[]
def stmt_for(qs):
    # group consecutive common
    groups=[]
    for q in qs:
        key=(q['cargo'],q['banca'],q['orgao'],q['ano'],q['tipo'],q['fonte'],q['nivel'],q['area'],q['regiao'])
        if groups and groups[-1][0]==key: groups[-1][1].append(q)
        else: groups.append((key,[q]))
    stmts=[]
    for key,gqs in groups:
        cargo,banca,orgao,ano,tipo,fonte,nivel,area,regiao=key
        vals=[]
        for q in gqs:
            alt=json.dumps(q['alternativas'],ensure_ascii=False)
            vals.append(f"({esc(q['materia'])},{esc(q['assunto'])},{esc(q['enunciado'])},{esc(alt)}::jsonb,{esc(q['gabarito'])},{esc(q['explicacao'])})")
        stmts.append("insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) "
            f"select materia,assunto,{esc(cargo)},{esc(banca)},{esc(orgao)},{ano},enunciado,alternativas,gabarito,explicacao,{esc(tipo)},{esc(fonte)},{esc(nivel)},{esc(area)},{esc(regiao)} "
            "from (values\n"+",\n".join(vals)+"\n) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;")
    return "\n".join(stmts)+"\n"
for q in out:
    trial=cur+[q]
    if len(trial)>10 or (cur and len(stmt_for(trial).encode())>=16000):
        parts.append(cur); cur=[q]
    else: cur=trial
if cur: parts.append(cur)
for pi,part in enumerate(parts,1):
    open(f'{outdir}/parte-{pi:04d}.sql','w').write(stmt_for(part))
print('partes_sql',len(parts),'questoes_sql',sum(len(p) for p in parts),'max_bytes',max(len(stmt_for(p).encode()) for p in parts))
