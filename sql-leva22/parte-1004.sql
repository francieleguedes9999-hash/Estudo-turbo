insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Professor de Arte','FAU','Prefeitura Municipal de Paula Freitas/PR',2026,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial (cópia pública fiel no Qconcursos): https://arquivos.qconcursos.com/prova/arquivo_prova/153917/fau-2026-prefeitura-de-paula-freitas-pr-professor-de-arte-prova.pdf | Gabarito oficial definitivo (cópia pública fiel no Qconcursos): https://arquivos.qconcursos.com/prova/arquivo_gabarito/153917/fau-2026-prefeitura-de-paula-freitas-pr-professor-de-arte-gabarito.pdf','superior','Educação','Sul' from (values ('Artes','Ensino de Artes','A dança é formada por três elementos principais que compõem sua estrutura:
movimento corporal, espaço e tempo. Cada um desses componentes desempenha um
papel fundamental na criação e execução de uma coreografia. Sobre o tema, analise as
afirmativas e assinale a alternativa CORRETA:
I - Sobre o elemento ESPAÇO, o texto esclarece: "O espaço na dança refere-se ao trajeto
percorrido pelo corpo durante a dança. Esse elemento abrange a cinesfera, que é o espaço
individual ao redor do corpo, determinado pela extensão dos membros superiores e
inferiores. O uso do espaço pode ser descrito por meio de direções (cima, baixo, frente,
traz, diagonais), dimensões (pequeno, médio, grande), níveis (baixo, médio, alto) e
extensões (perto, médio, longe do corpo)."
II - Sobre o elemento TEMPO: "O tempo na dança está diretamente relacionado à
sincronização dos movimentos com a música. O tempo determina a velocidade e o ritmo da
dança, essencial para a harmonia entre os dançarinos e a música. O compasso musical
(lento, moderado ou rápido) define o ritmo da dança."
III - O movimento corporal refere-se à ação do corpo em si, envolvendo as partes do corpo
que se movem (braços, pernas, tronco, cabeça), os tipos de movimento (flexão, extensão,
rotação, torção, balanço, oscilação, impulso, suspensão, deslize, giro, salto, queda,
recuperação) e as qualidades do movimento (pesado/leve, rápido/lento,
contínuo/interrompido, direto/indireto, forte/suave, tenso/relaxado).
IV - A composição corporal também envolve as formas que o corpo pode assumir no
espaço: formas abertas (membros afastados do tronco, expandindo o corpo), formas
fechadas (membros próximos ao tronco, contraindo o corpo), formas simétricas (o lado
direito e esquerdo do corpo executa movimentos espelhados) e formas assimétricas (cada
lado do corpo executa movimentos diferentes).
V - Na dança escolar, o trabalho com a composição corporal deve partir da exploração livre
do movimento pelo aluno, para depois introduzir princípios de organização e estruturação
coreográfica. O objetivo não é formar bailarinos técnicos, mas desenvolver a consciência
corporal, a expressividade e a criatividade por meio do movimento.','{"A": "Apenas as afirmativas I, II e V estão corretas.", "B": "Apenas as afirmativas I, II e III estão corretas.", "C": "Apenas as afirmativas I, III e IV estão corretas.", "D": "Apenas as afirmativas I, II, III e V estão corretas.", "E": "Todas as afirmativas estão corretas."}'::jsonb,'E','A alternativa E está correta: “Todas as afirmativas estão corretas.”. Tema: Ensino de Artes (Artes); as demais alternativas não correspondem ao comando do enunciado.')) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;