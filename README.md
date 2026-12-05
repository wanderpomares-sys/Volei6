# Vôlei 6

App de scout de vôlei de quadra (6x6): scout de jogo, placar, placar na TV, torneios, eventos e caixa. Nasceu da base do Areia Scout.

- `index.html`: o app inteiro (arquivo único).
- `img/`: fotos (início, capa de torneio, rede) e o logo. Geradas no Meta AI e otimizadas.
- `manifest.webmanifest`, `sw.js`, `icon-*.png`: instalação como app e uso sem internet.
- `og.jpg`: imagem de prévia ao compartilhar o link.

## Etapas
1. Scout de jogo: elenco, escalação, rodízio, líbero, substituições e sets de 25.
2. Treino e parte técnica.
3. Avaliação física.
4. Agendamento de tratamento (dados de saúde com consentimento e acesso restrito).

## Cores (uma por área)
| Área | Cor | Por quê |
|---|---|---|
| Jogo e scout | azul-céu `#8FB3F0` | confiança e dados |
| Torneios | manteiga `#EDC97A` | conquista |
| Eventos | pêssego `#F2AE93` | convívio |
| Caixa | sálvia `#93CFA6` | dinheiro recebido |
| Mais e ajustes | azul-gelo `#B7C4DD` | neutro |
| Treino (etapa 2) | água `#9ED9D1` | evolução |
| Avaliação física (etapa 3) | lavanda `#C5B8EC` | medida e foco |
| Saúde (etapa 4) | rosa-chá `#E8B9C6` | cuidado |

Ação principal: azul `#3553B8` com texto branco. Destaque: dourado `#F2C14E` com texto escuro.

## Nuvem
Login e sincronização com o Supabase estão desligados (`NUVEM=false` no `index.html`) até o Vôlei 6 ter tabelas próprias. Por enquanto os dados ficam só no aparelho.

## Publicar
Settings > Pages > Deploy from a branch > `main` / `(root)`. Endereço: `https://wanderpomares-sys.github.io/Volei6/`.
