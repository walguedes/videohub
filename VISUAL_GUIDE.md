# 🎨 Guia Visual - Componentes VideoHub

## 📺 Como Visualizar

Acesse **`http://localhost:5173/showcase`** quando o servidor estiver rodando!

```bash
npm run dev
# ou
yarn dev
# ou
pnpm dev
# ou
bun dev
```

---

## 🎬 Demonstração Visual dos Componentes

### 1️⃣ **EmptyState** - Quando não há dados

```
┌─────────────────────────────────────────┐
│                                         │
│         📂 (com animação scale)         │
│                                         │
│   Nenhum resultado encontrado          │
│                                         │
│   Não encontramos projetos para         │
│   "production". Tente outro termo.     │
│                                         │
│         [Limpar Busca] ⚡               │
│                                         │
└─────────────────────────────────────────┘
```

**Características visuais:**
- ✨ Ícone com gradiente
- 🎭 Animação fade-in ao carregar
- 🖱️ Hover effect no botão com icon animado
- 🎨 Gradiente de fundo suave

---

### 2️⃣ **LoadingState** - Carregando dados

#### Card Style
```
┌─────────────────────────────────────────┐
│ ▓▓▓▓▓▓▓▓▓▓▓ ⬜ ▓▓▓▓▓▓▓▓▓▓▓             │
│                                         │
│ ▒▒▒▒▒▒▒▒▒▒ (animate-pulse)            │
│ ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒                  │
│                                         │
│ ▓▓▓▓▓▓▓▓▓▓▓ ⬜ ▓▓▓▓▓▓▓▓▓▓▓             │
└─────────────────────────────────────────┘
```

#### List Style
```
┌─────────────────────────────────────────┐
│ ⬜ ▒▒▒▒▒▒▒▒ ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒       │
│ ⬜ ▒▒▒▒▒▒▒▒ ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒       │
│ ⬜ ▒▒▒▒▒▒▒▒ ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒       │
└─────────────────────────────────────────┘
```

#### Grid Style
```
┌─────────────┬─────────────┬─────────────┐
│ ▓▓▓▓▓▓▓▓▓▓  │ ▓▓▓▓▓▓▓▓▓▓  │ ▓▓▓▓▓▓▓▓▓▓  │
│             │             │             │
│ ▒▒▒▒▒▒▒▒▒   │ ▒▒▒▒▒▒▒▒▒   │ ▒▒▒▒▒▒▒▒▒   │
│ ▒▒▒▒▒▒▒▒▒   │ ▒▒▒▒▒▒▒▒▒   │ ▒▒▒▒▒▒▒▒▒   │
└─────────────┴─────────────┴─────────────┘
```

**Características:**
- 🌊 Animação "pulse" realista
- 📐 Responsive (mobile/tablet/desktop)
- 🎬 Simula o conteúdo real

---

### 3️⃣ **ErrorState** - Erro ao carregar

```
┌─────────────────────────────────────────┐
│          🔴 (com animação zoom)         │
│                                         │
│   Falha ao carregar projetos            │
│                                         │
│   Código: ERR_FETCH_FAILED              │
│                                         │
│   Verifique sua conexão e tente         │
│   novamente em alguns momentos.         │
│                                         │
│  [🔄 Tentar Novamente] [Dashboard]     │
│                                         │
│  Contate nosso suporte                  │
└─────────────────────────────────────────┘
```

**Características:**
- 🎯 Ícone grande com zoom-in animation
- 🔴 Cor vermelha (destructive)
- 🔗 Link para suporte
- 🔄 Botão de retry

---

### 4️⃣ **SuccessState** - Sucesso!

```
┌─────────────────────────────────────────┐
│      ✅ (com animação bounce)           │
│                                         │
│   Projeto criado com sucesso! 🎉       │
│                                         │
│   Seu novo projeto está pronto para     │
│   edição. Comece adicionando arquivos   │
│                                         │
│  [Ver Projeto →] [Criar Outro]         │
│                                         │
└─────────────────────────────────────────┘
```

**Características:**
- ✨ Animação bounce no ícone
- 🟢 Cor success (verde)
- 🎯 Call-to-action clara
- 📱 Responsive buttons

---

