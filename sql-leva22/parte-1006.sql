insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Contador','FAU','Prefeitura Municipal de Salgado Filho/PR',2026,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial (cópia pública fiel no Qconcursos): https://arquivos.qconcursos.com/prova/arquivo_prova/155782/fau-2026-prefeitura-de-salgado-filho-pr-contador-prova.pdf | Gabarito oficial definitivo (cópia pública fiel no Qconcursos): https://arquivos.qconcursos.com/prova/arquivo_gabarito/155782/fau-2026-prefeitura-de-salgado-filho-pr-contador-gabarito.pdf','superior','Fiscal','Sul' from (values ('Contabilidade','Contabilidade pública e geral','A Lei Complementar Federal nº 101/2000 define regras que visam assegurar o controle
da execução orçamentária e o equilíbrio entre receitas e despesas para os Entes Públicos.
Considere as seguintes informações para um município e, com base nos dispositivos da
Lei Complementar Federal nº 101/2000, assinale o valor máximo que o município pode
destinar para despesa com pessoal:
- Receita tributária: R$ 5.000.000,00.
- Receita com transferências correntes: R$ 4.000.000,00.
- Receita com operação de crédito: R$ 3.000.000,00.
- Receita com alienação de bens: R$ 2.000.000,00.
- Receita extraorçamentária: R$ 1.000.000,00.','{"A": "R$ 9.000.000,00.", "B": "R$ 8.400.000,00.", "C": "R$ 7.200.000,00.", "D": "R$ 5.400.000,00.", "E": "R$ 4.500.000,00."}'::jsonb,'D','A alternativa D está correta: “R$ 5.400.000,00.”. Tema: Contabilidade pública e geral (Contabilidade); as demais alternativas não correspondem ao comando do enunciado.'),('Direito Tributário','Tributos e crédito tributário','As variações patrimoniais devem refletir o resultado das operações realizadas, bem
como a composição dos itens patrimoniais e de resultado de uma organização. Sobre o
tema, analise as seguintes informações para a resolução da questão:
- Apropriação (registro contábil) de nota fiscal de fornecedor (prestador de serviço), para
pagamento no mês seguinte: R$ 90.000,00.
- Apropriação (registro contábil) da folha de pagamento mensal, sendo que o valor da
remuneração bruta foi de R$ 1.400.000,00 para pagamento no primeiro dia útil do mês
seguinte e retenção dos valores descontados a título de previdência social foi de R$
200.000,00, a serem recolhidos dia 10 (dez) do mês seguinte.
- Recolhimento em atraso dos tributos retidos sobre folha de pagamento e serviços de
terceiros, sendo R$ 80.000,00 de valor original e R$ 20.000,00 de encargos de mora (juros e
multa). Deve-se considerar o registro dos encargos de mora no momento do recolhimento
(não foram lançados anteriormente).
- Apropriação (registro contábil) dos encargos do mês sobre a parcela da operação de
crédito realizada anteriormente. Valor mensal dos encargos R$ 70.000,00.
- Pagamento da parcela mensal de operação de crédito, sendo R$ 300.000,00 de valor
principal e R$ 30.000,00 de encargos financeiros (já apropriados/registrados) no mês
anterior.
Considerando as informações acima, é possível afirmar que:','{"A": "O Passivo teve um aumento de R$ 1.150.000,00.", "B": "O Passivo teve um aumento de R$ 1.100.000,00.", "C": "O Passivo teve um aumento de R$ 1.050.000,00.", "D": "O Passivo teve um aumento de R$ 1.000.000,00.", "E": "O Passivo teve um aumento de R$ 950.000,00."}'::jsonb,'A','A alternativa A está correta: “O Passivo teve um aumento de R$ 1.150.000,00.”. Tema: Tributos e crédito tributário (Direito Tributário); as demais alternativas não correspondem ao comando do enunciado.')) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;