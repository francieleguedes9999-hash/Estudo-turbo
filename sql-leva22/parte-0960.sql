insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Especialista em Previdência — Análise de Sistemas','Fundatec','Instituto de Previdência do Estado do Rio Grande do Sul (IPE Prev)',2026,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial (cópia pública fiel no Qconcursos): https://arquivos.qconcursos.com/prova/arquivo_prova/155959/fundatec-2026-ipe-prev-especialista-em-previdencia-analise-de-sistemas-prova.pdf | Gabarito oficial definitivo (cópia pública fiel no Qconcursos): https://arquivos.qconcursos.com/prova/arquivo_gabarito/155959/fundatec-2026-ipe-prev-especialista-em-previdencia-analise-de-sistemas-gabarito.pdf','superior','Informática','Sul' from (values ('Informática','Sistemas operacionais','Um especialista em previdência está utilizando o Windows 11 e deseja visualizar, em
tempo real, o uso de CPU, memória, disco e rede. Para isso, qual guia do Gerenciador de Tarefas deve
ser consultada?','{"A": "Desempenho.", "B": "Histórico de aplicativos.", "C": "Inicializar.", "D": "Detalhes.", "E": "Serviços."}'::jsonb,'A','A alternativa A está correta: “Desempenho.”. Tema: Sistemas operacionais (Informática); as demais alternativas não correspondem ao comando do enunciado.'),('Informática','Sistemas operacionais','Considerando a organização de documentos sigilosos em um sistema de
arquivos NTFS no Windows 10 ou 11, analise as assertivas a seguir:
I. A guia Segurança, nas propriedades de uma pasta, permite definir permissões específicas para
usuários e grupos.
II. O atributo Somente leitura, por si só, substitui as permissões NTFS e impede a exclusão do arquivo
por qualquer usuário.
III. A permissão de Gravação permite criar arquivos em uma pasta, mas não concede, isoladamente,
o direito de excluir a própria pasta.
Quais estão corretas?','{"A": "Apenas I.", "B": "Apenas II.", "C": "Apenas I e III.", "D": "Apenas II e III.", "E": "I, II e III."}'::jsonb,'C','A alternativa C está correta: “Apenas I e III.”. Tema: Sistemas operacionais (Informática); as demais alternativas não correspondem ao comando do enunciado.'),('Informática','Internet e redes','Sobre práticas de segurança e privacidade no Google Chrome, analise as assertivas
a seguir:
I. O cadeado exibido na barra de endereços indica que a conexão entre navegador e servidor utiliza
TLS, com proteção do tráfego em trânsito.
II. A navegação anônima impede que o navegador registre histórico local e cookies da sessão, mas
não garante anonimato total nem oculta necessariamente o IP do usuário.
III. O recurso Safe Browsing compara URLs acessadas com listas conhecidas de phishing e malware,
podendo bloquear o acesso a páginas suspeitas.
Quais estão corretas?','{"A": "Apenas I.", "B": "Apenas II.", "C": "Apenas I e III.", "D": "Apenas II e III.", "E": "I, II e III."}'::jsonb,'E','A alternativa E está correta: “I, II e III.”. Tema: Internet e redes (Informática); as demais alternativas não correspondem ao comando do enunciado.'),('Informática','Segurança da informação','Uma autarquia previdenciária pretende usar IA generativa integrada ao ambiente de
escritório para resumir processos, sugerir minutas e apoiar a triagem inicial de demandas.
Considerando os fundamentos de IA, os riscos de automação, a Lei Geral de Proteção de Dados
Pessoais (LGPD) e a segurança da informação, analise as assertivas abaixo:
I. Como a triagem inicial não produz decisão final, é dispensável o controle em relação ao viés, o
registro de revisão humana e o tratamento de dados pessoais nos prompts.
II. A utilização de IA generativa em apoio à análise pode ser admitida se houver minimização de
dados, controles de acesso, validação humana efetiva, rastreabilidade das intervenções e vedação
ao uso de conteúdo sigiloso em ferramenta externa sem salvaguardas contratuais e técnicas.
III. Modelos supervisionados eliminam riscos de viés discriminatório quando treinados com grande
volume de dados históricos, razão pela qual a supervisão humana se torna facultativa.
Quais estão corretas?','{"A": "Apenas I.", "B": "Apenas II.", "C": "Apenas I e II.", "D": "Apenas II e III.", "E": "I, II e III. 01 – ESPECIALISTA EM PREVIDÊNCIA – ANÁLISE DE SISTEMAS"}'::jsonb,'B','A alternativa B está correta: “Apenas II.”. Tema: Segurança da informação (Informática); as demais alternativas não correspondem ao comando do enunciado.')) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;