### 5️⃣ **FeedbackBanner** - Notificações contextuais

#### Success
```
┌─────────────────────────────────────────┐
│ ✅ Upload concluído com sucesso         │
│    Seu vídeo foi enviado e está pronto  │
│                          [X]            │
└─────────────────────────────────────────┘
```

#### Error
```
┌─────────────────────────────────────────┐
│ ❌ Erro no upload                       │
│    O arquivo é muito grande (máx 5GB)   │
│                [Retry] [X]              │
└─────────────────────────────────────────┘
```

#### Warning
```
┌─────────────────────────────────────────┐
│ ⚠️  Espaço em disco baixo                │
│    Você está usando 90% do armazenamento│
│                [Planos] [X]             │
└─────────────────────────────────────────┘
```

#### Info
```
┌─────────────────────────────────────────┐
│ ℹ️  Nova funcionalidade disponível      │
│    Confira o novo editor em tempo real  │
│                                [X]      │
└─────────────────────────────────────────┘
```

**Características:**
- 🎬 Animação slide-in do topo
- 🎨 4 tipos (success, error, warning, info)
- ❌ Dismissible (fechar)
- ⏱️ Auto-close opcional

---

### 6️⃣ **StatusBadge** - Indicadores de status

```
Soft        │ Solid       │ Outline
────────────┼─────────────┼──────────────
🟢 Success  │ 🟢 Success  │ 🟢 Success
🟡 Pending  │ 🟡 Pending  │ 🟡 Pending
🔴 Error    │ 🔴 Error    │ 🔴 Error
⚠️  Warning  │ ⚠️  Warning  │ ⚠️  Warning
ℹ️  Info     │ ℹ️  Info     │ ℹ️  Info
```

**Tamanhos:**
```
[Small]        [Medium]           [Large]
- Pequeno      - Médio (padrão)   - Grande
- Compact      - Balanced         - Generoso
- sm           - md               - lg
```

**Características:**
- 🎯 Ícones contextuais automáticos
- 🎨 3 variantes de estilo
- 📏 3 tamanhos
- ✨ Hover effect com shadow

---

### 7️⃣ **PageHeader** - Cabeçalho de página

```
┌─────────────────────────────────────────────────┐
│ [← Voltar]                                      │
│                                                 │
│ [📹] Meus Projetos                             │
│      Dashboard                                  │
│      Gerencie todos os seus projetos de vídeo  │
│                                                 │
│                    [Novo Projeto] [Importar]   │
│                                                 │
│ ─────────────────────────────────────────────── │
│ [Conteúdo extra opcional aqui]                  │
└─────────────────────────────────────────────────┘
```

**Características:**
- 🔙 Back button automático
- 🎨 Icon + title + subtitle
- 📝 Descrição completa
- 🎯 Múltiplas ações
- 📱 Responsivo (stack em mobile)
- ✨ Animação fade-in

---

### 8️⃣ **StatCard** - Métricas e estatísticas

```
┌──────────────────────────────────┐
│ Projetos Ativos           [📹]   │
│                                  │
│ 12                               │
│                                  │
│ 🔼 +25%        3 novos semana   │
└──────────────────────────────────┘
```

**Variações:**
```
Trend Up        │ Trend Down       │ Sem Trend
────────────────┼──────────────────┼──────────────
[🔼 +25%]       │ [🔽 -5%]         │ 250 GB
250 GB          │ 250 GB           │ De 500 GB
```

**Características:**
- 📊 Exibição clara de valores
- 📈 Indicadores de trend (up/down)
- 🎨 Cores contextuais
- ⏳ Loading state com skeleton
- 🖱️ Clickable com hover
- ✨ Animação fade-in

---

## 🎯 Fluxos de Uso

### Fluxo 1: Carregamento → Sucesso
```
LoadingState (cards)
        ↓
    Dados carregados
        ↓
    PageHeader + Conteúdo
        ↓
SuccessState ou conteúdo
```

### Fluxo 2: Carregamento → Erro
```
LoadingState
        ↓
    Erro na requisição
        ↓
ErrorState (com retry)
        ↓
FeedbackBanner (error type)
```

