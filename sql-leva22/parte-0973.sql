insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Professor Educação Especial','FAU','Prefeitura Municipal de Terra Roxa/PR',2026,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial (cópia pública fiel no Qconcursos): https://arquivos.qconcursos.com/prova/arquivo_prova/149678/fau-2026-prefeitura-de-terra-roxa-pr-professor-educacao-especial-prova.pdf | Gabarito oficial definitivo (cópia pública fiel no Qconcursos): https://arquivos.qconcursos.com/prova/arquivo_gabarito/149678/fau-2026-prefeitura-de-terra-roxa-pr-professor-educacao-especial-gabarito.pdf','superior','Educação','Sul' from (values ('Matemática','Geometria','Preencha as lacunas com a alternativa CORRETA.
Em 2026, um agricultor encontrou indícios de petróleo ao perfurar um poço artesiano em
busca de água em Tabuleiro do Norte, no estado do ___________. O episódio, ocorrido em
um estado famoso por suas dunas de areia e pela forte geração de energia eólica, ilustra
um viés do paradoxo energético que o Brasil enfrenta no cenário global: como financiar a
sua agenda de transição energética aumentando sua produção de petróleo. Isso porque
áreas maduras do Pré-Sal, como o campo de Tupi localizado no litoral do estado do
_______________, começam a atingir o pico de produção, exigindo a busca por novas
fronteiras. Entre elas, está o bloco FZA-M-059, que gerou intenso debate por se localizar
entre o Oiapoque e a foz do Amazonas, no estado do _________________.','{"A": "Maranhão/Rio Grande do Norte/Pará.", "B": "Ceará/Rio de Janeiro/Amapá.", "C": "Ceará/Espírito Santo/Maranhão.", "D": "Maranhão/Rio Grande do Sul/Ceará.", "E": "Piauí/Paraná/Amazonas."}'::jsonb,'B','A alternativa B está correta: “Ceará/Rio de Janeiro/Amapá.”. Tema: Geometria (Matemática); as demais alternativas não correspondem ao comando do enunciado.'),('Matemática','Geometria','Preencha as lacunas com a alternativa CORRETA:
A região de Terra Roxa e Guaíra, no Oeste do Paraná, foi palco de intensos conflitos
fundiários envolvendo o povo indígena Avá-Guarani. A raiz histórica dessa disputa remete
a 1973, durante o governo de ______________, quando foi assinado o Tratado que
viabilizou diplomaticamente a construção da Usina Hidrelétrica de Itaipu. Entre o início
efetivo das obras físicas e o auge da construção, ocorridos sob a gestão de
_______________, não se chegou a um consenso sobre indenizações para áreas atingidas
pela obra. Em 1982, com o fechamento das comportas e a formação do lago-reservatório,
no governo de _______________, diversas comunidades deixaram suas terras conforme as
águas submergiram seus territórios tradicionais.','{"A": "Humberto Castelo Branco/Arthur da Costa e Silva/Emílio Médici.", "B": "Emílio Médici/Ernesto Geisel/João Figueiredo.", "C": "José Sarney/Fernando Collor/Itamar Franco.", "D": "Afonso Pena/Rodrigues Alves/Venceslau Brás.", "E": "Juscelino Kubitschek/Jânio Quadros/João Goulart."}'::jsonb,'B','A alternativa B está correta: “Emílio Médici/Ernesto Geisel/João Figueiredo.”. Tema: Geometria (Matemática); as demais alternativas não correspondem ao comando do enunciado.'),('Matemática','Estatística','A desigualdade de gênero no Brasil é um fenômeno estrutural e multifacetado, com
reflexos diretos na segurança, no mercado de trabalho e na saúde pública. Sobre o
assunto, analise as afirmativas abaixo sobre a situação das mulheres brasileiras com V
para VERDADEIRO ou F para FALSO e assinale a alternativa CORRETA:
( ) O Anuário Brasileiro de Segurança Pública de 2024 registrou crescimento nos registros
de feminicídio no país, apontando que a maioria das ocorrências se dá no interior da
residência da vítima e é perpetrada por parceiros ou ex-parceiros íntimos.
( ) A implementação da Lei de Igualdade Salarial (Lei nº 14.611/2023) eliminou
estatisticamente a disparidade de rendimentos no mercado formal já no seu primeiro ano,
equiparando, em 2024, a renda média nacional de homens e mulheres em cargos de
liderança, segundo o Ministério do Trabalho e Emprego.
( ) No âmbito da saúde pública (SUS), os indicadores de 2024 revelam que a taxa de
mortalidade por câncer de mama no Brasil atingiu o patamar próximo de zero nas capitais
das regiões Sul e Sudeste, devido à universalização do acesso a exames de mamografia e
ao início imediato do tratamento em até 24 horas após o diagnóstico.
( ) Na esfera do trabalho não remunerado, dados da Pesquisa Nacional por Amostra de
Domicílios (PNAD) contínua do IBGE comprovam que as mulheres dedicam, em média,
quase o dobro de horas semanais aos afazeres domésticos e cuidados com pessoas em
comparação aos homens, limitando sua inserção no mercado formal.','{"A": "V–V–F–F.", "B": "F–F–V–V.", "C": "F–V–V–F.", "D": "V–F–V–F.", "E": "V–F–F–V."}'::jsonb,'E','A alternativa E está correta: “V–F–F–V.”. Tema: Estatística (Matemática); as demais alternativas não correspondem ao comando do enunciado.')) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;