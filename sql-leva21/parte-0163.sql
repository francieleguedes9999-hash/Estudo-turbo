insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Bancário III - Desenvolvimento','CESGRANRIO','Banco do Estado de Sergipe (BANESE)',2025,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/130332/cesgranrio-2025-banese-tecnico-bancario-iii-desenvolvimento-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial (arquivo sem marca de alteração e sem anuladas; definitivo divulgado em 06/05/2025)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/130332/cesgranrio-2025-banese-tecnico-bancario-iii-desenvolvimento-gabarito.pdf','superior','Bancária','Nordeste' from (values
('Informática','Informática básica','No que diz respeito aos processos de generalização e
especialização na modelagem de entidades e relaciona
mentos (MER), originalmente proposta por Peter Chen,
considere as afirmativas a seguir.
I - Em uma hierarquia de especialização, podem-se de
finir restrições de completude (total ou parcial) e de
disjunção (disjunta ou sobreposta) para determinar,
respectivamente, se todas as instâncias do supertipo
devem pertencer a algum subtipo e se uma instância
pode ou não pertencer a mais de um subtipo simulta
neamente.
II - Na hierarquia de generalização/especialização, a
herança de atributos ocorre dos subtipos para o su
pertipo, permitindo que o supertipo adquira atributos
específicos definidos nas especializações.
III - A generalização consiste em identificar e agrupar
atributos comuns a um conjunto de entidades para
formar um supertipo, do qual os subtipos (especiali
zações) herdam esses atributos.
É correto o que se afirma em','{"A": "I, apenas.", "B": "I e II, apenas.", "C": "I e III, apenas.", "D": "II e III, apenas.", "E": "I, II e III."}'::jsonb,'C','A alternativa C é a correta: “I e III, apenas.”. Tema: Informática básica (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Informática básica','Um conjunto de processos está em estado de deadlock
quando todos os processos no conjunto estão esperando
por um evento que pode ser causado apenas por outro
processo no conjunto. Para que ocorra uma situação de
deadlock, quatro condições são necessárias simultanea
mente. Uma dessas condições se configura quando um
recurso só pode ser liberado voluntariamente pelo proces
so que o mantém, depois que esse processo tiver comple
tado a sua tarefa.
Essa condição é conhecida como','{"A": "espera circular", "B": "exclusão mútua", "C": "não preempção", "D": "posse e espera", "E": "reentrância"}'::jsonb,'C','A alternativa C é a correta: “não preempção”. Tema: Informática básica (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Informática básica','Uma fintech especializada em processamento de paga
mentos enfrenta dificuldades na manutenção da API de
transações financeiras. Tais dificuldades ocorrem devido
ao crescimento desorganizado do código dessa API, que
resulta em funções extensas, repetição de lógica e desafios
na implementação de novas funcionalidades. Pequenos
ajustes nesse código tornaram-se arriscados, pois qual
quer alteração pode gerar efeitos colaterais inesperados,
além de demandar um tempo excessivo da equipe para
compreender trechos confusos e mal estruturados. Para
resolver esse problema, o diretor de tecnologia propõe a
adoção de práticas de refatoração.
Dado o problema enfrentado por essa fintech, a aborda
gem que se alinha ao conceito de refatoração para resol
ver essa situação é a de','{"A": "implementar verificações externas no código para capturar mais erros em tempo real e de execução.", "B": "priorizar o lançamento de novas funcionalidades antes de realizar qualquer refatoração no código existente.", "C": "reescrever códigos-fonte confusos que não deman dam modificações, tornando-os mais claros, com o objetivo de subdividir o problema.", "D": "otimizar o desempenho, com vistas a conjugar a ace leração do tempo de resposta e um código mais fácil de operar.", "E": "modificar a estrutura interna do software de forma a torná-lo mais compreensível e menos custoso, preser vando seu comportamento observável."}'::jsonb,'E','A alternativa E é a correta: “modificar a estrutura interna do software de forma a torná-lo mais compreensível e menos custoso, preser vando seu comportamento observável.”. Tema: Informática básica (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Algoritmos e programação','M desempenha o papel de líder de arquitetura de software
em uma empresa. Percebeu, junto com sua equipe, a ne
cessidade de desenvolver, em uma linguagem orientada a
objetos, um esqueleto de um algoritmo, composto por um
conjunto de passos na sua superclasse. A definição de al
guns desses passos deverá ser postergada para as suas
subclasses. Vale destacar que a estrutura do algoritmo,
ou seja, a ordem, definida na superclasse, em que os pas
sos serão executados não poderá ser mudada, podendo
-se alterar, a partir das subclasses, o que será executado
por alguns dos passos.
Nesse caso, o padrão de projeto utilizado por M e sua
equipe é o','{"A": "Façade", "B": "Observer", "C": "Abstract Factory", "D": "Factory Method", "E": "Template Method"}'::jsonb,'E','A alternativa E é a correta: “Template Method”. Tema: Algoritmos e programação (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Informática básica','Seja a seguinte árvore binária:
Suponha que essa árvore seja percorrida em pós-ordem
e que os valores de seus nós sejam inseridos em uma fila
à medida que forem visitados. Essa fila corresponde a um
array (a) de 10 posições, em que o primeiro elemento é
a[0] e o último elemento é a[9].
Qual fila corresponde ao resultado das operações descri
tas?
0
1
2
3
4
5
6
7
8
9','{"A": "28 40 48 56 36 32 16 21 19 11 0 1 2 3 4 5 6 7 8 9", "B": "56 48 32 36 40 19 21 11 16 28 0 1 2 3 4 5 6 7 8 9", "C": "11 16 19 21 28 32 36 40 48 56 0 1 2 3 4 5 6 7 8 9", "D": "56 48 40 36 32 28 21 19 16 11 0 1 2 3 4 5 6 7 8 9", "E": "28 16 11 21 19 40 36 32 48 56"}'::jsonb,'B','A alternativa B é a correta: “56 48 32 36 40 19 21 11 16 28 0 1 2 3 4 5 6 7 8 9”. Tema: Informática básica (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Atendimento e vendas','Em um determinado modelo conceitual, representado
pelo modelo de entidades e relacionamentos, há duas
entidades, Cliente e Pedido, e um único relacionamento,
chamado Realiza, entre essas entidades. Sabe-se que:
(1) cada pedido deve ser realizado por exatamente um
cliente de cada vez; e
(2) um cliente pode realizar vários pedidos, mas nem todo
cliente faz pedidos.
Nesse cenário, as cardinalidades (min, max), para cada
lado desse relacionamento entre Clientes e Pedidos, de
vem ser representadas por','{"A": "Cliente: (0, 1) Pedido: (1, n)", "B": "Cliente: (0, n) Pedido: (1, n)", "C": "Cliente: (1, 1) Pedido: (0, n)", "D": "Cliente: (1, n) Pedido: (1, 1)", "E": "Cliente: (1, n) Pedido: (0, n)"}'::jsonb,'C','A alternativa C é a correta: “Cliente: (1, 1) Pedido: (0, n)”. Tema: Atendimento e vendas (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Sistemas operacionais','O núcleo do sistema operacional, denominado kernel, é
formado por um conjunto de rotinas que oferecem servi
ços às aplicações dos usuários e ao próprio sistema.
Para usar um serviço do sistema operacional, a aplicação
do usuário aciona a respectiva rotina do kernel através da
técnica','{"A": "buffering", "B": "container", "C": "spooling", "D": "system call", "E": "virtual machine"}'::jsonb,'D','A alternativa D é a correta: “system call”. Tema: Sistemas operacionais (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Sistemas operacionais','A gerência do processador adota uma política de escalo
namento que define os critérios para determinar qual pro
cesso será escolhido para fazer uso do processador. As
características de cada sistema operacional determinam
os principais aspectos da implementação da política de
escalonamento. Um problema crítico nos algoritmos de
escalonamento é o bloqueio de processos por tempo in
definido, conhecido como estagnação (starvation).
A política de escalonamento de processos que pode pro
vocar a estagnação é o','{"A": "First-Come First-Served", "B": "Not Recently Used", "C": "Round Robin", "D": "Second Chance", "E": "Shortest Job First"}'::jsonb,'E','A alternativa E é a correta: “Shortest Job First”. Tema: Sistemas operacionais (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Computação em nuvem','Uma empresa de tecnologia deseja lançar um novo apli
cativo web e precisa de uma solução que facilite a implan
tação sem que sua equipe precise gerenciar servidores,
sistemas operacionais ou atualizações de infraestrutura. A
empresa optou pela utilização do modelo de computação
em nuvem.
Nesse contexto, a empresa deve adotar o modelo','{"A": "IaaS, cuja operação ocorre automaticamente, sem ne cessidade de distribuir dados ou coordenar sistemas, pela independência de operação.", "B": "IaaS, que oferece controle total sobre toda a infra estrutura da nuvem, permitindo ao usuário gerenciar completamente todos os aspectos do ambiente.", "C": "PaaS, que permite ao usuário implantar aplicações utilizando linguagens e ferramentas suportadas pelo provedor, sem a necessidade de gerenciar a infraes trutura subjacente.", "D": "PaaS, adequado ao contexto de aplicações portáteis, ou ao de aplicações que demandam tempo real de resposta, considerando que os usuários não geren ciam nem controlam a infraestrutura de nuvem.", "E": "SaaS, que opera de forma isolada para cada clien te, garantindo conformidade regulatória global e total transparência nas práticas de segurança."}'::jsonb,'C','A alternativa C é a correta: “PaaS, que permite ao usuário implantar aplicações utilizando linguagens e ferramentas suportadas pelo provedor, sem a necessidade de gerenciar a infraes trutura subjacente.”. Tema: Computação em nuvem (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Química geral','Um programador está escrevendo um código e resolveu
usar um operador ternário.
Considerando o uso do operador ternário em programa
ção, esse programador tem o seguinte objetivo:','{"A": "criar um loop que itera sobre um conjunto de valores.", "B": "atribuir um valor a uma variável com base em uma condição.", "C": "definir múltiplas condições em uma única estrutura de controle.", "D": "lidar com exceções e evitar que o programa termine inesperadamente.", "E": "executar um bloco de código repetidamente até que uma condição seja satisfeita."}'::jsonb,'B','A alternativa B é a correta: “atribuir um valor a uma variável com base em uma condição.”. Tema: Química geral (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
