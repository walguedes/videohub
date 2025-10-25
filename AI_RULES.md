# AI Rules - VideoHub Pro

## Tech Stack

- **React 18.3.1** - Main UI framework with TypeScript support
- **Vite 5.4.19** - Build tool and development server
- **TypeScript 5.8.3** - Type-safe JavaScript
- **Tailwind CSS 3.4.17** - Utility-first CSS framework with custom design tokens
- **shadcn/ui** - Component library built on Radix UI primitives
- **React Router DOM 6.30.1** - Client-side routing
- **Lucide React 0.462.0** - Icon library
- **Radix UI** - Headless UI primitives for accessibility
- **Tailwind CSS Animate** - Animation utilities
- **Recharts 2.15.4** - Data visualization charts
- **React Hook Form 7.61.1** - Form management with Zod validation
- **Zod 3.25.76** - Schema validation
- **Sonner 1.7.4** - Toast notifications
- **TanStack React Query 5.83.0** - Server state management

## Component Architecture Rules

### 1. Component Organization
- **Components in `src/components/`** - All reusable UI components
- **Page-specific components in `src/pages/[page]/components/`** - Components only used in specific pages
- **Hook components in `src/hooks/`** - Custom React hooks
- **Utility functions in `src/lib/`** - Pure utility functions

### 2. Component Structure
- **Always use TypeScript** - Define proper interfaces for component props
- **Use shadcn/ui components** as base components when available
- **Create focused, single-purpose components** - Keep components under 100 lines
- **Use Tailwind CSS classes** for styling - no inline styles
- **Implement proper accessibility** - use ARIA labels, semantic HTML

### 3. State Management
- **Local component state** - Use React `useState` and `useEffect`
- **Form state** - Use React Hook Form with Zod schemas
- **Server state** - Use TanStack React Query for API data
- **Global state** - Use React Context or state management libraries only when necessary

### 4. Routing Rules
- **All routes defined in `src/App.tsx`** - Keep routing centralized
- **Use React Router DOM components** - `Routes`, `Route`, `Link`, `Navigate`
- **Route structure**:
  - `/` - Dashboard (default)
  - `/projects` - Projects list
  - `/projects/:id` - Project detail
  - `/projects/:id/review` - Project review
  - `/upload` - Upload page
  - `/portfolio` - Portfolio management
  - `/analytics` - Analytics dashboard
  - `/auth/*` - Authentication pages
  - `/public-portfolio` - Public portfolio view
  - `/p/*` - Public sharing routes

### 5. Styling Rules
- **Always use Tailwind CSS** - No custom CSS files unless absolutely necessary
- **Design tokens** - Use CSS custom properties from `src/index.css`
- **Responsive design** - Mobile-first approach with breakpoints
- **Dark mode** - Use the `dark:` prefix for dark mode styles
- **Animation** - Use Tailwind's animation utilities or custom CSS animations

### 6. Data Fetching & API
- **Use TanStack React Query** for all server state
- **Define proper TypeScript interfaces** for API responses
- **Error handling** - Use React Query's error boundaries
- **Loading states** - Use React Query's loading states
- **Caching** - Leverage React Query's automatic caching

### 7. Form Handling
- **Always use React Hook Form** for form management
- **Validate with Zod schemas** - Define validation schemas separately
- **Use `@hookform/resolvers`** for Zod integration
- **Accessibility** - Proper labels and error messages
- **Real-time validation** - Use `onBlur` and `onChange` as appropriate

### 8. Icons
- **Always use Lucide React icons** - No other icon libraries
- **Import icons individually** - Don't use the full library import
- **Consistent sizing** - Use standard sizes (16px, 20px, 24px, 32px)
- **Icon naming** - Use PascalCase for icon components

### 9. Charts & Data Visualization
- **Use Recharts** for all charting needs
- **Define chart data interfaces** - Type-safe data structures
- **Responsive charts** - Wrap in responsive containers
- **Accessibility** - Include proper ARIA labels and descriptions

### 10. Testing Rules
- **Component testing** - Use React Testing Library
- **Unit tests** - Jest for utility functions and hooks
- **Integration tests** - Test user interactions and API calls
- **Mock data** - Use consistent mock data structures

### 11. Performance Rules
- **Code splitting** - Use React.lazy for route-based code splitting
- **Memoization** - Use React.memo, useMemo, and useCallback appropriately
- **Virtualization** - For large lists, use virtualization libraries
- **Image optimization** - Use Next.js Image component or similar

### 12. Security Rules
- **Input validation** - Validate all user inputs on client and server
- **XSS prevention** - Use React's built-in protections
- **Authentication** - Use proper auth libraries and secure storage
- **Environment variables** - Never expose secrets in client-side code

### 13. File Naming Conventions
- **Components** - PascalCase (e.g., `UserProfile.tsx`)
- **Hooks** - camelCase starting with "use" (e.g., `useAuth.ts`)
- **Utils** - camelCase (e.g., `formatDate.ts`)
- **Types** - PascalCase (e.g., `User.ts`)
- **Constants** - SCREAMING_SNAKE_CASE (e.g., `API_BASE_URL`)

### 14. Code Quality Rules
- **ESLint** - Use the provided configuration
- **Prettier** - Use consistent formatting
- **TypeScript strict mode** - Enable all strict type checking
- **No unused imports** - Remove unused imports
- **Consistent spacing** - Use 2-space indentation

### 15. Development Workflow
- **Vite dev server** - Use `npm run dev` for development
- **Hot reload** - Vite provides fast HMR
- **Build optimization** - Vite automatically optimizes builds
- **Type checking** - Use TypeScript compiler for type safety