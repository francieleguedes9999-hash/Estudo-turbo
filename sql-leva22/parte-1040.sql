insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Auxiliar Operacional I 0Ec5164D 2382 4559 81Aa F8D7285E47Bc/6686 Auxiliar Operacional I','FURB','Fundação Municipal de Esportes de Timbó/SC',2026,enunciado,alternativas,gabarito,explicacao,'multipla','https://concursos.furb.br/concurso/540 | Prova objetiva com gabarito oficial (consulta pública): https://anexos-r2.selecao.net.br/uploads/342/concursos/540/anexos/137adecf-dbd8-4237-a906-c940954bdb53.zip','medio','Administrativa','Sul' from (values ('Português','Interpretação de texto','Leia o texto a seguir:
Como planejar as refeições da semana e a lista de
compras do mercado:
1.Faça um levantamento da dispensa e anote tudo o que
falta.
2.Anote o que planeja cozinhar durante a semana.
3.Cozinhe arroz, feijão e grão-de-bico e congele porções
de arroz para a semana toda.
4.Guarde verduras já lavadas.
5.Escolha ingredientes frescos e da estação, pois são
mais baratos e têm mais sabor.
O objetivo do texto é:','{"A": "Ensinar o modo de preparo de receitas culinárias.", "B": "Contar a história de como fazer as compras de mercado.", "C": "Orientar sobre como organizar as refeições da semana.", "D": "Informar que os alimentos feitos em casa são mais nutritivos.", "E": "Defender que toda refeição deve ser feita em casa."}'::jsonb,'C','A alternativa C está correta: “Orientar sobre como organizar as refeições da semana.”. Tema: Interpretação de texto (Português); as demais alternativas não correspondem ao comando do enunciado.')) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;