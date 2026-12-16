# Button

Botões de ação da Faísca: principal (brasa), papel, contorno, fantasma, pequeno e redondo de ícone.

- **Principal** (`fa-btn fa-btn-primary`): no máximo um por tela, para o que a tela existe ("Começar agora").
- **Papel** (`fa-btn-papel`): só para "Continuar com Google" (no código final, siga as regras de marca do Google para o logo G).
- **Contorno** (`fa-btn-outline`): alternativa ao principal ("Receber link por e-mail").
- **Fantasma** (`fa-btn-ghost`): ações de saída ("Pular", "Agora não").
- **Pequeno** (`fa-btn-sm`): dentro de cards.
- **Ícone** (`fa-btn-icon`, `is-brasa` para o ativo): curtir, compartilhar, ouvir. Sempre com `aria-label`.
- Altura 54px (pequeno 40px, ícone 52px). Rótulo começa por verbo, sem ponto final.
- Use `<button>` ou `<a>` reais; nunca `div` clicável.
