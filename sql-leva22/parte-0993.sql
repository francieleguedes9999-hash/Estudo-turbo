insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Odontólogo','FAU','Prefeitura Municipal de Salgado Filho/PR',2026,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial (cópia pública fiel no Qconcursos): https://arquivos.qconcursos.com/prova/arquivo_prova/155787/fau-2026-prefeitura-de-salgado-filho-pr-odontologo-prova.pdf | Gabarito oficial definitivo (cópia pública fiel no Qconcursos): https://arquivos.qconcursos.com/prova/arquivo_gabarito/155787/fau-2026-prefeitura-de-salgado-filho-pr-odontologo-gabarito.pdf','superior','Saúde','Sul' from (values ('Português','Interpretação de texto','Leia o texto a seguir:
"Embora a tecnologia tenha ampliado o acesso à informação, muitos indivíduos ainda
enfrentam dificuldades para selecionar conteúdos confiáveis. Por isso, a formação de
leitores críticos torna-se cada vez mais necessária."
Com base nas classes de palavras e seus empregos no texto, analise as afirmativas abaixo:
I - A palavra embora exerce a função de conjunção e introduz uma ideia de concessão.
II - A palavra muitos é um pronome indefinido que acompanha o substantivo "indivíduos".
III - A palavra ainda é um advérbio que expressa circunstância de tempo.
IV - A expressão por isso atua como uma preposição responsável por indicar finalidade.
É CORRETO o que se afirma em:','{"A": "Apenas I e II.", "B": "Apenas I, II e III.", "C": "Apenas I, III e IV.", "D": "Apenas II e IV.", "E": "Apenas III e IV."}'::jsonb,'B','A alternativa B está correta: “Apenas I, II e III.”. Tema: Interpretação de texto (Português); as demais alternativas não correspondem ao comando do enunciado.'),('Português','Interpretação de texto','Leia o texto a seguir:
"Em tempos de intensa circulação de informações, é comum que notícias falsas encontrem
terreno fértil para se espalhar. Nas redes sociais, uma mentira bem construída pode ganhar
asas e percorrer grandes distâncias em poucos minutos, influenciando opiniões e
comportamentos."
Considerando os sentidos produzidos pela linguagem no texto, analise as afirmativas
abaixo:
I - A expressão "terreno fértil" foi empregada em sentido conotativo, sugerindo condições
favoráveis para a disseminação de notícias falsas.
II - A expressão "ganhar asas" foi utilizada em sentido denotativo, indicando que a mentira
adquiriu a capacidade física de voar.
III - Se a expressão "percorrer grandes distâncias" fosse interpretada literalmente, haveria
alteração do sentido pretendido pelo autor no contexto do texto.
IV - O emprego de expressões conotativas contribui para tornar a mensagem mais
expressiva e ampliar as possibilidades de interpretação.
É CORRETO o que se afirma em:','{"A": "Apenas I e II.", "B": "Apenas I e III.", "C": "Apenas I, III e IV.", "D": "Apenas II, III e IV.", "E": "I, II, III e IV."}'::jsonb,'C','A alternativa C está correta: “Apenas I, III e IV.”. Tema: Interpretação de texto (Português); as demais alternativas não correspondem ao comando do enunciado.'),('Matemática','Aritmética e problemas','A tabela seguinte descreve a temperatura de cinco dias consecutivos durante o inverno
em um município do centro-oeste do Paraná:
DIA DA SEMANA TEMPERATURA
Segunda-feira 14°C
Terça-feira 18°C
Quarta-feira 15°C
Quinta-feira 10°C
Sexta-feira 16°C
Com base nos dados da tabela, o valor médio da temperatura neste período é igual a:','{"A": "13,8°C.", "B": "14,2°C.", "C": "14,4°C.", "D": "14,6°C.", "E": "15,2°C."}'::jsonb,'D','A alternativa D está correta: “14,6°C.”. Tema: Aritmética e problemas (Matemática); as demais alternativas não correspondem ao comando do enunciado.')) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;