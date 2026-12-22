insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Engenheiro Eletricista','CESGRANRIO','Caixa Econômica Federal',2026,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/145283/cesgranrio-2026-caixa-engenheiro-eletricista-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 19/02/2026 (pós-recursos)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/145283/cesgranrio-2026-caixa-engenheiro-eletricista-gabarito.pdf','superior','Bancária','Nacional' from (values
('Engenharia Elétrica','Ética e compliance','Durante a caracterização elétrica de um transformador
monofásico, são realizados os ensaios a vazio e de curto
-circuito para determinação de seus parâmetros equiva
lentes.
Considerando-se esse cenário, conclui-se que no ensaio','{"A": "de curto-circuito a tensão aplicada ao transformador é mantida no valor nominal para permitir a circulação da corrente nominal nos enrolamentos.", "B": "a vazio é possível determinar diretamente a impedân cia de dispersão do transformador, pois o fluxo mag nético está no valor máximo.", "C": "a vazio a potência medida representa predominante mente as perdas magnéticas no núcleo, as perdas por histerese e correntes parasitas, sendo desprezíveis as perdas no cobre.", "D": "de curto-circuito é possível determinar a impedância equivalente shunt do transformador, resultante das indutâncias de dispersão e resistências dos enrola mentos.", "E": "de curto-circuito determinam-se as perdas no ferro, desconsiderando-se as perdas ôhmicas dos enrola mentos."}'::jsonb,'C','A alternativa C é a correta: “a vazio a potência medida representa predominante mente as perdas magnéticas no núcleo, as perdas por histerese e correntes parasitas, sendo desprezíveis as perdas no cobre.”. Tema: Ética e compliance (Engenharia Elétrica); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Engenheiro Mecânico','CESGRANRIO','Caixa Econômica Federal',2026,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/145284/cesgranrio-2026-caixa-engenheiro-mecanico-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 19/02/2026 (pós-recursos)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/145284/cesgranrio-2026-caixa-engenheiro-mecanico-gabarito.pdf','superior','Bancária','Nacional' from (values
('Engenharia Mecânica','Engenharia mecânica','Dois ambientes de temperaturas constantes estão sepa
rados por uma parede sólida cuja espessura é L e cujo
material tem condutividade térmica k. Essa parede será
substituída por outra parede que possui a mesma área
transversal e espessura igual a L
2
.
Para que a troca de calor entre os dois ambientes perma
neça inalterada com relação à parede original, a conduti
vidade térmica do material da nova parede deve ser','{"A": "k 4", "B": "k 2", "C": "k", "D": "2k", "E": "4k"}'::jsonb,'B','A alternativa B é a correta: “k 2”. Tema: Engenharia mecânica (Engenharia Mecânica); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia Mecânica','Engenharia mecânica','Um estudante de engenharia mecânica está aprendendo
os quatro processos fundamentais que compõem o ciclo
de uma usina termelétrica a vapor (Ciclo de Rankine):
bombeamento, aquecimento, expansão e condensação.
No ciclo de Rankine ideal, que modela o funcionamento
de usinas termelétricas a vapor, o processo de compres
são do fluido de trabalho (água) ocorre em qual equipa
mento e sob quais condições termodinâmicas?','{"A": "Turbina, sob expansão isentrópica", "B": "Caldeira, sob aquecimento isobárico", "C": "Condensador, sob rejeição de calor isobárica", "D": "Bomba, sob compressão isentrópica", "E": "Reaquecedor, sob aquecimento isobárico"}'::jsonb,'D','A alternativa D é a correta: “Bomba, sob compressão isentrópica”. Tema: Engenharia mecânica (Engenharia Mecânica); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia Mecânica','Engenharia mecânica','Uma barra de alumínio com seção transversal de 100 cm2
está sujeita a uma carga axial de tração de 14 kN.
Se o módulo de elasticidade do alumínio é de 70 GPa, a
deformação específica em um ponto da barra, na direção
longitudinal, é de','{"A": "1,0 x 10-5", "B": "2,0 x 10-5", "C": "1,0 x 10-4", "D": "2,0 x 10-4", "E": "4,0 x 10-4 z Mz C y My B A x"}'::jsonb,'B','A alternativa B é a correta: “2,0 x 10-5”. Tema: Engenharia mecânica (Engenharia Mecânica); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia Mecânica','Física geral','A Segunda Lei de Newton estabelece que, se um conjunto
de forças, cuja resultante não é nula, for aplicado a uma
partícula, esta estará sujeita a uma aceleração proporcio
nal à resultante das forças.
Assim, quando duas forças perpendiculares entre si de
valores 30 N e 40 N são aplicadas a uma partícula de
massa igual a 2,0 kg, a aceleração, expressa em m/s2, a
que a partícula estará sujeita vale','{"A": "2,5", "B": "25", "C": "100", "D": "250", "E": "1.250"}'::jsonb,'B','A alternativa B é a correta: “25”. Tema: Física geral (Engenharia Mecânica); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia Mecânica','Engenharia mecânica','Uma máquina térmica que segue o modelo de Carnot tra
balha entre as temperaturas de 900 K (fonte quente) e
300 K (fonte fria). A fonte quente libera cerca de 1.200 kJ
de energia à substância de trabalho.
O trabalho líquido produzido pela citada máquina vale,
em kJ,','{"A": "500", "B": "600", "C": "800", "D": "1.200", "E": "1.400"}'::jsonb,'C','A alternativa C é a correta: “800”. Tema: Engenharia mecânica (Engenharia Mecânica); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia Mecânica','Engenharia mecânica','Um engenheiro precisa selecionar um motor elétrico para
acionar uma bomba centrífuga em um sistema de irriga
ção. O motor deve ter potência suficiente para fornecer a
energia hidráulica necessária ao fluido, compensando as
perdas de eficiência da bomba. Essa bomba centrífuga
deve elevar uma vazão mássica de água de 10 kg/s a
uma altura manométrica total de 20 m. A eficiência total
da bomba é de 80%, e a aceleração da gravidade é de
10 m/s2.
A potência elétrica necessária para acionar a bomba, em
kW, é','{"A": "1,6", "B": "2,0", "C": "2,5", "D": "3,2", "E": "4,0"}'::jsonb,'C','A alternativa C é a correta: “2,5”. Tema: Engenharia mecânica (Engenharia Mecânica); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia Mecânica','Engenharia mecânica','Um engenheiro precisa enterrar tubos de aço num solo
bastante úmido e sabe que o exterior dos tubos estará
sujeito à corrosão.
Para minimizar o processo corrosivo, ele emprega a pro
teção catódica, que consiste em','{"A": "pintar o tubo com uma camada de tinta isolante e im permeável.", "B": "anodizar a superfície externa do tubo de aço antes de enterrá-lo.", "C": "aplicar uma camada de material cerâmico sobre a su perfície do tubo.", "D": "aplicar eletrodos de magnésio, em contato elétrico com o tubo.", "E": "aplicar um potencial elétrico anódico sobre o tubo em espaçamentos regulares."}'::jsonb,'D','A alternativa D é a correta: “aplicar eletrodos de magnésio, em contato elétrico com o tubo.”. Tema: Engenharia mecânica (Engenharia Mecânica); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia Mecânica','Engenharia mecânica','Um engenheiro de qualidade inspeciona um lote de 100
peças usinadas. Dentre essas peças, 5 apresentam de
feito de acabamento superficial (D1), e 8, defeito dimen
sional (D2). Sabe-se que 2 peças apresentam ambos os
defeitos (D1 e D2).
Ao selecionar aleatoriamente uma peça desse lote, a pro
babilidade de que a peça selecionada apresente pelo me
nos um dos defeitos é','{"A": "0,05", "B": "0,08", "C": "0,11", "D": "0,13", "E": "0,15"}'::jsonb,'C','A alternativa C é a correta: “0,11”. Tema: Engenharia mecânica (Engenharia Mecânica); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Engenharia Mecânica','Assistência social - SUAS','Um engenheiro de manufatura precisa decidir como fa
bricar uma biela para um motor de alto desempenho. Ele
pode usiná-la (removendo material de um bloco) ou forjá
-la (conformando o metal).
O processo de fabricação que utiliza forças compressivas
para alterar a forma de um material, mantendo seu vo
lume constante e melhorando suas propriedades mecâ
nicas (como resistência e tenacidade) devido ao encrua
mento, é classificado como','{"A": "Conformação Mecânica, por meio de processos como o forjamento e a laminação.", "B": "Fresamento, por meio da remoção de material com múltiplas arestas de corte.", "C": "Furação, por meio da formação de furos cilíndricos com brocas.", "D": "Retífica por abrasão para um acabamento superficial de alta precisão.", "E": "Torneamento, por meio da remoção de material com ferramenta de ponta única."}'::jsonb,'A','A alternativa A é a correta: “Conformação Mecânica, por meio de processos como o forjamento e a laminação.”. Tema: Assistência social - SUAS (Engenharia Mecânica); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
