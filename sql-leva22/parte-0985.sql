insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Contador','FAU','Prefeitura Municipal de Rio Azul/PR',2026,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial (cópia pública fiel no Qconcursos): https://arquivos.qconcursos.com/prova/arquivo_prova/157061/fau-2026-prefeitura-de-rio-azul-pr-contador-prova.pdf | Gabarito oficial definitivo (cópia pública fiel no Qconcursos): https://arquivos.qconcursos.com/prova/arquivo_gabarito/157061/fau-2026-prefeitura-de-rio-azul-pr-contador-gabarito.pdf','superior','Fiscal','Sul' from (values ('Matemática','Aritmética e problemas','A inserção internacional de um país se expressa, entre outros meios, pela sua
participação em organizações e blocos que estruturam a ordem mundial contemporânea.
Cada uma dessas entidades possui natureza, finalidade e composição próprias, de modo
que o pertencimento a uma delas não implica pertencimento às demais. Considerando a
política externa brasileira até o final do ano de 2025, identifique aquelas das quais o Brasil é
Estado-membro. Analise as assertivas e assinale a alternativa CORRETA:
I - O Grupo dos Vinte (G20), fórum internacional que reúne dezenove países, a União
Europeia e a União Africana, com foco na coordenação macroeconômica global.
II - A Organização para a Cooperação e Desenvolvimento Econômico (OCDE), dedicada ao
estabelecimento de padrões globais de políticas públicas e que exige rigorosos processos
de acessão de seus parceiros.
III - A Organização do Tratado do Atlântico Norte (OTAN), aliança militar intergovernamental
pautada no princípio da defesa coletiva e com sede administrativa em Bruxelas.
IV - O Mercado Comum do Sul (Mercosul), bloco de integração econômica sul-americano
instituído pelo Tratado de Assunção e estruturado por órgãos como o Conselho do
Mercado Comum.','{"A": "Apenas I e II.", "B": "Apenas II e III.", "C": "Apenas III e IV.", "D": "Apenas II e IV.", "E": "Apenas I e IV."}'::jsonb,'E','A alternativa E está correta: “Apenas I e IV.”. Tema: Aritmética e problemas (Matemática); as demais alternativas não correspondem ao comando do enunciado.')) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;