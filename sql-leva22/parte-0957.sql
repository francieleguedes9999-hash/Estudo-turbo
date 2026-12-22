insert into public.questoes_banco (materia,assunto,cargo,banca,orgao,ano,enunciado,alternativas,gabarito,explicacao,tipo,fonte,nivel,area,regiao) select materia,assunto,'Técnico Fiscal — Técnico em Telecomunicações','Fundatec','Conselho Regional dos Técnicos Industriais do Rio Grande do Sul (CRT/RS)',2026,enunciado,alternativas,gabarito,explicacao,'multipla','Prova oficial (cópia pública fiel no Qconcursos): https://arquivos.qconcursos.com/prova/arquivo_prova/150408/fundatec-2026-crt-rs-tecnico-fiscal-tecnico-em-telecomunicacoes-prova.pdf | Gabarito oficial definitivo (cópia pública fiel no Qconcursos): https://arquivos.qconcursos.com/prova/arquivo_gabarito/150408/fundatec-2026-crt-rs-tecnico-fiscal-tecnico-em-telecomunicacoes-gabarito.pdf','medio','Fiscal','Sul' from (values ('Informática','Sistemas e tecnologia da informação','A eletricidade é o fundamento das telecomunicações, pois permite a conversão de
informações em sinais eletromagnéticos que podem ser transmitidos e processados em alta
velocidade. Sem o controle preciso de tensões e correntes, o funcionamento de semicondutores e a
amplificação de sinais em longas distâncias seriam impossíveis. A respeito da eletricidade básica
aplicada a telecomunicações, analise as assertivas a seguir:
I. A unidade de medida da intensidade de corrente elétrica no Sistema Internacional é o Ampère (A),
que representa o fluxo de carga elétrica por unidade de tempo em um condutor.
II. Em sistemas de transmissão, a utilização de números complexos (forma polar ou retangular) é
dispensável para o cálculo de impedância em circuitos de Corrente Alternada (CA).
III. A Lei de Ohm estabelece que a diferença de potencial (V) em um resistor é inversamente
proporcional à corrente (I) que o atravessa, mantendo-se a resistência constante.
IV. O decibel (dB) é uma unidade logarítmica frequentemente utilizada em telecomunicações para
expressar relações de potência ou ganho/perda de sinal.
Quais estão corretas?','{"A": "Apenas I e III.", "B": "Apenas I e IV.", "C": "Apenas II e III.", "D": "Apenas I, II e IV.", "E": "I, II, III e IV."}'::jsonb,'B','A alternativa B está correta: “Apenas I e IV.”. Tema: Sistemas e tecnologia da informação (Informática); as demais alternativas não correspondem ao comando do enunciado.'),('Informática','Sistemas e tecnologia da informação','Nos sistemas de telecomunicações contemporâneos, a eficiência na transmissão de
dados depende fundamentalmente da compreensão das grandezas elétricas em regime de corrente
alternada. Sobre a aplicabilidade das grandezas elétricas e corrente alternada utilizada em sistemas
de telecomunicações, analise as assertivas a seguir:
I. A reatância capacitiva (XC) diminui à medida que a frequência do sinal de corrente alternada
aumenta, facilitando a passagem de sinais de alta frequência.
II. O valor de pico a pico (Vpp) de uma forma de onda senoidal pura é equivalente ao dobro do valor
eficaz (RMS), independentemente da frequência.
III. Em circuitos de CA, o fator de potência é a razão entre a potência ativa (W) e a potência
aparente (VA), indicando a eficiência do uso da energia.
Quais estão corretas?','{"A": "Apenas I.", "B": "Apenas II.", "C": "Apenas III.", "D": "Apenas I e III.", "E": "I, II e III."}'::jsonb,'D','A alternativa D está correta: “Apenas I e III.”. Tema: Sistemas e tecnologia da informação (Informática); as demais alternativas não correspondem ao comando do enunciado.'),('Informática','Sistemas e tecnologia da informação','A topologia de rede de computadores é o mapa ou a estrutura de como os dispositivos
(computadores, servidores, roteadores) estão conectados entre si e como as informações trafegam
por eles. Sobre conceitos básicos e topologias de redes de computadores, analise as assertivas a
seguir:
I. Na topologia em estrela, todos os nós são conectados a um dispositivo central (como um switch
ou hub), o que facilita a localização de falhas, pois o isolamento de um cabo afeta apenas uma
estação.
II. A topologia em barramento utiliza um único meio de transmissão compartilhado (cabo coaxial),
pacote.
em que as informações são enviadas para todos os nós, mas apenas o destinatário processa o
III. Na topologia em anel, os dados circulam em um único sentido, passando por cada estação até
atingir o destino; uma falha em qualquer dispositivo pode interromper a comunicação de toda a
rede.
IV. O modelo OSI é composto por cinco camadas, sendo a camada física responsável pelo
endereçamento IP, e a camada de aplicação, pelo controle de fluxo de dados.
Quais estão corretas?','{"A": "Apenas I e II.", "B": "Apenas I e III.", "C": "Apenas I, II e III.", "D": "Apenas II, III e IV.", "E": "I, II, III e IV."}'::jsonb,'C','A alternativa C está correta: “Apenas I, II e III.”. Tema: Sistemas e tecnologia da informação (Informática); as demais alternativas não correspondem ao comando do enunciado.'),('Informática','Sistemas e tecnologia da informação','A eficiência de qualquer sistema de telecomunicações depende da integridade de sua
infraestrutura física e da correta implementação de seus elementos de suporte. Mais do que simples
componentes isolados, esses recursos formam a espinha dorsal que garante a continuidade, a
segurança e a escalabilidade do tráfego de dados. Sobre equipamentos e infraestrutura básicos de
redes de telecomunicações, assinale a alternativa INCORRETA.','{"A": "O OTDR (Refletômetro Óptico no Domínio do Tempo) é um instrumento utilizado exclusivamente para medir a continuidade elétrica em cabos de par trançado blindados (STP).", "B": "O Patch Panel é um equipamento passivo utilizado na organização e na manobra de cabos de rede dentro de um rack, facilitando a conexão entre os cabos vindos das áreas de trabalho e os equipamentos ativos.", "C": "A Unidade de Distribuição de Energia (PDU) é essencial na infraestrutura de um data center para distribuir eletricidade aos servidores e equipamentos de rede montados em racks.", "D": "O Distribuidor Interno Óptico (DIO) tem a função de acomodar as emendas, as reservas técnicas e a terminação de cabos de fibra óptica, protegendo a integridade mecânica das fibras.", "E": "Os transceivers SFP (Small Form-factor Pluggable) são módulos de interface de rede compactos e “hot-pluggable”, utilizados para converter sinais elétricos em ópticos em switches e roteadores. 06 – TÉCNICO FISCAL – TÉCNICO EM TELECOMUNICAÇÕES"}'::jsonb,'A','A alternativa A está correta: “O OTDR (Refletômetro Óptico no Domínio do Tempo) é um instrumento utilizado exclusivamente para medir a continuidade elétrica em cabos de par trançado blindados (STP).”. Tema: Sistemas e tecnologia da informação (Informática); as demais alternativas não correspondem ao comando do enunciado.')) v(materia,assunto,enunciado,alternativas,gabarito,explicacao) on conflict (enunciado) do nothing;