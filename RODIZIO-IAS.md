# Rodízio inteligente de IAs — Estudo Turbo (2026-12-27)

Provedores no rodízio de todas as funções de IA de texto
(`ia-gerar-questoes`, `ia-corrigir-redacao`, `ia-avaliar-caso`,
`ia-pesquisar-conteudo`): **Gemini, Gemini 2, Groq, Groq 2,
Cloudflare Workers AI, NVIDIA e OpenRouter**.

## Como ele decide
- Começo ponderado para não queimar sempre a mesma cota:
  Gemini 30%, Gemini 2 25%, Groq 20%, Groq 2 15%, Cloudflare 12%,
  NVIDIA 10%, OpenRouter 5% (pesos relativos; OpenRouter é último recurso).
- Se o primeiro falhar, limitar (429/402) ou responder curto, cai para
  os demais em ordem de peso, na mesma chamada.
- Provedor que limita descansa 10 min nesta instância; chave recusada
  (401/403) 60 min; erro 5xx/timeout 1 min.
- Foto de redação continua só no Gemini (visão), tentando a chave 1 e
  depois a chave 2.

## Segredos que precisam existir no Supabase
Edge Functions > Secrets (projeto `lhndwituyzxuvubsxhck`):

| Segredo | O que é |
|---|---|
| `GEMINI_API_KEY` | já existia |
| `GEMINI2_API_KEY` | segunda chave Gemini |
| `GROQ_API_KEY` | já existia |
| `GROQ2_API_KEY` | segunda chave Groq |
| `CLOUDFLARE_API_TOKEN` | token Workers AI da Cloudflare |
| `CLOUDFLARE_ACCOUNT_ID` | ID da conta Cloudflare (aparece no painel/URL) |
| `NVIDIA_API_KEY` | chave NVIDIA |
| `OPENROUTER_API_KEY` | já existia |

Modelos opcionais: `GEMINI_MODEL`, `GEMINI2_MODEL`, `GROQ_MODEL`,
`GROQ2_MODEL`, `CLOUDFLARE_MODEL` (padrão
`@cf/meta/llama-3.3-70b-instruct-fp8-fast`), `NVIDIA_MODEL` (padrão
`meta/llama-3.3-70b-instruct`), `OPENROUTER_MODEL`.

> As chaves novas foram conectadas no cofre do Muse, mas o cofre não
> entrega o valor para colar em outro lugar. Para o Supabase usar, as
> mesmas chaves precisam ser coladas nos Secrets do Supabase pela
> Franciele (ela tem as chaves) — nunca no chat.

## Publicar
Colar cada `supabase-edge-ia-*.ts` na função correspondente
(Edge Functions > função > Edit/Code > Deploy, manter Verify JWT).
O núcleo comum está em `supabase-edge-rodizio-ias.ts` (referência;
cada função já leva o núcleo embutido, pois o deploy é arquivo único).

## Velocidade do gerador (2026-12-27)
Reclamação: questões de IA demorando muito. `ia-gerar-questoes` agora:
lotes de 5 em paralelo (10=2, 15=3, 20=4 ao mesmo tempo, espalhados
entre as chaves rápidas), só Gemini Flash-Lite/Groq no lote
(Cloudflare/NVIDIA/OpenRouter = reserva), corrida escalonada de 6s com
cancelamento do perdedor, timeout 20s/tentativa e teto 40s no servidor,
prompt curto, explicação de 1 frase, JSON mode, Gemini sem thinking,
maxTokens proporcional ao lote. No app: banco IA com teto de 2,5s e no
máximo 2 tentativas (antes 4, com esperas). Publicar a função de novo
no Supabase para valer; o app v210 só reduz as repetições.
