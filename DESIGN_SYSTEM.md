# 🎨 VideoHub Design System

Documentação completa dos componentes, padrões e melhores práticas de design do VideoHub.

## Índice

- [Visão Geral](#visão-geral)
- [Componentes de Estado](#componentes-de-estado)
- [Componentes de Layout](#componentes-de-layout)
- [Componentes de Feedback](#componentes-de-feedback)
- [Componentes de Dados](#componentes-de-dados)
- [Padrões de Design](#padrões-de-design)
- [Acessibilidade](#acessibilidade)

---

## 🎯 Visão Geral

O VideoHub utiliza um sistema de design moderno baseado em:
- **shadcn/ui** para componentes base
- **Tailwind CSS** para estilização
- **Radix UI** para primitivos acessíveis
- **Lucide React** para ícones

### Design Tokens

```typescript
// Cores
primary, secondary, accent, destructive, success, warning, muted
// Espaçamento
2px, 4px, 8px, 16px, 32px, 64px (baseado em Tailwind)
// Tipografia
font-semibold, font-medium, font-normal
text-xs, text-sm, text-base, text-lg, text-xl
// Animações
duration-200, duration-300, duration-500, duration-700
ease-out, ease-in
```

---

## 📋 Componentes de Estado

### 1. EmptyState

Usado quando não há dados para exibir.

```typescript
import { EmptyState } from "@/components/EmptyState"

// Uso básico
<EmptyState
  type="search"
  searchTerm="video production"
  title="Nenhum resultado encontrado"
  onClearSearch={() => handleClear()}
/>

// Com customização
<EmptyState
  type="custom"
  icon={<CustomIcon />}
  title="Nenhum projeto"
  description="Crie seu primeiro projeto"
  actionLabel="Criar Projeto"
  onAction={() => handleCreate()}
/>
```

**Variações:**
- `search` - Nenhum resultado de busca
- `filter` - Nenhum resultado de filtro
- `noProjects` - Nenhum projeto disponível
- `custom` - Customizado

**Props:**
| Prop | Tipo | Obrigatório | Descrição |
|------|------|------------|----------|
| type | "search" \| "filter" \| "noProjects" \| "custom" | ✅ | Tipo de estado |
| title | string | ❌ | Título customizado |
| description | string | ❌ | Descrição customizada |
| icon | ReactNode | ❌ | Ícone customizado |
| actionLabel | string | ❌ | Label do botão |
| onAction | () => void | ❌ | Callback do botão |

---

### 2. LoadingState

Exibe skeletos ou loaders enquanto dados estão sendo carregados.

```typescript
import { LoadingState } from "@/components/LoadingState"

// Card loading
<LoadingState type="card" count={3} />

// Grid loading
<LoadingState type="grid" count={6} />

// List loading
<LoadingState type="list" count={5} />

// Minimal spinner
<LoadingState type="minimal" />

// Full height
<LoadingState type="card" fullHeight />
```

**Variações:**
- `card` - Cards com skeleton
- `list` - Lista com skeleton
- `grid` - Grid com skeleton
- `skeleton` - Esqueleto genérico
- `minimal` - Spinner simples

---

### 3. ErrorState

Exibe mensagens de erro com opção de retry.

```typescript
import { ErrorState } from "@/components/ErrorState"

<ErrorState
  title="Falha ao carregar projetos"
  description="Verifique sua conexão e tente novamente"
  errorCode="500"
  onRetry={() => handleRetry()}
/>
```

**Props:**
| Prop | Tipo | Obrigatório | Padrão |
|------|------|------------|--------|
| title | string | ❌ | "Ocorreu um erro" |
| description | string | ❌ | "Não foi possível carregar os dados..." |
| errorCode | string | ❌ | undefined |
| onRetry | () => void | ❌ | undefined |
| fullHeight | boolean | ❌ | false |

---

### 4. SuccessState

Feedback positivo após uma ação bem-sucedida.

```typescript
import { SuccessState } from "@/components/SuccessState"

<SuccessState
  title="Projeto criado com sucesso!"
  description="Seu novo projeto está pronto para edição"
  actionLabel="Ver Projeto"
  onAction={() => navigateToProject()}
  secondaryActionLabel="Criar Outro"
  onSecondaryAction={() => handleCreate()}
/>
```

---

## 🔔 Componentes de Feedback

### 1. FeedbackBanner

Banner para notificações contextuais no topo da página.

```typescript
import { FeedbackBanner } from "@/components/FeedbackBanner"

// Success
<FeedbackBanner
  type="success"
  title="Upload concluído"
  description="Seu vídeo foi salvo com sucesso"
/>

// Error
<FeedbackBanner
  type="error"
  title="Erro no upload"
  description="O arquivo é muito grande"
  actionLabel="Tentar Novamente"
  onAction={() => retry()}
/>

// Warning
<FeedbackBanner
  type="warning"
  title="Atenção"
  description="Seu armazenamento está 90% cheio"
/>

// Info
<FeedbackBanner
  type="info"
  title="Nova funcionalidade"
  description="Confira as melhorias adicionadas"
  dismissible={true}
  autoClose={5000}
/>
```

**Tipos:**
- `success` - Ação bem-sucedida
- `error` - Erro
- `warning` - Aviso
- `info` - Informação

---

### 2. StatusBadge

Badge para indicar status de itens.

```typescript
import { StatusBadge } from "@/components/StatusBadge"

// Sucesso
<StatusBadge status="success" label="Aprovado" />

// Pendente
<StatusBadge status="pending" label="Em Revisão" size="lg" />

// Erro
<StatusBadge status="error" label="Falhou" variant="solid" />

// Warning
<StatusBadge status="warning" label="Atenção" variant="outline" />
```

**Variants:**
- `solid` - Fundo sólido
- `outline` - Apenas borda
- `soft` - Fundo suave

**Sizes:**
- `sm` - Pequeno
- `md` - Médio (padrão)
- `lg` - Grande

---

## 📐 Componentes de Layout

### 1. PageHeader

Cabeçalho padrão para páginas.

```typescript
import { PageHeader } from "@/components/PageHeader"

<PageHeader
  title="Meus Projetos"
  subtitle="Dashboard"
  description="Gerencie todos os seus projetos de vídeo"
  icon={<FolderIcon />}
  backButton
  onBack={() => goBack()}
  actions={[
    {
      label: "Novo Projeto",
      onClick: () => handleCreate(),
      variant: "default",
      icon: <Plus />
    },
    {
      label: "Importar",
      onClick: () => handleImport(),
      variant: "outline"
    }
  ]}
/>
```

---

## 📊 Componentes de Dados

### 1. StatCard

Card para exibir métricas e estatísticas.

```typescript
import { StatCard } from "@/components/StatCard"

<StatCard
  label="Projetos Ativos"
  value="12"
  icon={<VideoIcon />}
  description="3 novos esta semana"
  trend="up"
  trendValue="+2"
/>

<StatCard
  label="Total de Uploads"
  value="156 GB"
  description="De 500 GB disponível"
/>

<StatCard
  label="Loading..."
  value="--"
  loading
/>
```

---

## 🎨 Padrões de Design

### 1. Loading Pattern

Sempre use `LoadingState` enquanto dados estão sendo buscados.

```typescript
const [isLoading, setIsLoading] = useState(true)

if (isLoading) return <LoadingState type="card" />

return <Content />
```

### 2. Error Boundary Pattern

Sempre implemente tratamento de erro com `ErrorState`.

```typescript
try {
  const data = await fetchProjects()
  setProjects(data)
} catch (error) {
  return <ErrorState onRetry={() => retry()} />
}
```

### 3. Empty State Pattern

Verifique sempre se há dados antes de renderizar listas.

```typescript
if (projects.length === 0) {
  return <EmptyState type="noProjects" />
}

return <ProjectList projects={projects} />
```

### 4. Success Pattern

Após ações bem-sucedidas, mostre feedback positivo.

```typescript
const handleCreate = async () => {
  await createProject()
  showFeedback("success", "Projeto criado com sucesso!")
}
```

---

## ♿ Acessibilidade

Todos os componentes seguem WCAG 2.1 AA:

### Práticas Implementadas

1. **ARIA Labels**
   ```typescript
   <Button aria-label="Criar novo projeto">
     <Plus />
   </Button>
   ```

2. **Roles Semânticos**
   ```typescript
   <div role="alert" aria-live="polite">
     <FeedbackBanner />
   </div>
   ```

3. **Keyboard Navigation**
   - Tab navigation
   - Enter para ativar
   - Esc para fechar

4. **Color Contrast**
   - Mínimo 4.5:1 para texto
   - Não depende apenas de cor

5. **Screen Readers**
   - Iconografia escondida com `aria-hidden="true"`
   - Labels descritivos
   - Landmarks semânticos

### Checklist de Acessibilidade

- [ ] Componente tem `aria-label` ou `aria-labelledby`
- [ ] Ícones decorativos têm `aria-hidden="true"`
- [ ] Elementos interativos são navegáveis por teclado
- [ ] Cores têm contraste mínimo 4.5:1
- [ ] Mensagens de erro são associadas aos campos
- [ ] Loading states têm `aria-busy="true"`

---

## 🎬 Animações

Classes de animação disponíveis:

```tailwind
animate-in fade-in duration-300
animate-in slide-in-from-top duration-300
animate-in zoom-in-75 duration-300
animate-pulse
animate-bounce
transition-all duration-200
hover:scale-110
group-hover:translate-x-1
```

---

## 📱 Responsividade

Breakpoints Tailwind:
- `sm` - 640px
- `md` - 768px
- `lg` - 1024px
- `xl` - 1280px
- `2xl` - 1536px

Exemplo:
```typescript
<div className="text-sm md:text-base lg:text-lg grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3">
```

---

## 🚀 Boas Práticas

1. **Reutilização**: Use componentes existentes em vez de criar novos
2. **Consistência**: Mantenha padrões de espaçamento e cores
3. **Performance**: Lazy load componentes pesados
4. **Acessibilidade**: Sempre adicione ARIA labels
5. **Responsividade**: Teste em mobile, tablet e desktop
6. **Loading**: Sempre mostre feedback de carregamento
7. **Erros**: Sempre mostre mensagens claras de erro

---

## 📞 Contato & Suporte

Para questões sobre o Design System:
- Documentação: [docs.videohub.com](https://docs.videohub.com)
- Issues: [github.com/videohub/issues](https://github.com/videohub/issues)
- Email: design@videohub.com

---

**Última atualização:** 25/10/2024
