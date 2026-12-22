insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Bancário III - Suporte','CESGRANRIO','Banco do Estado de Sergipe (BANESE)',2025,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/130333/cesgranrio-2025-banese-tecnico-bancario-iii-suporte-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial (arquivo sem marca de alteração e sem anuladas; definitivo divulgado em 06/05/2025)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/130333/cesgranrio-2025-banese-tecnico-bancario-iii-suporte-gabarito.pdf','superior','Bancária','Nordeste' from (values
('Informática','Engenharia civil','Uma unidade de disco rígido (Hard Disk Drive – HDD)
magnético é formada por discos (pratos) empilhados em
um único eixo comum, mas que mantém um espaçamen
to entre os discos suficiente para as cabeças de leitura
percorrerem o disco no sentido radial. A organização dos
dados num disco é feita com um conjunto concêntrico de
anéis, chamados de trilhas. Cada trilha tem a mesma lar
gura da cabeça e é dividida em setores. Todas as cabeças
sempre estão posicionadas nas mesmas trilhas dos seus
respectivos discos.
A junção de todas trilhas de mesmo número de todas as
faces de todos os discos forma o conceito lógico de','{"A": "bloco", "B": "cluster", "C": "cilindro", "D": "partição", "E": "segmento 80 A gerência de dispositivos realizada pelo sistema opera cional é organizada em camadas e estruturada para tor nar as operações de E/S (Entrada/Saída) o mais simples possível para as aplicações dos usuários. Algumas cama das são implementadas via software e outras via hardwa re. Uma dessas camadas de software tem como função receber comandos gerais sobre acessos aos dispositivos e traduzi-los para comandos específicos que poderão ser executados pelos controladores. Qual o nome dessa camada de software? (A) biblioteca de E/S (B) device driver (C) sistema de arquivos (D) subsistema de E/S (E) system call"}'::jsonb,'C','A alternativa C é a correta: “cilindro”. Tema: Engenharia civil (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Informática básica','O deadlock é a situação na qual os processos envolvidos
aguardam por um recurso que nunca estará disponível ou
por um evento que nunca ocorrerá. Quatro condições de
vem ocorrer ao mesmo tempo em um sistema para confi
gurar a situação de deadlock.
Além da condição de espera circular, as demais condi
ções são as seguintes:','{"A": "estagnação; reentrância; não preempção.", "B": "estagnação; exclusão mútua; posse e espera.", "C": "estagnação; exclusão mútua; reentrância.", "D": "posse e espera; reentrância; não preempção.", "E": "exclusão mútua; posse e espera; não preempção."}'::jsonb,'E','A alternativa E é a correta: “exclusão mútua; posse e espera; não preempção.”. Tema: Informática básica (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Algoritmos e programação','Um remetente precisa transmitir um documento digital
através de uma rede de dados não confiável. Para as
segurar a confidencialidade (sigilo) do documento digital,
o remetente pode criptografá-lo usando um algoritmo de
cifragem simétrica e uma chave secreta. Dessa forma, o
texto cifrado do documento pode ser enviado com segu
rança para o destinatário através da rede de dados.
Para compartilhar a chave secreta de forma segura com o
destinatário através da rede de dados, de modo que essa
chave seja exposta apenas para o destinatário, o reme
tente deve criptografar a chave secreta com','{"A": "outra chave secreta gerada pelo remetente e enviar essa nova chave para o destinatário através da rede de dados.", "B": "a sua chave privada e enviar o resultado da cifragem assimétrica para o destinatário através da rede de da dos.", "C": "a chave privada do destinatário e enviar o resultado da cifragem assimétrica para o destinatário através da rede de dados.", "D": "a chave pública do destinatário e enviar o resultado da cifragem assimétrica para o destinatário através da rede de dados.", "E": "a chave pública de um terceiro confiável e enviar o resultado da cifragem assimétrica para o destinatário através da rede de dados."}'::jsonb,'D','A alternativa D é a correta: “a chave pública do destinatário e enviar o resultado da cifragem assimétrica para o destinatário através da rede de dados.”. Tema: Algoritmos e programação (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Informática básica','A política de alocação de páginas da técnica de memó
ria virtual por paginação determina quantos frames cada
processo pode manter na memória principal. Em algumas
situações, quando um processo atinge o seu limite de
alocação de frames e necessita alocar novas páginas na
memória principal, o sistema operacional deve selecionar,
dentre as diversas páginas alocadas, qual deverá ser libe
rada com base numa política de substituição de páginas.
O algoritmo de substituição de páginas tem por objetivo
selecionar os frames que tenham as menores chances de
serem referenciados em um futuro próximo.
Em particular, o algoritmo Least-Recently-Used (LRU)','{"A": "usa apenas uma lista de páginas alocadas e seleciona o frame que foi utilizado primeiro e que está há mais tempo na memória.", "B": "usa um contador de referências em cada frame e se leciona o frame que foi menos referenciado.", "C": "usa um marcador de tempo da última referência em cada frame e seleciona o frame que está há mais tem po sem ser referenciado.", "D": "combina uma lista de páginas alocadas (LPA) com uma lista de páginas livres (LPL) e seleciona o frame em uso há mais tempo na memória, movendo-o da LPA para a LPL.", "E": "usa um bit de referência e um bit de modificação em cada frame e classifica os frames em função desses bits em quatro categorias, selecionando o frame clas sificado na categoria inferior."}'::jsonb,'C','A alternativa C é a correta: “usa um marcador de tempo da última referência em cada frame e seleciona o frame que está há mais tem po sem ser referenciado.”. Tema: Informática básica (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Informática básica','O IEEE 802.1X é um padrão para controle de acesso à
rede que fornece um mecanismo de autenticação para
dispositivos que desejam conectar-se a uma LAN ou
WLAN. Dentre os componentes desse padrão, há um que
atua como um intermediário entre o requerente do acesso
e o servidor de autenticação. Ele funciona solicitando in
formações de identidade do dispositivo, verificando essas
informações com o servidor de autenticação e retransmi
tindo uma resposta ao requerente.
Esse componente é o','{"A": "autenticador", "B": "controlador", "C": "defensor", "D": "procurador", "E": "repassador"}'::jsonb,'A','A alternativa A é a correta: “autenticador”. Tema: Informática básica (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Redes de computadores','Os sistemas de armazenamento de dados se diferenciam
pelo tipo de armazenamento, escalabilidade, custo e com
partilhamento de dados. Um desses sistemas de armaze
namento possui sistema operacional de rede e permite
o compartilhamento de arquivos e pastas de um sistema
de arquivos, usando protocolos de comunicação padroni
zados, como o Network File System (NFS) e o Common
Internet File System (CIFS).
Esse sistema de armazenamento é conhecido como','{"A": "DAS", "B": "Fibre Channel", "C": "iSCSI", "D": "NAS", "E": "SAN"}'::jsonb,'D','A alternativa D é a correta: “NAS”. Tema: Redes de computadores (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Assistência social - SUAS','A gerência de memória virtual utiliza a técnica de mapea
mento para traduzir endereços virtuais em endereços re
ais. Esse mapeamento é realizado com o apoio de uma
memória especial que mantém apenas as traduções dos
endereços virtuais das páginas mais recentemente refe
renciadas. Essa memória utiliza o esquema de mapea
mento associativo que permite verificar simultaneamen
te em todas as suas entradas a presença do endereço
virtual.
Essa memória é conhecida como','{"A": "High Bandwidth Memory", "B": "Translation Lookaside Buffer", "C": "Dynamic Random-Access Memory", "D": "Synchronous Dynamic Random-Access Memory", "E": "Electrically Erasable Programmable Read-Only Memory"}'::jsonb,'B','A alternativa B é a correta: “Translation Lookaside Buffer”. Tema: Assistência social - SUAS (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Informática básica','Uma equipe de desenvolvimento está implementando
uma solução de clusterização e balanceamento de car
ga para um sistema de microsserviços em uma empresa.
Essa solução deve distribuir o tráfego de forma eficiente
entre múltiplos contêineres e garantir alta disponibilidade.
Após avaliar o cenário descrito, um especialista dessa
equipe optou por uma solução utilizando as tecnologias
Docker Swarm e Nginx.
Nesse contexto, essas tecnologias, quando combinadas,
têm as seguintes funções:','{"A": "Docker Swarm: balanceamento de carga de tráfego HTTP; Nginx: orquestração de contêineres.", "B": "Docker Swarm: balanceamento de carga entre servi dores físicos; Nginx: orquestração de contêineres.", "C": "Docker Swarm: clusterização de contêineres; Nginx: gerenciamento de contêineres.", "D": "Docker Swarm: orquestração e gerenciamento dos contêineres; Nginx: balanceamento da carga, distribuindo o tráfego de rede entre os contêineres.", "E": "Docker Swarm: distribuição de tráfego entre contêineres de forma direta; Nginx: orquestração e gerenciamento dos contêineres."}'::jsonb,'D','A alternativa D é a correta: “Docker Swarm: orquestração e gerenciamento dos contêineres; Nginx: balanceamento da carga, distribuindo o tráfego de rede entre os contêineres.”. Tema: Informática básica (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Engenharia civil','Um mecanismo de sincronização clássico é conhecido
como semáforo. Um semáforo é uma variável inteira não
negativa que só pode ser manipulada por duas instru
ções, chamadas de instruções Down e Up. Para evitar a
espera ocupada, que desperdiça tempo de processamen
to da máquina, a operação Down utiliza uma estrutura de
dados, geralmente uma First In, First Out (FIFO).
Quando um processo executa a instrução Down num se
máforo que tem o valor zero, o processo','{"A": "segue a sua execução normal, e o semáforo perma nece com o valor zero.", "B": "segue a sua execução normal, e o semáforo é incre mentado de uma unidade.", "C": "entra no estado de espera, e o semáforo permanece com o valor zero.", "D": "entra no estado de espera, e o semáforo é incremen tado de uma unidade.", "E": "entra no estado de espera, e outro processo é retirado da fila de espera do semáforo."}'::jsonb,'C','A alternativa C é a correta: “entra no estado de espera, e o semáforo permanece com o valor zero.”. Tema: Engenharia civil (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Normas Regulamentadoras - NRs','Unidades de estado sólido (Solid State Drive – SSD) se
tornaram gradualmente o foco para aprimorar os equipa
mentos de armazenamento com um aumento significativo
do desempenho de leitura e escrita de dados. Porém, um
SSD do tipo flash NAND é capaz de suportar apenas um
número limitado de ciclos de escrita, que varia de acordo
com o tipo de célula de memória flash NAND. Para mini
mizar esse problema, o controlador do SSD deve usar al
guma técnica para prolongar a vida útil da memória flash,
usando todas as células de memória de forma equilibrada.
Numa dessas técnicas, cada vez que um bloco de dados
é reescrito na memória flash, ele é escrito em um novo
local. No entanto, blocos de memória flash que armaze
nam dados que não sofrem modificação não participam
do controle de desgaste. Dessa forma, blocos que arma
zenam dados frequentemente modificados se desgastam
mais do que os blocos que armazenam dados raramente
modificados.
Essa técnica é conhecida como','{"A": "dynamic wear leveling", "B": "dynamic write balancing", "C": "static wear leveling", "D": "static write balancing", "E": "write-wear balancing"}'::jsonb,'A','A alternativa A é a correta: “dynamic wear leveling”. Tema: Normas Regulamentadoras - NRs (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
