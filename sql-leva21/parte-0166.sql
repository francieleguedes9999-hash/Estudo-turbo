insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Bancário III - Suporte','CESGRANRIO','Banco do Estado de Sergipe (BANESE)',2025,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/130333/cesgranrio-2025-banese-tecnico-bancario-iii-suporte-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial (arquivo sem marca de alteração e sem anuladas; definitivo divulgado em 06/05/2025)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/130333/cesgranrio-2025-banese-tecnico-bancario-iii-suporte-gabarito.pdf','superior','Bancária','Nordeste' from (values
('Informática','Informática básica','As ferramentas Zabbix, Prometheus, ElasticSearch e
Grafana são usadas para monitoração e observabilidade.
Nesse contexto, um técnico de suporte de um banco re
cebeu a tarefa de escolher a ferramenta adequada para
cada uma das seguintes tarefas.
Tarefa 1 – coleta de métricas e de séries temporais em
tempo real;
Tarefa 2 – armazenamento e busca de logs;
Tarefa 3 – monitoramento da disponibilidade de dispositivos; e
Tarefa 4 – visualização de dados.
As ferramentas a serem utilizadas para as tarefas descri
tas são, respectivamente,
Tarefa 1
Tarefa 2
Tarefa 3
Tarefa 4','{"A": "ElasticSearch Prometheus Grafana Zabbix", "B": "Zabbix Prometheus ElasticSearch Grafana", "C": "Grafana ElasticSearch Zabbix Prometheus", "D": "Prometheus ElasticSearch Zabbix Grafana", "E": "Prometheus Grafana ElasticSearch Zabbix"}'::jsonb,'D','A alternativa D é a correta: “Prometheus ElasticSearch Zabbix Grafana”. Tema: Informática básica (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Informática básica','O Redundant Array of Independent Disks (RAID) é um ar
ranjo de discos que distribui a gravação de dados entre
os discos, com o objetivo de melhorar o desempenho, a
confiabilidade e a capacidade de armazenamento.
No caso do RAID 5, para melhorar, respectivamente, o
desempenho e a confiabilidade, são adotadas as seguin
tes técnicas:','{"A": "espelhamento e paridade de bloco distribuída e inter calada", "B": "espelhamento e paridade de bloco dupla distribuída e intercalada", "C": "striping e espelhamento", "D": "striping e paridade de bloco distribuída e intercalada", "E": "striping e paridade de bloco dupla distribuída e inter calada"}'::jsonb,'D','A alternativa D é a correta: “striping e paridade de bloco distribuída e intercalada”. Tema: Informática básica (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Redes de computadores','Os Interior Gateway Protocols (IGPs) são usados para
trocar informações de roteamento entre gateways, como
roteadores, dentro de um sistema autônomo. Protocolos
de roteamento que usam algoritmo de vetor de distância
fornecem, a cada roteador na rede, informações sobre
destinos e o custo (quantidade de saltos) para atingir es
ses destinos.
Um IGP baseado em vetor de distância é o','{"A": "BGP", "B": "IDRP", "C": "IS-IS", "D": "OSPF", "E": "RIP"}'::jsonb,'E','A alternativa E é a correta: “RIP”. Tema: Redes de computadores (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Artes e cultura','A engenharia social é uma ação maliciosa que usa técni
cas de manipulação de pessoas para ganhar a confian
ça delas e persuadi-las a cometer erros, fornecer infor
mações sensíveis ou burlar uma política de segurança.
Um exemplo dessa ação maliciosa é quando o agente de
ameaça faz falsas promessas para atrair a vítima para
uma armadilha com o intuito de convencê-la a revelar in
formações pessoais ou instalar software infectado com
código malicioso. Em geral, essa ação é realizada através
de propagandas tentadoras ou promoções on-line, como
jogos grátis ou download de filmes, streaming de músicas
ou atualizações de smartphones.
Esse exemplo de engenharia social é conhecido como','{"A": "BEC", "B": "baiting", "C": "diversion theft", "D": "scareware", "E": "tailgating"}'::jsonb,'B','A alternativa B é a correta: “baiting”. Tema: Artes e cultura (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Computação em nuvem','Um grande banco está considerando migrar sua infraes
trutura para a computação em nuvem. A equipe responsá
vel por essa migração busca uma solução que permita ter
escalabilidade para lidar com picos de demanda e contro
le total sobre o ambiente de execução de suas aplicações,
além da possibilidade de reduzir custos, pagando apenas
pelos recursos usados na nuvem.
Com base nesses requisitos, a solução adequada para o
banco será utilizar uma nuvem','{"A": "privada com modelo de serviço SaaS.", "B": "pública com modelo de serviço PaaS.", "C": "privada com modelo de serviço IaaS.", "D": "pública com modelo de serviço IaaS.", "E": "híbrida, combinando os modelos de serviço SaaS e PaaS."}'::jsonb,'D','A alternativa D é a correta: “pública com modelo de serviço IaaS.”. Tema: Computação em nuvem (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Informática básica','O modelo de referência Open Systems Interconnection
(OSI) é uma estrutura conceitual que descreve como dis
positivos e aplicativos se comunicam em uma rede. Esse
modelo é dividido em sete camadas distintas, cada uma
com responsabilidades específicas, que vão desde cone
xões físicas de hardware até interações de aplicativos de
alto nível.
Dentre essas camadas, a camada de sessão','{"A": "gerencia estruturas de dados abstratas com base em uma codificação padrão de sintaxe e semântica para possibilitar o intercâmbio de informações entre equi pamentos que utilizam diferentes representações de dados.", "B": "trata da transmissão do fluxo de bits não estruturado pelo meio físico e lida com características mecânicas, elétricas, funcionais e de procedimento para acessar o meio físico.", "C": "oferece as facilidades de controle de diálogo, geren ciamento de token e controle de sincronização.", "D": "garante a entrega fim a fim de mensagens das cama das superiores com controle de erro e fluxo, fornecen do comunicação orientada a conexão e sem conexão.", "E": "controla a operação da sub-rede e determina a ma neira como os pacotes são roteados da origem até o destino."}'::jsonb,'C','A alternativa C é a correta: “oferece as facilidades de controle de diálogo, geren ciamento de token e controle de sincronização.”. Tema: Informática básica (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Atendimento e vendas','Uma startup bancária está enfrentando dificuldades em
lidar com picos de tráfego durante promoções sazonais.
A equipe de TI dessa startup está considerando migrar
sua infraestrutura para a nuvem, buscando uma solução
que permita:
- aumentar ou reduzir os recursos automaticamente com
base na demanda;
- implementar rapidamente novos servidores ou servi
ços, sem a necessidade de intervenção da equipe de
suporte; e
- pagar apenas pelos recursos efetivamente utilizados.
Com base nesses requisitos, os conceitos fundamentais
de computação em nuvem mais relevantes para atender
às demandas dessa startup são, respectivamente,','{"A": "elasticidade, autoatendimento e pay-per-use", "B": "escalabilidade horizontal, automação e custo fixo", "C": "resiliência, autoatendimento e escalabilidade vertical", "D": "alta disponibilidade, redundância e pagamento anteci pado", "E": "redundância, escalabilidade vertical e pagamento por assinatura"}'::jsonb,'A','A alternativa A é a correta: “elasticidade, autoatendimento e pay-per-use”. Tema: Atendimento e vendas (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Ética e compliance','Antispam é uma medida de segurança cibernética que
protege os usuários de mensagens não solicitadas e in
desejadas (conhecidas como spam) em suas caixas de
entrada de e-mail. Os filtros de spam costumam usar re
conhecimento de padrões, listas negras e algoritmos de
filtragem para identificar spam. Um desses filtros, ampla
mente adotado pelas ferramentas antispam, usa proba
bilidade para analisar o conteúdo de e-mails e determi
nar se são spam. O filtro é treinado usando um conjunto
de e-mails conhecidos, tanto spam quanto legítimos. Em
seguida, atribuem-se pesos às características do e-mail,
como palavras-chave, cabeçalhos e endereços de reme
tentes. Quando um novo e-mail chega, o filtro calcula a
probabilidade de ser spam ou legítimo nessas caracterís
ticas. Então, o e-mail é classificado como spam ou legíti
mo com base na probabilidade calculada.
Esse filtro é conhecido como','{"A": "AVT", "B": "DNL", "C": "DNR", "D": "Bayesian", "E": "Kalman"}'::jsonb,'D','A alternativa D é a correta: “Bayesian”. Tema: Ética e compliance (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Informática básica','Um ataque cibernético é qualquer esforço intencional para
roubar, expor, alterar, desabilitar ou destruir dados, aplica
tivos ou outros ativos por meio de acesso não autorizado
a uma rede, sistema de computador ou dispositivo digital.
Um ataque pode ser caracterizado de acordo com a sua
intenção, seu ponto de origem ou seu método de entrega.
Como exemplo da característica de intenção, um ataque
passivo','{"A": "interrompe serviços do alvo.", "B": "altera a funcionalidade do alvo.", "C": "realiza uma interação direta com o alvo.", "D": "observa os dados transmitidos de/para o alvo.", "E": "requer que o atacante se passe por um usuário legíti mo do alvo."}'::jsonb,'D','A alternativa D é a correta: “observa os dados transmitidos de/para o alvo.”. Tema: Informática básica (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Sistemas operacionais','Em uma empresa que utiliza Red Hat Enterprise Linux
(RHEL) para gerenciar seus servidores, um funcionário
da equipe de suporte recebeu as seguintes demandas:
- os usuários precisam acessar seus arquivos de qual
quer máquina da rede, mas atualmente os arquivos es
tão armazenados localmente em cada computador;
- os administradores desejam implementar uma autenti
cação centralizada para simplificar o gerenciamento de
contas de usuários.
A combinação de soluções que devem ser implementadas
para resolver essas demandas é','{"A": "configurar um servidor NFS para compartilhamento de arquivos e um servidor LDAP para autenticação cen tralizada.", "B": "configurar o Samba para compartilhamento de arqui vos e o DNS para autenticação centralizada.", "C": "implementar o FTP para transferência de arquivos e o PAM para autenticação local.", "D": "utilizar o rsync para sincronização de arquivos entre máquinas e um servidor RADIUS para autenticação.", "E": "configurar o SSHFS para montagem de arquivos re motos e o Kerberos para autenticação."}'::jsonb,'A','A alternativa A é a correta: “configurar um servidor NFS para compartilhamento de arquivos e um servidor LDAP para autenticação cen tralizada.”. Tema: Sistemas operacionais (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
