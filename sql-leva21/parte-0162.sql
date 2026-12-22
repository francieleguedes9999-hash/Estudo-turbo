insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Bancário III - Desenvolvimento','CESGRANRIO','Banco do Estado de Sergipe (BANESE)',2025,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/130332/cesgranrio-2025-banese-tecnico-bancario-iii-desenvolvimento-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial (arquivo sem marca de alteração e sem anuladas; definitivo divulgado em 06/05/2025)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/130332/cesgranrio-2025-banese-tecnico-bancario-iii-desenvolvimento-gabarito.pdf','superior','Bancária','Nordeste' from (values
('Informática','Banco de dados','Um importante problema de segurança para os sistemas
operacionais é a autenticação, um processo de seguran
ça que visa comprovar a identidade de um usuário. O sis
tema de proteção deve identificar os usuários para prover
a correta autorização de acesso aos recursos do sistema.
Um processo de autenticação amplamente utilizado pelos
sistemas é a validação de credenciais de acesso forma
das por nome e senha. Para proteger as senhas armaze
nadas no banco de dados, é comum temperar a senha
(password salting) e usar um algoritmo de HASH.
As técnicas de salting e HASH são adotadas simultanea
mente nos esquemas','{"A": "Bcrypt e PBKDF2", "B": "Bcrypt e RC4", "C": "Bcrypt e AES", "D": "AES e PBKDF2", "E": "AES e RC4"}'::jsonb,'A','A alternativa A é a correta: “Bcrypt e PBKDF2”. Tema: Banco de dados (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Informática básica','Em 1976, Peter Chen propôs o Modelo Entidade-Relacio
namento (MER) para projetos de bancos de dados.
No MER, um atributo composto é aquele que se aplica
às(aos)','{"A": "entidades apenas, podendo representar atributos que assumem múltiplos valores.", "B": "entidades apenas, permitindo que sejam identificadas, pois o atributo não pode ser opcional, nem assumir valor nulo.", "C": "entidades ou aos relacionamentos e que pode ser subdividido, de modo que cada subcomponente pos sui significado próprio.", "D": "entidades ou aos relacionamentos e que não pode ser dividido em subcomponentes, sendo considerado indivisível.", "E": "relacionamentos apenas, especificamente os binários."}'::jsonb,'C','A alternativa C é a correta: “entidades ou aos relacionamentos e que pode ser subdividido, de modo que cada subcomponente pos sui significado próprio.”. Tema: Informática básica (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Informática básica','Um técnico bancário está aprofundando seus conhe
cimentos em testes de software, buscando identificar o
mais adequado para avaliar o limite de capacidade do sis
tema e como ele se comporta sob pressão, considerando,
inclusive, seu tempo de resposta e sua escalabilidade.
Nesse contexto, o técnico deve utilizar o teste de','{"A": "acessibilidade", "B": "carga", "C": "segurança", "D": "usabilidade", "E": "vulnerabilidade"}'::jsonb,'B','A alternativa B é a correta: “carga”. Tema: Informática básica (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Banco de dados','Considere duas transações, T1 e T2, que efetuam operações de bloqueio (lock) e desbloqueio (unlock), além de opera
ções de leitura (read) e gravação (write), sobre itens P e Q em um banco de dados relacional. Um SGBD precisa definir
um escalonamento (schedule) que execute essas duas transações intercaladas no tempo, satisfazendo o protocolo de
controle de concorrência por bloqueio em duas fases (2PL - 2 phase locking).
Qual escalonamento satisfaz o protocolo 2PL?','{"A": "T2: lock(Q) T2: read(Q) T2: write(Q) T2: unlock(Q) T1: lock(P) T1: read(P) T1: unlock(P) T1: lock(Q) T1: write(Q) T1: unlock(Q)", "B": "T1: lock(P) T1: read(P) T1: unlock(P) T1: lock(Q) T1: write(Q) T1: unlock(Q) T2: lock(Q) T2: read(Q) T2: write(Q) T2: unlock(Q)", "C": "T2: lock(Q) T2: read(Q) T1: lock(Q) T1: write(Q) T1: unlock(Q) T1: lock(P) T1: read(P) T1: unlock(P) T2: write(Q) T2: unlock(Q)", "D": "T1: lock(P) T2: lock(Q) T1: read(P) T1: unlock(P) T1: lock(Q) T1: write(Q) T1: unlock(Q) T2: read(Q) T2: write(Q) T2: unlock(Q)", "E": "T1: lock(P) T1: lock(Q) T1: read(P) T1: write(Q) T1: unlock(P) T1: unlock(Q) T2: lock(Q) T2: read(Q) T2: write(Q) T2: unlock(Q)"}'::jsonb,'E','A alternativa E é a correta: “T1: lock(P) T1: lock(Q) T1: read(P) T1: write(Q) T1: unlock(P) T1: unlock(Q) T2: lock(Q) T2: read(Q) T2: write(Q) T2: unlock(Q)”. Tema: Banco de dados (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Algoritmos e programação','Uma empresa especializada em desenvolvimento de
software para gestão bancária enfrenta problemas fre
quentes com erros inesperados em seu sistema de
processamento de empréstimos. Muitos desses erros
ocorrem devido a entradas inválidas, falta de validação
adequada e contratos mal definidos entre os módulos do
sistema. Para garantir que os componentes do software
se comuniquem corretamente e respeitem regras bem de
finidas, o arquiteto de software propõe a adoção da Pro
gramação por Contrato (Design by Contract – DbC).
Nesse contexto, o uso da Programação por Contrato
(Design by Contract – DbC) é adequado pois ela','{"A": "adiciona verificações redundantes de erro em pontos aleatórios do código para evitar falhas inesperadas.", "B": "emprega assertivas para validar entradas externas em qualquer parte do código, independentemente de sua origem, e em qualquer estágio de execução.", "C": "implementa contratos explícitos, entre métodos e seus consumidores, definindo pré-condições, pós -condições e invariantes para garantir o correto fun cionamento do sistema.", "D": "incorpora mecanismos de confiabilidade ao final do processo de implementação e documentação, objeti vando a corretude dos programas.", "E": "utiliza exceções para capturar e corrigir automatica mente qualquer erro de entrada nos métodos."}'::jsonb,'C','A alternativa C é a correta: “implementa contratos explícitos, entre métodos e seus consumidores, definindo pré-condições, pós -condições e invariantes para garantir o correto fun cionamento do sistema.”. Tema: Algoritmos e programação (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Engenharia civil','Uma plataforma de streaming de vídeos tem enfrentado
instabilidades durante lançamentos de novos conteúdos
populares. Durante esses períodos de pico, o sistema
apresenta lentidão e, em alguns casos, sai do ar, preju
dicando a experiência dos usuários. Atualmente, os servi
dores estão configurados para operar com uma capacida
de fixa, sem ajustes automáticos de recursos. A empresa
precisa de uma solução que melhore a escalabilidade e
a resiliência da plataforma, garantindo um desempenho
estável mesmo sob alta demanda.
Uma solução para garantir que a plataforma de streaming
mantenha um desempenho estável mesmo durante picos
de acessos é','{"A": "escalar horizontalmente a plataforma, aumentando o poder de processamento e armazenamento dos servi dores existentes.", "B": "criar réplicas manuais dos servidores sempre que um pico de demanda for detectado, garantindo que a in fraestrutura suporte a carga.", "C": "manter um maior número de máquinas mais potentes e implementar a escalabilidade vertical, a fim de ga rantir a robustez do sistema.", "D": "reduzir, sem mecanismo de escalabilidade automáti ca, a quantidade de servidores ativos nos horários de menor tráfego para economizar custos.", "E": "implementar escalabilidade automática, ajustando dinamicamente as instâncias conforme a demanda, com capacidade extra para suprir atrasos na ativação de novos recursos."}'::jsonb,'E','A alternativa E é a correta: “implementar escalabilidade automática, ajustando dinamicamente as instâncias conforme a demanda, com capacidade extra para suprir atrasos na ativação de novos recursos.”. Tema: Engenharia civil (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Informática básica','Uma estação de trabalho está configurada com o endere
ço e a máscara IPv4 a seguir: 10.0.240.167/27.
Para enviar uma mensagem de difusão (broadcast) para
todas as estações da mesma rede lógica IPv4, essa esta
ção deve usar o endereço','{"A": "10.0.240.1", "B": "10.0.240.127", "C": "10.0.240.191", "D": "10.0.240.225", "E": "10.0.240.255"}'::jsonb,'C','A alternativa C é a correta: “10.0.240.191”. Tema: Informática básica (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Atendimento e vendas','A prática de Garantia da Qualidade de Software visa ga
rantir a qualidade de um software e envolve atividade rea
lizada ao longo do seu ciclo de vida.
Sobre essa prática, verifica-se que','{"A": "a manutenção de software é realizada após a entrega final do produto e não exige a implementação de no vos testes ou atualizações no sistema.", "B": "a gerência de configuração envolve o controle e o mo nitoramento das mudanças nos requisitos do sistema sem afetar a documentação do código-fonte ou o con trole de versões.", "C": "a garantia da qualidade inclui a aplicação de pro cessos e métodos para assegurar que o produto de software atenda aos requisitos e às expectativas do cliente ao longo de todo o ciclo de vida do projeto.", "D": "o teste automatizado é utilizado após o lançamento do sistema e se restringe à correção de problemas pós-lançamento.", "E": "os modelos de ciclo de vida de software, como o mo delo cascata, são utilizados para testar o software em etapas intermediárias do desenvolvimento, sendo dis pensado seu uso na fase de implementação."}'::jsonb,'C','A alternativa C é a correta: “a garantia da qualidade inclui a aplicação de pro cessos e métodos para assegurar que o produto de software atenda aos requisitos e às expectativas do cliente ao longo de todo o ciclo de vida do projeto.”. Tema: Atendimento e vendas (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Atendimento e vendas','O Domain Name System (DNS) é implementado como um
sistema distribuído usando o paradigma cliente-servidor
e possui três componentes: a base de dados distribuída,
os servidores de nomes e os clientes (conhecidos como
resolvedores). A base de dados distribuída é hierárquica
e composta por registros de recursos que são mantidos
pelos servidores e consultados pelos clientes. Um desses
registros de recursos contém múltiplos campos com infor
mações administrativas sobre o domínio, como o nome
do servidor de nomes primário, o endereço de e-mail do
responsável, o número de série do banco de dados, entre
outras.
Esse registro de recurso é o','{"A": "DS", "B": "NS", "C": "PTR", "D": "SOA", "E": "CNAME"}'::jsonb,'D','A alternativa D é a correta: “SOA”. Tema: Atendimento e vendas (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Informática básica','Uma empresa de comércio eletrônico está realizando uma
auditoria de segurança para garantir que as transações
realizadas em seu site sejam protegidas contra intercep
tação e ataques cibernéticos. Para decidir qual protocolo
utilizar para criptografar a comunicação entre os clientes
e o servidor, a equipe de TI está analisando as diferenças
entre os protocolos SSL e TLS para fazer a escolha mais
segura e eficiente.
Ao avaliar os protocolos SSL e TLS para garantir a se
gurança das conexões, essa equipe deve considerar que
o(s) protocolo(s)','{"A": "SSL 3.0 tem processamento criptográfico assimétrico que é especificado pela designação de palavra-chave apropriada depois da especificação do tipo de campo.", "B": "SSL utiliza a estratégia upward negotiation para im pedir que o servidor aumente o nível de segurança da transação, mesmo quando o uso de algoritmos mais fortes é suportado pelo cliente.", "C": "TLS 1.3 implementou a compressão do pacote IPv4 ou IPv6, mantendo o mecanismo de negociação da versão TLS 1.2.", "D": "TLS substituiu o SSL 3.0, por SSL ter sido alvo de di versos ataques no seu mecanismo de troca de chaves e esquemas de criptografia.", "E": "SSL e TLS utilizam cadeias de certificados digitais para anonimizar de identidade do emissor de um cer tificado."}'::jsonb,'D','A alternativa D é a correta: “TLS substituiu o SSL 3.0, por SSL ter sido alvo de di versos ataques no seu mecanismo de troca de chaves e esquemas de criptografia.”. Tema: Informática básica (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
