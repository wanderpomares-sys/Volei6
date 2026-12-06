# Volei6 Scout

App de vôlei de quadra (6x6), feito do zero: scout ao vivo com rodízio e líbero, estatísticas (side-out, break-point, eficiência, pontos por rodízio), agendas médica, de fisioterapia, de treino e de jogos, cadastro da comissão técnica e perfis de comissão, jogador, torcedor, boleiro e clube. Também: time com código de convite, torneios, palpites com fichas, caixa e mensalidades, autorização do atleta para saúde e números, avaliação física com gráfico, eventos com custo por pessoa, mural e peneiras, mapa da quadra, lances ligados ao vídeo, relatório em PDF, planilhas CSV e mensagens para o WhatsApp.

- `index.html`: o app inteiro (arquivo único). Sem conta, os dados ficam no aparelho; com conta, o time fica no Supabase (tabelas `v6_`).
- `img/`: logo, ícones e fotos dos banners.
- `manifest.webmanifest`: instalação no celular.

## Publicar
Settings > Pages > Deploy from a branch > `main` / `(root)`.
