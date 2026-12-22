insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Professor de Inclusão Digital (Dispositivos Móveis)','FURB','Prefeitura Municipal de Blumenau/SC',2026,enunciado,alternativas,gabarito,explicacao,'multipla','https://concursos.furb.br/concurso/554 | Prova objetiva com gabarito oficial (consulta pública): https://anexos-r2.selecao.net.br/uploads/342/concursos/554/anexos/e389c77f-041b-4336-9f1a-0a9ce5ef5d32.zip','superior','Educação','Sul' from (values ('Ética no Serviço Público','Ética e conduta do servidor','Associe a segunda coluna de acordo com a primeira,
relacionando conceitos da formação para a cultura digital
às suas respectivas características:
Primeira coluna: conceitos
1.Letramento digital
2.Fluência digital
3.Cidadania digital
Segunda coluna: características
(__)Compreensão e uso crítico de informações,
linguagens e práticas mediadas por tecnologias digitais.
(__)Participação ética, responsável e consciente em
ambientes digitais, com respeito a direitos e deveres.
(__)Capacidade de mobilizar conhecimentos e recursos
digitais para criar, resolver problemas e comunicar-se em
diferentes contextos.
Assinale a alternativa que apresenta a correta
associação entre as colunas:','{"A": "3 − 1 − 2.", "B": "2 − 1 − 3.", "C": "3 − 2 − 1.", "D": "1 − 3 − 2.", "E": "2 − 3 − 1."}'::jsonb,'D','A alternativa D está correta: “1 − 3 − 2.”. Tema: Ética e conduta do servidor (Ética no Serviço Público); as demais alternativas não correspondem ao comando do enunciado.'),('Educação','Tecnologias na educação','Ao utilizar uma ferramenta de inteligência artificial
generativa para preparar exemplos de mensagens
seguras em uma oficina, assinale a alternativa que
apresenta a orientação adequada que o(a) professor(a)
deve dar sobre os resultados produzidos pela
ferramenta:','{"A": "Sejam revisados criticamente, confrontados com fontes confiáveis e avaliados quanto a possíveis erros ou vieses, preservando a privacidade dos participantes e evitando a inserção de dados pessoais ou informações sensíveis desnecessárias durante a utilização da ferramenta.", "B": "Sejam contextualizados a partir de situações próximas à realidade dos participantes, utilizando exemplos e informações pessoais fornecidas voluntariamente pelo grupo, desde que os conteúdos produzidos sejam destinados exclusivamente às atividades educativas desenvolvidas na oficina.", "C": "Sejam examinados quanto à coerência e à organização das respostas, priorizando informações apresentadas com referências institucionais e linguagem técnica, considerando esses elementos suficientes para assegurar a confiabilidade dos conteúdos utilizados nas atividades pedagógicas. PROFESSOR DE INCLUSÃO DIGITAL (DISPOSITIVOS MÓVEIS) (PROGRAMA PRÓ-IDOSO) - 1 6", "D": "Sejam utilizados como referência para a elaboração das atividades, aproveitando os recursos de personalização e adaptação da linguagem, com intervenções docentes concentradas na organização das propostas e na verificação dos resultados apresentados automaticamente pela ferramenta.", "E": "Sejam analisados quanto à clareza e à pertinência das informações, priorizando a adequação da linguagem ao público e a identificação de possíveis erros, considerando a discussão sobre vieses e limitações uma etapa complementar à utilização pedagógica dos conteúdos."}'::jsonb,'A','A alternativa A está correta: “Sejam revisados criticamente, confrontados com fontes confiáveis e avaliados quanto a possíveis erros ou vieses, preservando a privacidade dos participantes e evitando a inserção d”. Tema: Tecnologias na educação (Educação); as demais alternativas não correspondem ao comando do enunciado.'),('Direitos Humanos','Estatuto da Pessoa Idosa','O Pró-Idoso organizará uma atividade de integração
entre gerações envolvendo oficinas culturais, corporais e
tecnológicas. Durante o planejamento, surge a proposta
de que as pessoas idosas participem principalmente
PROFESSOR DE INCLUSÃO DIGITAL (DISPOSITIVOS MÓVEIS) (PROGRAMA PRÓ-IDOSO) - 1 7
como público, enquanto os(as) participantes mais jovens
conduzem as apresentações, sob o argumento de que
essa organização simplificaria a atividade e evitaria
sobrecarga. Considerando o Estatuto da Pessoa Idosa,
assinale a organização compatível com os direitos
assegurados:','{"A": "Reservar às pessoas idosas a condição de público, utilizando seus relatos previamente coletados nas apresentações dos grupos mais jovens.", "B": "Favorecer a participação ativa das pessoas idosas e a transmissão de seus conhecimentos e vivências, adequando as atividades quando necessário.", "C": "Aplicar a mesma metodologia a todas as gerações, pois adaptações específicas caracterizariam tratamento desigual em razão da idade.", "D": "Destinar às pessoas com mais de 80 anos funções predominantemente passivas, em razão da prioridade especial assegurada pelo Estatuto.", "E": "Condicionar a participação ativa à autorização familiar, preservando a autonomia apenas nas atividades realizadas entre pessoas idosas."}'::jsonb,'B','A alternativa B está correta: “Favorecer a participação ativa das pessoas idosas e a transmissão de seus conhecimentos e vivências, adequando as atividades quando necessário.”. Tema: Estatuto da Pessoa Idosa (Direitos Humanos); as demais alternativas não correspondem ao comando do enunciado.')) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;