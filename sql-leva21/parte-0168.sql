insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Bancário III - Suporte','CESGRANRIO','Banco do Estado de Sergipe (BANESE)',2025,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/130333/cesgranrio-2025-banese-tecnico-bancario-iii-suporte-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial (arquivo sem marca de alteração e sem anuladas; definitivo divulgado em 06/05/2025)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/130333/cesgranrio-2025-banese-tecnico-bancario-iii-suporte-gabarito.pdf','superior','Bancária','Nordeste' from (values
('Informática','Algoritmos e programação','Uma empresa deseja automatizar a alocação de recur
sos em seu data center utilizando Inteligência Artificial (IA)
com base em padrões históricos de uso. A ideia é que a IA
analise os dados de consumo e ajuste automaticamente
os recursos computacionais, prevenindo sobrecargas e
otimizando custos.
Para essa automação, deve ser utilizada uma aplicação
de aprendizado de máquina que','{"A": "treine um modelo de aprendizado supervisionado para prever picos de demanda e ajustar os recursos automaticamente.", "B": "utilize um script de programação que aloque recursos fixos, independentemente da carga.", "C": "configure um sistema de balanceamento de carga ma nual para gerenciar a utilização de recursos.", "D": "implemente um modelo de aprendizado não supervi sionado para criar backups automáticos.", "E": "treine um modelo de aprendizado não supervisionado para alocação independente de carga."}'::jsonb,'A','A alternativa A é a correta: “treine um modelo de aprendizado supervisionado para prever picos de demanda e ajustar os recursos automaticamente.”. Tema: Algoritmos e programação (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Arquivologia e gestão documental','O gerenciamento dos espaços alocados aos arquivos é
de fundamental importância para o sistema de arquivos.
Como os arquivos são criados e eliminados frequente
mente, os segmentos livres vão-se fragmentando em pe
quenos pedaços por todo o disco, configurando um pro
blema chamado fragmentação de espaços livres.
Essa fragmentação pode atingir um estado crítico e im
possibilitar a alocação de novos arquivos APENAS na(s)
alocação(ões)','{"A": "contígua", "B": "encadeada", "C": "indexada", "D": "contígua e encadeada", "E": "encadeada e indexada"}'::jsonb,'A','A alternativa A é a correta: “contígua”. Tema: Arquivologia e gestão documental (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Segurança da informação','Os cavalos de Troia são programas enganosos que pa
recem executar uma função, mas na verdade executam
outra função maliciosa. Esse malware comumente se
apresenta como um software de interesse do usuário,
mas carrega uma carga maliciosa camuflada. Essa carga
pode ser qualquer coisa, mas cavalos de Troia modernos
camuflam um backdoor que possibilita a um criminoso ter
acesso não autorizado ao computador da vítima.
Esse tipo de cavalo de Troia é conhecido como','{"A": "ArcBomb", "B": "Clicker", "C": "FakeAV", "D": "PSW", "E": "RAT"}'::jsonb,'E','A alternativa E é a correta: “RAT”. Tema: Segurança da informação (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Redes de computadores','A arquitetura de protocolos TCP/IP define um conjunto de
protocolos de comunicação usados para interconectar dis
positivos de rede na Internet. Esses protocolos de comu
nicação também podem ser usados em uma rede privada
de computadores. Suponha um computador W configura
do com o endereço IPv4 e a máscara 200.236.225.100/22,
operando numa rede local na qual o gateway padrão usa
o endereço IPv4 200.236.224.1 e o gateway de borda da
empresa usa o endereço IPv4 200.236.230.1. Sabe-se
que o gateway padrão tem uma outra interface de rede
ligada ponto a ponto com o gateway de borda. Nesse ce
nário, o computador W precisa enviar um pacote para o
computador Y, cujo endereço IPv4 é 200.236.226.150.
Quando esse pacote estiver preparado, a camada de
inter-rede do computador W irá','{"A": "entregar o pacote para o gateway de borda.", "B": "entregar o pacote diretamente para o computador Y.", "C": "entregar o pacote para o gateway padrão da rede local.", "D": "acusar erro pois o gateway padrão não está na rede local do computador W.", "E": "acusar erro pois o gateway padrão não está na rede local do computador Y."}'::jsonb,'B','A alternativa B é a correta: “entregar o pacote diretamente para o computador Y.”. Tema: Redes de computadores (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Comunicação e marketing','Um banco possui filiais conectadas por uma rede WAN,
em diversas localidades, e está enfrentando problemas
de segmentação de tráfego entre departamentos sensí
veis, como Finanças, TI e Recursos Humanos, além de
lentidão na comunicação entre filiais distantes. Para me
lhorar o desempenho e a segurança da rede, a equipe
de suporte técnico está avaliando possíveis soluções para
esses problemas como VLANs, MPLS e SD-WAN.
Considerando-se as necessidades do banco, a melhor
abordagem para resolver os problemas descritos é','{"A": "configurar VLANs, para segmentar o tráfego entre os departamentos sensíveis, e implementar MPLS, para garantir qualidade de serviço entre as filiais.", "B": "utilizar VLANs, pois elas são suficientes para segmen tar o tráfego e para garantir comunicação eficiente en tre as filiais.", "C": "implementar MPLS apenas para as filiais que apre sentem problemas de latência, mantendo, nas de mais, VLANs tradicionais.", "D": "configurar SD-WAN para garantir conectividade otimi zada e priorização de tráfego, eliminando a necessi dade de VLANs e MPLS.", "E": "implementar apenas VLANs para segmentar o tráfego e usar links dedicados para comunicação entre filiais."}'::jsonb,'A','A alternativa A é a correta: “configurar VLANs, para segmentar o tráfego entre os departamentos sensíveis, e implementar MPLS, para garantir qualidade de serviço entre as filiais.”. Tema: Comunicação e marketing (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Redes de computadores','Um ataque bem-sucedido de disfarce pode fazer com que
uma entidade não autorizada ganhe acesso a um sistema
ou desempenhe uma ação maliciosa por posar ilegitima
mente como uma entidade autorizada. Uma das técnicas
de disfarce falsifica o endereço IP (Internet Protocol) de
envio de uma transmissão para obter entrada ilegal em
um sistema seguro.
Essa técnica é conhecida como IP','{"A": "exploiting", "B": "flooding", "C": "misleading", "D": "screening", "E": "spoofing"}'::jsonb,'E','A alternativa E é a correta: “spoofing”. Tema: Redes de computadores (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Arquiteto','CESGRANRIO','Caixa Econômica Federal',2026,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/145282/cesgranrio-2026-caixa-arquiteto-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial alterado em 19/02/2026 (pós-recursos)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/145282/cesgranrio-2026-caixa-arquiteto-gabarito.pdf','superior','Bancária','Nacional' from (values
('Ética no Serviço Público','Algoritmos e programação','Os mecanismos de segurança são utilizados para im
plementar serviços de segurança. Um mecanismo pode
operar por conta própria ou em conjunto com outros para
fornecer um serviço específico. Um dos principais meca
nismos de segurança usa algoritmos matemáticos para
transformar os dados em um código secreto e, subse
quentemente, permite a recuperação dos dados através
de um algoritmo e um ou mais segredos.
Esse mecanismo de segurança é o de','{"A": "assinatura digital", "B": "cifragem de dados simétrica", "C": "resumo de mensagem", "D": "certificação de chave pública", "E": "certificação de carimbo de tempo"}'::jsonb,'B','A alternativa B é a correta: “cifragem de dados simétrica”. Tema: Algoritmos e programação (Ética); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Ética no Serviço Público','Gestão e governança pública','Considere a notícia a seguir sobre a Política de Respon
sabilidade Socioambiental da Caixa Econômica Federal.
A Caixa firmou, nesta segunda-feira (10), durante a
COP 30 em Belém (PA), o compromisso em adotar
práticas empresariais e em executar políticas públicas
direcionadas à transição energética, ao investimento
em infraestrutura sustentável e à preservação de ecos
sistemas. É o chamado Compromisso de Belém para a
Transição Energética justa.
Com o anúncio, o banco reafirma seus compromissos
alinhados às diretrizes internacionais para o desenvol
vimento sustentável, além de promover cooperação
técnica com os participantes e troca de boas práticas
de governança verde.
Disponível em: https://caixanoticias.caixa.gov.br/Paginas/
Not%C3%ADcias/2025/11-NOVEMBRO/CAIXA-adere-ao-
Compromisso-de-Belem-com-foco-na--transicao-energetica
-justa.aspx. Acesso em: 2 dez. 2025. Adaptado.
De acordo com a notícia, o compromisso firmado pela
Caixa é uma das formas de implementação de sua Po
lítica de Responsabilidade Socioambiental porque busca
fomentar o(a)','{"A": "crescimento econômico e o controle social", "B": "desenvolvimento social e o equilíbrio fiscal", "C": "acesso a recursos não renováveis e a economia verde", "D": "política monetária e a governança corporativa", "E": "inclusão social e a preservação ambiental"}'::jsonb,'E','A alternativa E é a correta: “inclusão social e a preservação ambiental”. Tema: Gestão e governança pública (Ética); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Ética no Serviço Público','Ética e compliance','Em julho de 2025, observou-se um movimento atípico de
compra e venda de dólares possivelmente associado ao
anúncio sobre a nova política tarifária que seria imple
mentada pelo presidente dos Estados Unidos. Em função
disso, a Advocacia-Geral da União pediu que a Polícia
Federal (PF) e a Comissão de Valores Mobiliários (CVM)
investigassem se houve o vazamento de informações no
mercado financeiro, no Brasil, para lucrar com a compra
e venda de dólares durante o anúncio do tarifaço ameri
cano. Foi identificado um movimento bilionário suspeito
no mercado de câmbio americano no dia do anúncio do
tarifaço.
Nesse contexto, segundo o Código de Ética, Conduta e
Integridade da Caixa, uma conduta como a descrita, caso
se confirmasse, no âmbito das relações de trabalho com a
Caixa, configuraria conflito de interesses, pois','{"A": "ameaçaria o sigilo bancário no momento em que o co laborador da Caixa tivesse que prestar esclarecimen to à PF e à CVM.", "B": "teria havido, na compra e venda de dólares, envio de dinheiro para o exterior sem a devida autorização le gal e sem declaração às autoridades fiscais, como o Banco Central e a Receita Federal.", "C": "estariam identificadas, nessa prática, transações clan destinas que visam a ocultar a origem de recursos fi nanceiros, prejudicando a política cambial e a estabili dade monetária do país.", "D": "estaria caracterizada a divulgação ou uso de informa ção privilegiada, em proveito próprio ou de terceiros, obtida em razão das atividades exercidas.", "E": "teria ocorrido o uso indevido de dinheiro de particula res para atividades especulativas na bolsa de valores, o que incorre em ato ilícito que causa prejuízo aos cofres públicos."}'::jsonb,'D','A alternativa D é a correta: “estaria caracterizada a divulgação ou uso de informa ção privilegiada, em proveito próprio ou de terceiros, obtida em razão das atividades exercidas.”. Tema: Ética e compliance (Ética); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Ética no Serviço Público','Direitos e garantias fundamentais','A Lei Geral de Proteção de Dados Pessoais (LGPD) do
Brasil dispõe sobre o tratamento de dados pessoais, com
o objetivo de proteger os direitos fundamentais de liberda
de e de privacidade e o livre desenvolvimento da persona
lidade da pessoa natural. As atividades de tratamento de
dados pessoais deverão observar a boa-fé e os princípios
de proteção de dados pessoais elencados na LGPD. Um
desses princípios implica a limitação do tratamento ao mí
nimo necessário para a realização de suas finalidades,
com abrangência dos dados pertinentes, proporcionais e
não excessivos em relação às finalidades do tratamento
de dados.
Esse é o princípio da','{"A": "adequação", "B": "finalidade", "C": "necessidade", "D": "prevenção", "E": "transparência"}'::jsonb,'C','A alternativa C é a correta: “necessidade”. Tema: Direitos e garantias fundamentais (Ética); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
