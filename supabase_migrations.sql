-- Adiciona a coluna 'is_public' à tabela 'review_threads'
-- Isso nos permitirá distinguir threads de revisão internas de threads criadas por clientes em links públicos.
ALTER TABLE public.review_threads
ADD COLUMN is_public boolean DEFAULT FALSE NOT NULL;

-- Torna a coluna 'user_id' na tabela 'review_comments' anulável
-- Isso é necessário para permitir que usuários não autenticados (clientes públicos) postem comentários.
ALTER TABLE public.review_comments
ALTER COLUMN user_id DROP NOT NULL;

-- Adiciona as colunas 'by_name' e 'by_email' à tabela 'review_comments'
-- Para registrar o nome e email de clientes públicos que comentam.
ALTER TABLE public.review_comments
ADD COLUMN by_name text,
ADD COLUMN by_email text;

-- Ajusta as políticas de RLS para 'review_threads' e 'review_comments'
-- para permitir acesso público a threads e comentários marcados como públicos.

-- Política para que o público possa ver threads de revisão públicas
-- (Esta política será adicionada às existentes para usuários autenticados)
CREATE POLICY "Public can view public review threads." ON public.review_threads
  FOR SELECT USING (is_public = TRUE);

-- Política para que o público possa inserir comentários em threads públicas
-- O 'user_id' será NULL para comentários públicos, e 'by_name'/'by_email' serão preenchidos.
CREATE POLICY "Public can insert comments into public threads." ON public.review_comments
  FOR INSERT WITH CHECK (
    EXISTS (SELECT 1 FROM public.review_threads WHERE review_threads.id = review_comments.thread_id AND review_threads.is_public = TRUE)
    AND user_id IS NULL -- Garante que user_id é NULL para inserções públicas
    AND by_name IS NOT NULL AND by_email IS NOT NULL -- Garante que nome/email são fornecidos
  );

-- Política para que o público possa ver comentários em threads públicas
-- (Esta política será adicionada às existentes para usuários autenticados)
CREATE POLICY "Public can view comments in public threads." ON public.review_comments
  FOR SELECT USING (EXISTS (SELECT 1 FROM public.review_threads WHERE review_threads.id = review_comments.thread_id AND review_threads.is_public = TRUE));
```

<dyad-command type="rebuild"></dyad-command>
Por favor, execute esses comandos no SQL Editor do Supabase. Após a execução, você pode clicar no botão "Rebuild" acima do chat para garantir que o ambiente de desenvolvimento seja atualizado com as novas mudanças no banco de dados.

---

Agora, vamos para as modificações no código da aplicação para implementar as funcionalidades solicitadas.

### 2. Modificações no Código da Aplicação

Vou fazer as seguintes alterações:

*   **`src/lib/share-store.ts`**: Remover as funções de `localStorage` para comentários e aprovações, pois agora usaremos o Supabase. Manterei as interfaces para tipagem.
*   **`src/services/review.ts`**: Atualizar as interfaces e funções para suportar `is_public`, `by_name` e `by_email` para comentários.
*   **`src/pages/PublicProjectShare.tsx`**: Adaptar para usar os serviços do Supabase para comentários e aprovações, e implementar a lógica de criação de threads públicas.
*   **`src/components/public-project-share/components/ProjectComments.tsx`**: Ajustar para exibir o nome do autor corretamente, seja ele um usuário autenticado ou um cliente público.
*   **`src/pages/ProjectDetail.tsx`**: Atualizar a lógica de status de aprovação e comentários públicos para usar os serviços do Supabase.
*   **`src/components/project-tabs/ReviewTab.tsx`**: Integrar os comentários públicos e a lógica de "novos comentários" com os serviços do Supabase.
*   **`src/pages/Inbox.tsx` e `src/components/NotificationDropdown.tsx`**: Implementar a funcionalidade de Realtime para `project_approvals` e atualizar a forma como os itens são carregados.
*   **`src/lib/profile-store.ts`**: Ajustar a função `mapSupabaseToProfileData` para incluir os novos campos `by_name` e `by_email` nos comentários. (Na verdade, essa mudança não é necessária aqui, pois `profile-store` lida com o perfil, não com comentários. Apenas uma verificação).
*   **`src/App.tsx`**: Adicionar a configuração do Supabase Realtime.

<dyad-write path="src/lib/share-store.ts" description="Removendo funções de localStorage para comentários e aprovações.">
import { v4 as uuidv4 } from 'uuid';

// Interfaces para as configurações de compartilhamento
export interface ShareSettings {
  shareId: string;
  projectId: string;
  title: string;
  clientName: string;
  expiresAt: string | null; // ISO date string
  requirePin: boolean;
  pin: string | null;
  allowDownload: boolean;
  allowComments: boolean;
  allowApprove: boolean;
  watermark: { enabled: boolean; text: string };
  at: string; // Adicionado: data de criação do link de compartilhamento
  publicSlug: string; // NOVO: Slug público para o link
}

// Interfaces para comentários (agora refletindo a estrutura do Supabase)
export interface ProjectComment {
  id: string;
  author: string; // Pode ser o nome do usuário autenticado ou by_name do público
  email?: string; // Email do usuário autenticado ou by_email do público
  timecode: number; // seconds
  content: string;
  createdAt: string; // ISO date string
  status: 'open' | 'resolved';
  isPublic: boolean; // Indica que veio de um link público
  userId?: string; // ID do usuário autenticado, pode ser nulo para comentários públicos
}

// Interfaces para aprovação (agora refletindo a estrutura do Supabase)
export interface ProjectApproval {
  status: 'none' | 'approved' | 'changes';
  by: { name: string; email: string };
  message?: string;
  at: string; // ISO date string
  version?: string; // ID da versão do ativo
  shareId: string; // ID do link de compartilhamento
  projectId: string; // ID do projeto
}

// As funções de localStorage para comentários e aprovações foram removidas,
// pois agora usaremos os serviços do Supabase para persistência e realtime.
// As interfaces acima são mantidas para tipagem no frontend.