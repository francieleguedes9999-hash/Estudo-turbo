-- Correcao PM-SE Soldado 2025 (Selecon prova A) - gabarito oficial/definitivo
-- 23 gabaritos corrigidos + 7 questoes que faltavam. Anuladas 24 e 42 (ids 19703, 19719)
-- continuam no banco (nada apagado); o app nao exibe questao anulada.
begin;
update public.questoes_banco set gabarito='A', explicacao='No Excel, células separadas são somadas com ponto e vírgula (A2;A7) e o intervalo contínuo usa dois-pontos (A2:A7) para a média.' where id=19704;
update public.questoes_banco set gabarito='B', explicacao='Backup é a cópia de segurança dos dados e firewall é a barreira que controla o tráfego entre a rede interna e a internet.' where id=19705;
update public.questoes_banco set gabarito='D', explicacao='A tecla F11 ativa a tela cheia nos navegadores e a caixa padrão de entrada do Thunderbird é a caixa de Entrada.' where id=19706;
update public.questoes_banco set gabarito='A', explicacao='O texto aponta o racismo, a violência de gênero e a privatização do espaço público como elementos que segregam no espaço urbano.' where id=19707;
update public.questoes_banco set gabarito='D', explicacao='Um dos pontos do debate sobre regular as apostas é a forte arrecadação fiscal que o setor pode gerar para o governo.' where id=19708;
update public.questoes_banco set gabarito='C', explicacao='Hoje o grafite também ganhou destaque como arte comercial, inserido numa lógica de mercado.' where id=19709;
update public.questoes_banco set gabarito='B', explicacao='A COP30 em Belém solidifica o papel do Brasil na diplomacia ambiental global e discute o desenvolvimento sustentável da Amazônia.' where id=19710;
update public.questoes_banco set gabarito='A', explicacao='A energia hídrica é criticada, entre outros impactos, pela expulsão de moradores para a construção de barragens.' where id=19711;
update public.questoes_banco set gabarito='C', explicacao='Entre os impactos da inteligência artificial está a propagação de fake news e deepfakes.' where id=19712;
update public.questoes_banco set gabarito='B', explicacao='A Convenção Americana protege o direito à vida pela lei e, em geral, desde o momento da concepção.' where id=19714;
update public.questoes_banco set gabarito='C', explicacao='A Declaração Universal assegura a todo ser humano o direito à vida, à liberdade e à segurança pessoal.' where id=19715;
update public.questoes_banco set gabarito='D', explicacao='Pelo art. 144 da Constituição, às polícias militares cabem o policiamento ostensivo e a preservação da ordem pública.' where id=19716;
update public.questoes_banco set gabarito='A', explicacao='É competência exclusiva do Congresso Nacional escolher dois terços dos membros do Tribunal de Contas da União.' where id=19717;
update public.questoes_banco set gabarito='C', explicacao='Garantir o desenvolvimento nacional e construir uma sociedade livre, justa e solidária são objetivos fundamentais da República (art. 3º da CF).' where id=19718;
update public.questoes_banco set gabarito='D', explicacao='O Estado responde objetivamente pelo dano causado por seu agente, com direito de regresso se houver dolo ou culpa.' where id=19721;
update public.questoes_banco set gabarito='C', explicacao='Distribuir e escalonar funções e ordenar a atuação dos agentes subordinados é manifestação do poder hierárquico.' where id=19722;
update public.questoes_banco set gabarito='A', explicacao='No período colonial, Sergipe foi subordinado à capitania da Bahia.' where id=19723;
update public.questoes_banco set gabarito='B', explicacao='Entre o início e meados do século XIX, a principal atividade econômica de Sergipe era a açucareira.' where id=19724;
update public.questoes_banco set gabarito='C', explicacao='Nos anos 2000, a maioria dos estudantes sergipanos do Ensino Médio estava matriculada na rede estadual.' where id=19725;
update public.questoes_banco set gabarito='D', explicacao='Os grupos indígenas que ocupavam o território sergipano eram, em sua maioria, do tronco linguístico tupi.' where id=19726;
update public.questoes_banco set gabarito='A', explicacao='O litoral sergipano é mais úmido no outono e no inverno, enquanto o interior tem uma estação seca prolongada.' where id=19727;
update public.questoes_banco set gabarito='D', explicacao='Promover a educação de jovens e adultos (EJA) é um fator positivo para o setor educacional sergipano.' where id=19728;
update public.questoes_banco set gabarito='B', explicacao='O relevo de Sergipe é predominantemente plano, com altitudes em sua maioria inferiores a 300 metros.' where id=19729;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao,texto_base,prova_completa,numero) values ('Português','Interpretação de texto','Soldado PM 3ª Classe Combatente','Instituto Selecon','Polícia Militar de Sergipe (PM-SE)',2025,'O texto anterior tem como objetivo destacar uma descoberta científica. Um fato novo noticiado pelo texto é que:','{"A": "há células-tronco nos cérebros humanos", "B": "o cérebro dos idosos não conta com vasos sanguíneos", "C": "o cérebro humano é capaz de construir novas células nervosas", "D": "pesquisas brasileiras comprovam que o cérebro humano não envelhece"}','C','A descoberta noticiada é que o cérebro pode continuar criando novos neurônios, ou seja, construir novas células nervosas.','multipla','Prova oficial PM-SE Soldado 2025 (cópia pública): https://arquivos.qconcursos.com/prova/arquivo_prova/128295/selecon-2025-pm-se-soldado-pm-3-classe-combatente-prova.pdf | Gabarito oficial/definitivo prova A (anuladas 24 e 42): https://anexos.cdn.selecao.net.br/uploads/746/concursos/45/anexos/f72fba78-1647-47d3-9fb9-bca3675bb043.pdf','medio','Policial','Nordeste','As células do cérebro não envelhecem

Hoje eu quero contar para vocês sobre um estudo inovador realizado na Columbia University, que confirma que as células cerebrais não envelhecem.

Na verdade, o que se descobriu é que você tem exatamente o mesmo número de células nervosas (ou neurônios) quando jovem.

Isso foi admitido inclusive como certo pelo diretor do Instituto Nacional de Saúde dos EUA.

Eles provaram que o cérebro pode continuar criando novos neurônios para sempre.

Portanto, a velha teoria de que cérebros humanos não podem construir novos neurônios cai por terra!

Então, por que ocorre o declínio mental?

O que ocorre, na verdade, é que não é o número de células do seu cérebro que diminui, mas sim o número de células-tronco cerebrais e os vasos sanguíneos que as alimentam que diminuem.

Os cientistas da Columbia estudaram cérebros doados por pessoas idosas que morreram de causas naturais. Eles descobriram que os cérebros dos idosos tinham a mesma quantidade de novos neurônios que os jovens.

Além disso, eles também encontraram um número menor de células-tronco inativas, ou "quiescentes", em uma área do cérebro ligada à resistência cognitivo-emocional.

Trata-se das nossas forças de reserva que alimentam nossa capacidade de aprender e se adaptar. [...]',true,1) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao,texto_base,prova_completa,numero) values ('Português','Interpretação de texto','Soldado PM 3ª Classe Combatente','Instituto Selecon','Polícia Militar de Sergipe (PM-SE)',2025,'Considerando-se o veículo de comunicação em que foi divulgado o texto anterior, conclui-se que o seu público-alvo é:','{"A": "os cientistas que atuam com neurologia", "B": "todos os estudantes de Biologia do país", "C": "as pessoas que foram acometidas por doenças cerebrais", "D": "todos os leitores do jornal interessados em ciência e atualidades"}','D','O texto saiu numa coluna de jornal, voltada aos leitores em geral interessados em ciência e atualidades.','multipla','Prova oficial PM-SE Soldado 2025 (cópia pública): https://arquivos.qconcursos.com/prova/arquivo_prova/128295/selecon-2025-pm-se-soldado-pm-3-classe-combatente-prova.pdf | Gabarito oficial/definitivo prova A (anuladas 24 e 42): https://anexos.cdn.selecao.net.br/uploads/746/concursos/45/anexos/f72fba78-1647-47d3-9fb9-bca3675bb043.pdf','medio','Policial','Nordeste','As células do cérebro não envelhecem

Hoje eu quero contar para vocês sobre um estudo inovador realizado na Columbia University, que confirma que as células cerebrais não envelhecem.

Na verdade, o que se descobriu é que você tem exatamente o mesmo número de células nervosas (ou neurônios) quando jovem.

Isso foi admitido inclusive como certo pelo diretor do Instituto Nacional de Saúde dos EUA.

Eles provaram que o cérebro pode continuar criando novos neurônios para sempre.

Portanto, a velha teoria de que cérebros humanos não podem construir novos neurônios cai por terra!

Então, por que ocorre o declínio mental?

O que ocorre, na verdade, é que não é o número de células do seu cérebro que diminui, mas sim o número de células-tronco cerebrais e os vasos sanguíneos que as alimentam que diminuem.

Os cientistas da Columbia estudaram cérebros doados por pessoas idosas que morreram de causas naturais. Eles descobriram que os cérebros dos idosos tinham a mesma quantidade de novos neurônios que os jovens.

Além disso, eles também encontraram um número menor de células-tronco inativas, ou "quiescentes", em uma área do cérebro ligada à resistência cognitivo-emocional.

Trata-se das nossas forças de reserva que alimentam nossa capacidade de aprender e se adaptar. [...]',true,2) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao,texto_base,prova_completa,numero) values ('Português','Interpretação de texto','Soldado PM 3ª Classe Combatente','Instituto Selecon','Polícia Militar de Sergipe (PM-SE)',2025,'“Isso foi admitido inclusive como certo pelo diretor do Instituto Nacional de Saúde dos EUA”. (3º parágrafo). No texto, o pronome em destaque faz referência ao fato de que:','{"A": "todos estamos sujeitos a declínios mentais", "B": "houve confirmação de que existem células no cérebro", "C": "todos temos o mesmo número de células nervosas ao longo de nossa vida", "D": "existia uma velha teoria de que não haveria criação de novos neurônios no cérebro"}','C','O “isso” retoma o fato dito no parágrafo anterior: temos o mesmo número de células nervosas quando jovens e ao longo da vida.','multipla','Prova oficial PM-SE Soldado 2025 (cópia pública): https://arquivos.qconcursos.com/prova/arquivo_prova/128295/selecon-2025-pm-se-soldado-pm-3-classe-combatente-prova.pdf | Gabarito oficial/definitivo prova A (anuladas 24 e 42): https://anexos.cdn.selecao.net.br/uploads/746/concursos/45/anexos/f72fba78-1647-47d3-9fb9-bca3675bb043.pdf','medio','Policial','Nordeste','As células do cérebro não envelhecem

Hoje eu quero contar para vocês sobre um estudo inovador realizado na Columbia University, que confirma que as células cerebrais não envelhecem.

Na verdade, o que se descobriu é que você tem exatamente o mesmo número de células nervosas (ou neurônios) quando jovem.

Isso foi admitido inclusive como certo pelo diretor do Instituto Nacional de Saúde dos EUA.

Eles provaram que o cérebro pode continuar criando novos neurônios para sempre.

Portanto, a velha teoria de que cérebros humanos não podem construir novos neurônios cai por terra!

Então, por que ocorre o declínio mental?

O que ocorre, na verdade, é que não é o número de células do seu cérebro que diminui, mas sim o número de células-tronco cerebrais e os vasos sanguíneos que as alimentam que diminuem.

Os cientistas da Columbia estudaram cérebros doados por pessoas idosas que morreram de causas naturais. Eles descobriram que os cérebros dos idosos tinham a mesma quantidade de novos neurônios que os jovens.

Além disso, eles também encontraram um número menor de células-tronco inativas, ou "quiescentes", em uma área do cérebro ligada à resistência cognitivo-emocional.

Trata-se das nossas forças de reserva que alimentam nossa capacidade de aprender e se adaptar. [...]',true,5) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao,texto_base,prova_completa,numero) values ('Português','Funções da linguagem','Soldado PM 3ª Classe Combatente','Instituto Selecon','Polícia Militar de Sergipe (PM-SE)',2025,'No texto, predomina uma determinada função da linguagem, que é a:','{"A": "metalinguística", "B": "referencial", "C": "conativa", "D": "fática"}','B','Predomina a função referencial, centrada na informação sobre a descoberta científica.','multipla','Prova oficial PM-SE Soldado 2025 (cópia pública): https://arquivos.qconcursos.com/prova/arquivo_prova/128295/selecon-2025-pm-se-soldado-pm-3-classe-combatente-prova.pdf | Gabarito oficial/definitivo prova A (anuladas 24 e 42): https://anexos.cdn.selecao.net.br/uploads/746/concursos/45/anexos/f72fba78-1647-47d3-9fb9-bca3675bb043.pdf','medio','Policial','Nordeste','As células do cérebro não envelhecem

Hoje eu quero contar para vocês sobre um estudo inovador realizado na Columbia University, que confirma que as células cerebrais não envelhecem.

Na verdade, o que se descobriu é que você tem exatamente o mesmo número de células nervosas (ou neurônios) quando jovem.

Isso foi admitido inclusive como certo pelo diretor do Instituto Nacional de Saúde dos EUA.

Eles provaram que o cérebro pode continuar criando novos neurônios para sempre.

Portanto, a velha teoria de que cérebros humanos não podem construir novos neurônios cai por terra!

Então, por que ocorre o declínio mental?

O que ocorre, na verdade, é que não é o número de células do seu cérebro que diminui, mas sim o número de células-tronco cerebrais e os vasos sanguíneos que as alimentam que diminuem.

Os cientistas da Columbia estudaram cérebros doados por pessoas idosas que morreram de causas naturais. Eles descobriram que os cérebros dos idosos tinham a mesma quantidade de novos neurônios que os jovens.

Além disso, eles também encontraram um número menor de células-tronco inativas, ou "quiescentes", em uma área do cérebro ligada à resistência cognitivo-emocional.

Trata-se das nossas forças de reserva que alimentam nossa capacidade de aprender e se adaptar. [...]',true,10) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao,texto_base,prova_completa,numero) values ('Informática','Hardware e armazenamento','Soldado PM 3ª Classe Combatente','Instituto Selecon','Polícia Militar de Sergipe (PM-SE)',2025,'Um usuário de computador deseja adquirir um dispositivo de armazenamento de dados que funcione interno ao computador, que seja de rápido acesso, que não possua partes móveis, que tenha taxas de transferências altas e que se conecte diretamente à placa-mãe do computador por meio de barramento PCIe. Esse dispositivo é:','{"A": "HDD IDE", "B": "HDD SATA", "C": "SSD NVMe", "D": "SSD SATA"}','C','O SSD NVMe não tem partes móveis, é muito rápido e se conecta à placa-mãe pelo barramento PCIe.','multipla','Prova oficial PM-SE Soldado 2025 (cópia pública): https://arquivos.qconcursos.com/prova/arquivo_prova/128295/selecon-2025-pm-se-soldado-pm-3-classe-combatente-prova.pdf | Gabarito oficial/definitivo prova A (anuladas 24 e 42): https://anexos.cdn.selecao.net.br/uploads/746/concursos/45/anexos/f72fba78-1647-47d3-9fb9-bca3675bb043.pdf','medio','Policial','Nordeste','',true,23) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao,texto_base,prova_completa,numero) values ('Direito Processual Penal','Inquérito policial','Soldado PM 3ª Classe Combatente','Instituto Selecon','Polícia Militar de Sergipe (PM-SE)',2025,'Segundo o entendimento de Guilherme de Souza Nucci, o objetivo primordial do inquérito policial “é servir de lastro à formação da convicção do representante do Ministério Público (opinio delicti), mas também colher provas urgentes, que podem desaparecer, após o cometimento do crime” (Nucci, 2020, p. 320). O inquérito policial é um procedimento:','{"A": "nunca sigiloso", "B": "de caráter judicial", "C": "sempre indispensável", "D": "de natureza inquisitiva"}','D','O inquérito policial é procedimento administrativo de natureza inquisitiva, presidido pela autoridade policial.','multipla','Prova oficial PM-SE Soldado 2025 (cópia pública): https://arquivos.qconcursos.com/prova/arquivo_prova/128295/selecon-2025-pm-se-soldado-pm-3-classe-combatente-prova.pdf | Gabarito oficial/definitivo prova A (anuladas 24 e 42): https://anexos.cdn.selecao.net.br/uploads/746/concursos/45/anexos/f72fba78-1647-47d3-9fb9-bca3675bb043.pdf','medio','Policial','Nordeste','',true,41) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao,texto_base,prova_completa,numero) values ('Legislação Institucional','Qualificações Policiais Militares','Soldado PM 3ª Classe Combatente','Instituto Selecon','Polícia Militar de Sergipe (PM-SE)',2025,'Na organização do pessoal da polícia militar, é forçoso observar as condições a que estão sujeitas as Praças Policiais Militares que estão agrupadas em Qualificações Policiais Militares Particulares. Compete à seguinte autoridade, através de Decreto, expedir as normas que devem definir a qualificação policial militar das praças:','{"A": "Governador", "B": "Chefe do Estado Maior", "C": "Secretário de segurança", "D": "Comandante Geral da PM/SE"}','A','As normas que definem a qualificação policial militar das praças são expedidas por decreto do Governador.','multipla','Prova oficial PM-SE Soldado 2025 (cópia pública): https://arquivos.qconcursos.com/prova/arquivo_prova/128295/selecon-2025-pm-se-soldado-pm-3-classe-combatente-prova.pdf | Gabarito oficial/definitivo prova A (anuladas 24 e 42): https://anexos.cdn.selecao.net.br/uploads/746/concursos/45/anexos/f72fba78-1647-47d3-9fb9-bca3675bb043.pdf','medio','Policial','Nordeste','',true,59) on conflict (enunciado) do nothing;
update public.questoes_banco set numero=3, prova_completa=true where id=19686;
update public.questoes_banco set numero=4, prova_completa=true where id=19687;
update public.questoes_banco set numero=6, prova_completa=true where id=19688;
update public.questoes_banco set numero=7, prova_completa=true where id=19689;
update public.questoes_banco set numero=8, prova_completa=true where id=19690;
update public.questoes_banco set numero=9, prova_completa=true where id=19691;
update public.questoes_banco set numero=12, prova_completa=true where id=19692;
update public.questoes_banco set numero=13, prova_completa=true where id=19693;
update public.questoes_banco set numero=14, prova_completa=true where id=19694;
update public.questoes_banco set numero=15, prova_completa=true where id=19695;
update public.questoes_banco set numero=16, prova_completa=true where id=19696;
update public.questoes_banco set numero=17, prova_completa=true where id=19697;
update public.questoes_banco set numero=18, prova_completa=true where id=19698;
update public.questoes_banco set numero=19, prova_completa=true where id=19699;
update public.questoes_banco set numero=20, prova_completa=true where id=19700;
update public.questoes_banco set numero=21, prova_completa=true where id=19701;
update public.questoes_banco set numero=22, prova_completa=true where id=19702;
update public.questoes_banco set numero=24, prova_completa=true where id=19703;
update public.questoes_banco set numero=25, prova_completa=true where id=19704;
update public.questoes_banco set numero=26, prova_completa=true where id=19705;
update public.questoes_banco set numero=28, prova_completa=true where id=19706;
update public.questoes_banco set numero=29, prova_completa=true where id=19707;
update public.questoes_banco set numero=30, prova_completa=true where id=19708;
update public.questoes_banco set numero=31, prova_completa=true where id=19709;
update public.questoes_banco set numero=32, prova_completa=true where id=19710;
update public.questoes_banco set numero=33, prova_completa=true where id=19711;
update public.questoes_banco set numero=34, prova_completa=true where id=19712;
update public.questoes_banco set numero=35, prova_completa=true where id=19713;
update public.questoes_banco set numero=36, prova_completa=true where id=19714;
update public.questoes_banco set numero=37, prova_completa=true where id=19715;
update public.questoes_banco set numero=38, prova_completa=true where id=19716;
update public.questoes_banco set numero=39, prova_completa=true where id=19717;
update public.questoes_banco set numero=40, prova_completa=true where id=19718;
update public.questoes_banco set numero=42, prova_completa=true where id=19719;
update public.questoes_banco set numero=43, prova_completa=true where id=19720;
update public.questoes_banco set numero=44, prova_completa=true where id=19721;
update public.questoes_banco set numero=45, prova_completa=true where id=19722;
update public.questoes_banco set numero=46, prova_completa=true where id=19723;
update public.questoes_banco set numero=47, prova_completa=true where id=19724;
update public.questoes_banco set numero=48, prova_completa=true where id=19725;
update public.questoes_banco set numero=49, prova_completa=true where id=19726;
update public.questoes_banco set numero=50, prova_completa=true where id=19727;
update public.questoes_banco set numero=51, prova_completa=true where id=19728;
update public.questoes_banco set numero=52, prova_completa=true where id=19729;
update public.questoes_banco set numero=53, prova_completa=true where id=19730;
update public.questoes_banco set numero=54, prova_completa=true where id=19731;
update public.questoes_banco set numero=55, prova_completa=true where id=19732;
update public.questoes_banco set numero=56, prova_completa=true where id=19733;
update public.questoes_banco set numero=57, prova_completa=true where id=19734;
update public.questoes_banco set numero=58, prova_completa=true where id=19735;
update public.questoes_banco set numero=60, prova_completa=true where id=19736;
commit;