### Fluxo 3: Empty State
```
ListaVazia
        ↓
EmptyState (noProjects)
        ↓
ActionButton: Criar Item
        ↓
SuccessState
```

---

## 🎬 Dashboard Completo - Exemplo

```
┌───────────────────────────────────────────────────────┐
│ [≡] [🔍 Buscar] ... [🔔] [👤]                        │
├───────────────────────────────────────────────────────┤
│                                                       │
│ PageHeader: Meu Dashboard                            │
│ Dashboard de controle completo                       │
│                                                       │
│ ℹ️  Dica: Organize seus projetos com tags            │
│                                                       │
│ ┌──────────┬──────────┬──────────┐                   │
│ │  📹 24   │  🎬 156h │  👥 12   │                   │
│ │ Projetos │ Horas    │ Members  │                   │
│ │ 🔼 +12%  │ 🔼 +8%   │ 🔼 +3    │                   │
│ └──────────┴──────────┴──────────┘                   │
│                                                       │
│ Conteúdo customizado abaixo...                       │
│                                                       │
└───────────────────────────────────────────────────────┘
```

---

## 🚀 Como Acessar o Showcase

### Via URL
```
http://localhost:5173/showcase
```

### Via Menu (Próximas versões)
Você pode adicionar um link no menu lateral ou header para acessar:
```
Settings → Design System → Component Showcase
```

---

## 📸 Capturas de Tela Esperadas

### Desktop (1920px)
- 3 colunas de stat cards
- Tabs horizontais
- Layout espaçoso

### Tablet (768px)
- 2 colunas de stat cards
- Tabs responsivos
- Padding reduzido

### Mobile (375px)
- 1 coluna
- Tabs com scroll
- Stack vertical

---

## ✨ Animações em Ação

### EmptyState
```
Ao carregar:
0ms    → opacity: 0
500ms  → opacity: 1 (fade-in)

Ao hover no ícone:
       → scale: 110%
       → shadow: primary glow
```

### LoadingState
```
Skeleton cards:
0ms    → opacity: 1
1000ms → opacity: 0.6
2000ms → opacity: 1 (pulse infinito)
```

### ErrorState
```
Ao carregar:
0ms    → scale: 0.75, opacity: 0
300ms  → scale: 1, opacity: 1 (zoom-in)
```

### SuccessState
```
Ícone:
0ms    → translateY: 0
700ms  → bounce effect (infinito)
```

### FeedbackBanner
```
Ao aparecer:
0ms    → translateY: -100%, opacity: 0
300ms  → translateY: 0, opacity: 1 (slide-in)

Se autoClose:
5000ms → fadeOut
```

---

## 🎨 Paleta de Cores

### Estados
- 🟢 **Success** - Verde (#10b981)
- 🔴 **Error/Destructive** - Vermelho (#ef4444)
- 🟡 **Warning** - Âmbar (#f59e0b)
- 🔵 **Info/Primary** - Azul (#3b82f6)
- ⚪ **Muted** - Cinza (#6b7280)

### Backgrounds
- **Card** - Branco/Escuro (theme-aware)
- **Muted** - 50% de opacidade da cor primária
- **Glass** - Gradiente com backdrop blur

---

## 📱 Breakpoints Responsivos

```
Mobile:     375px - 639px   (1 coluna)
Tablet:     640px - 1023px  (2 colunas)
Desktop:    1024px+         (3+ colunas)
Wide:       1920px+         (full width)
```

---

## 🔗 Links Úteis

- 📚 [Design System Completo](./DESIGN_SYSTEM.md)
- 🎬 [Showcase Interativo](http://localhost:5173/showcase)
- 💻 [Código dos Componentes](./src/components/)
- 🎨 [Tailwind Config](./tailwind.config.ts)

---

## 💡 Dicas de Uso

1. **Sempre use LoadingState** enquanto dados carregam
2. **Sempre mostre ErrorState** quando algo falha
3. **Sempre mostre EmptyState** quando não há dados
4. **Use FeedbackBanner** para notificações importantes
5. **Use StatusBadge** para status visual rápido
6. **Use PageHeader** em todas as páginas
7. **Use StatCard** para métricas importantes

---

**Última atualização:** 25/10/2024
**Versão:** 1.0.0
