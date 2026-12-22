insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Bancário III - Desenvolvimento','CESGRANRIO','Banco do Estado de Sergipe (BANESE)',2025,enunciado,alternativas,gabarito,explicacao,'multipla','https://arquivos.qconcursos.com/prova/arquivo_prova/130332/cesgranrio-2025-banese-tecnico-bancario-iii-desenvolvimento-prova.pdf | Gabarito oficial Cesgranrio (gabarito oficial (arquivo sem marca de alteração e sem anuladas; definitivo divulgado em 06/05/2025)), cópia pública fiel do PDF oficial: https://arquivos.qconcursos.com/prova/arquivo_gabarito/130332/cesgranrio-2025-banese-tecnico-bancario-iii-desenvolvimento-gabarito.pdf','superior','Bancária','Nordeste' from (values
('Informática','Banco de dados','A equipe de suporte bancário foi designada para realizar
o Teste de Integração entre os diferentes microsserviços
que compõem um sistema bancário distribuído, como o
gerenciamento de contas, o processamento de paga
mentos e a autenticação de usuários. A comunicação en
tre os módulos do sistema é realizada por meio de APIs
RESTful.
Nesse contexto, o Teste de Integração','{"A": "envolve testar a interação entre os microsserviços, verificando se as APIs entre eles estão funcionando corretamente e se os dados estão sendo trocados cor retamente entre os módulos.", "B": "concentra-se apenas em testar as funcionalidades in ternas de cada microsserviço de forma isolada, não avaliando a comunicação entre os módulos ou a troca de dados entre eles.", "C": "tem como objetivo verificar se os microsserviços estão funcionando corretamente em ambiente de produção, sem a necessidade de testes em ambientes de desen volvimento ou de testes intermediários.", "D": "serve para garantir que as interações entre os servi ços sejam verificadas no final do desenvolvimento do sistema e, por isso, só é realizado após a implementa ção de todos os testes de unidade.", "E": "verifica se os microsserviços estão trocando dados corretamente, não considerando as dependências externas do sistema, como banco de dados, filas de mensagens ou outros sistemas externos aos micros serviços."}'::jsonb,'A','A alternativa A é a correta: “envolve testar a interação entre os microsserviços, verificando se as APIs entre eles estão funcionando corretamente e se os dados estão sendo trocados cor retamente entre os módulos.”. Tema: Banco de dados (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Algoritmos e programação','As classes Java a seguir, que ocupam arquivos sepa
rados do pacote default, não produzem erro de compi
lação algum.
public class Tx {
protected int x;
protected int y;
public int metodoa(Integer p) {
int z;
x=2;
z=p*4;
return x+z;
}
}
public class Ty extends Tx {
protected int w;
public int metodoa(int p) {
y=2;
w=p*5;
return w*y;
}
}
Um estudante de programação resolveu testar o efeito do
uso do modificador final em diferentes partes do código
-fonte das classes acima.
Nesse contexto, qual uso do modificador final irá produzir
um erro de compilação?','{"A": "public final class Ty extends Tx", "B": "protected final int w", "C": "public final int metodoa(int p)", "D": "public final int metodoa(Integer p)", "E": "final int z"}'::jsonb,'B','A alternativa B é a correta: “protected final int w”. Tema: Algoritmos e programação (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Assistência social - SUAS','Uma empresa especializada no desenvolvimento de apli
cações empresariais escaláveis enfrenta dificuldades na
manutenção do seu código devido ao alto acoplamento
entre classes. Os desenvolvedores perceberam que mui
tas classes criam instâncias de seus próprios objetos de
pendentes, dificultando os testes unitários, a reutilização
de código e a troca de implementações sem afetar outras
partes do sistema. Para resolver esse problema, o arqui
teto de software sugere o uso do padrão Injeção de De
pendências (Dependency Injection – DI).
A sugestão do arquiteto sobre o uso de Injeção de Depen
dências (DI) considera que esse padrão','{"A": "cria manualmente todas as instâncias de objetos den tro das classes para garantir total controle sobre suas dependências.", "B": "elimina demandas por composição de objetos e por extensibilidade das aplicações, facilitando o gerencia mento do ciclo de vida.", "C": "injeta dependências estáveis, que ainda estão em de senvolvimento e que têm comportamento não deter minístico, no construtor das classes.", "D": "permite que dependências sejam passadas externa mente para um objeto, reduzindo o acoplamento e fa cilitando a testabilidade.", "E": "utiliza verificações de erro em tempo de execução para capturar falhas de comunicação entre objetos dependentes."}'::jsonb,'D','A alternativa D é a correta: “permite que dependências sejam passadas externa mente para um objeto, reduzindo o acoplamento e fa cilitando a testabilidade.”. Tema: Assistência social - SUAS (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Banco de dados','A arquitetura padrão ANSI para SGBDs é dividida nos três
seguintes níveis:
• Externo: visões específicas dos usuários do sistema
de banco de dados;
• Conceitual: modelo lógico do banco de dados;
• Interno: representação física para o armazenamento
dos dados.
Nesse contexto, quando se considera o princípio da inde
pendência de dados, verifica-se que','{"A": "alterações que se fizerem necessárias no nível interno podem ser efetuadas sem necessidade de modificar nem o nível conceitual nem as visões externas dos usuários, garantindo, assim, tanto a independência fí sica quanto a lógica dos dados.", "B": "alterações nas visões externas dos usuários podem ser feitas de forma isolada, mas qualquer modificação no nível interno exige, necessariamente, uma revisão completa no nível conceitual para manter a integrida de dos dados.", "C": "mudanças no nível conceitual podem ser realizadas sem afetar o nível interno, mas as visões externas de vem ser ajustadas sempre que houver alterações no modelo lógico.", "D": "qualquer modificação feita em um dos níveis é auto maticamente propagada para os demais, o que elimi na a necessidade de ajustes manuais entre eles.", "E": "essa independência se restringe à separação entre o nível conceitual e o interno, de forma que as visões dos usuários precisam ser constantemente adaptadas para refletir as mudanças internas."}'::jsonb,'A','A alternativa A é a correta: “alterações que se fizerem necessárias no nível interno podem ser efetuadas sem necessidade de modificar nem o nível conceitual nem as visões externas dos usuários, garantindo, assim, tanto a independência fí sica quanto ”. Tema: Banco de dados (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Informática básica','Os sistemas bancários adotam regras rigorosas de segu
rança da informação para proteger transações financeiras
e dados sensíveis dos clientes. Essas regras baseiam-se
nos pilares da segurança da informação.
Considerando-se esse contexto, utilizar algoritmos de
criptografia simétrica para cifrar mensagens garante','{"A": "confidencialidade", "B": "disponibilidade", "C": "integridade", "D": "autenticidade", "E": "irretratabilidade"}'::jsonb,'A','A alternativa A é a correta: “confidencialidade”. Tema: Informática básica (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Gestão de projetos','Em uma equipe de desenvolvimento que trabalha em um
sistema bancário, os desenvolvedores estão enfrentando
dificuldades em integrar o código que foi desenvolvido de
maneira isolada por vários desenvolvedores. O código
está sendo testado manualmente por cada desenvolve
dor, mas há um grande atraso na detecção de erros e
conflitos, resultando em muitos bugs, descobertos apenas
nas fases mais avançadas do projeto. Com o aumento do
número de desenvolvedores e a complexidade do siste
ma, a equipe decide adotar uma abordagem de Integra
ção Contínua.
Ao tomar essa decisão, a equipe levou em conta que essa
abordagem','{"A": "garante que o código sempre estará livre de erros, pois ele é verificado automaticamente a cada commit, sem a necessidade de testes adicionais.", "B": "garante que todas as partes do sistema funcionem corretamente, pois envolve a combinação manual de código das diferentes equipes de desenvolvimento a cada semana.", "C": "proporciona feedback rápido sobre a qualidade do có digo, pois os desenvolvedores enviam frequentemente pequenas mudanças de código para o repositório, e o sistema executa automaticamente testes e validações.", "D": "deve ser adotada apenas na etapa final do ciclo de desenvolvimento, quando o produto já está quase fi nalizado.", "E": "dispensa ferramentas de automação, já que os de senvolvedores realizam todos os testes e integrações manualmente."}'::jsonb,'C','A alternativa C é a correta: “proporciona feedback rápido sobre a qualidade do có digo, pois os desenvolvedores enviam frequentemente pequenas mudanças de código para o repositório, e o sistema executa automaticamente testes e validações.”. Tema: Gestão de projetos (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Informática básica','Um técnico bancário da área de desenvolvimento esta
va analisando um código desenvolvido em Javascript e
se deparou com algumas linhas que usavam a seguinte
estrutura:
<String>.prototype.isWellFormed()
Essa estrutura chama um método que verifica se uma de
terminada string','{"A": "contém somente caracteres no formato numérico.", "B": "tem um comprimento máximo definido pelo desenvol vedor.", "C": "está vazia ou contém espaços em branco.", "D": "está bem formada em termos de codificação UTF-16.", "E": "está em conformidade com um formato específico, como um endereço de e-mail ou URL."}'::jsonb,'D','A alternativa D é a correta: “está bem formada em termos de codificação UTF-16.”. Tema: Informática básica (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Informática básica','No modelo de dados relacional, as restrições de integri
dade semântica, ou regras de negócio (business rules),
expressam condições que refletem as políticas e os pro
cedimentos específicos de uma organização.
Para garantir que essas restrições sejam corretamente
aplicadas na criação de um banco de dados, é necessário
utilizar','{"A": "comandos UPDATE ou DELETE.", "B": "restrições do tipo CHECK complexas.", "C": "índices e visões materializadas.", "D": "triggers e procedimentos armazenados (store procedures).", "E": "as restrições de chave primária, chaves estrangeiras e controles de UNIQUE e CHECK."}'::jsonb,'D','A alternativa D é a correta: “triggers e procedimentos armazenados (store procedures).”. Tema: Informática básica (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Redes de computadores','O Hypertext Transfer Protocol (HTTP) é um protocolo,
sem estado, de nível de aplicação para sistemas de infor
mação de hipertexto distribuídos e colaborativos. O HTTP
permite que um emissor crie uma requisição condicional
com um ou mais campos de cabeçalho de requisição que
indicam uma pré-condição a ser testada antes de aplicar
o método de requisição ao recurso de destino. Se a pré
-condição especificada não for atendida, o servidor não
retorna o item requisitado. As requisições GET condicio
nais são o mecanismo mais eficiente para atualizações de
cache HTTP. Pode-se usar um campo de cabeçalho nes
sas requisições condicionais para solicitar a transferência
de um item sob a condição de ele ter sido atualizado des
de uma data especificada.
Um exemplo de uso desse campo de cabeçalho é o','{"A": "If-Modified-Since: Sat, 29 Oct 2024 19:43:31 GMT", "B": "If-Changed-Since: Sat, 29 Oct 2024 19:43:31 GMT", "C": "If-Altered-Since: Sat, 29 Oct 2024 19:43:31 GMT", "D": "If-Revised-After: Sat, 29 Oct 2024 19:43:31 GMT", "E": "If-Updated-Since: Sat, 29 Oct 2024 19:43:31 GMT"}'::jsonb,'A','A alternativa A é a correta: “If-Modified-Since: Sat, 29 Oct 2024 19:43:31 GMT”. Tema: Redes de computadores (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.'),
('Informática','Algoritmos e programação','Um dos conceitos da Programação Orientada a Objetos
(POO) é o de polimorfismo.
Uma importante vantagem do uso de polimorfismo segun
do o paradigma de POO é que ele','{"A": "cria classes que não podem ser instanciadas.", "B": "evita o uso de herança na estrutura do programa.", "C": "define como os objetos são armazenados na memória.", "D": "permite que uma variável de uma classe possa ser acessada sem precisar criar um objeto dessa classe.", "E": "permite que objetos de diferentes classes sejam trata dos de forma homogênea."}'::jsonb,'E','A alternativa E é a correta: “permite que objetos de diferentes classes sejam trata dos de forma homogênea.”. Tema: Algoritmos e programação (Informática); as demais opções contradizem o enunciado ou o conceito/norma cobrado.')
) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;
