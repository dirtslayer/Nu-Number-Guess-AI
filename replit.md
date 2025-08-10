# Overview

This is a fantasy-themed 3D guessing game built with React Three Fiber and Express. The application features an immersive 3D environment where players guess numbers between 1-10 across multiple rounds. The game includes mystical visual effects, ambient audio, and a magical crystal orb that responds to player actions and game states.

The project implements a full-stack architecture with a React frontend utilizing Three.js for 3D rendering, Zustand for state management, and an Express backend with PostgreSQL database integration through Drizzle ORM.

# User Preferences

Preferred communication style: Simple, everyday language.

# System Architecture

## Frontend Architecture

The frontend uses **React 18** with **Vite** as the build tool and development server. The application is structured as a single-page application (SPA) with the following key architectural decisions:

### 3D Rendering Stack
- **React Three Fiber** serves as the React renderer for Three.js, enabling declarative 3D scene composition
- **@react-three/drei** provides utility components and helpers for common 3D operations
- **@react-three/postprocessing** handles visual effects and shader post-processing
- **GLSL shader support** via vite-plugin-glsl for custom visual effects

### State Management
- **Zustand** with subscribeWithSelector middleware for lightweight, reactive state management
- Separate stores for game logic (`useFantasyGame`), audio (`useAudio`), and general game state (`useGame`)
- Store-based architecture allows for clean separation of concerns and easy state debugging

### UI Components
- **Radix UI** primitives provide accessible, unstyled base components
- **Tailwind CSS** with custom design system using CSS custom properties for theming
- **class-variance-authority** for consistent component variant management
- Custom UI components built on top of Radix primitives following the shadcn/ui pattern

### Audio System
- HTML5 Audio API integration through Zustand store
- Ambient background music with game state-responsive sound effects
- Mute/unmute functionality with persistent audio state management

## Backend Architecture

The backend follows a **RESTful API** pattern using **Express.js** with the following architectural choices:

### Server Framework
- **Express.js** with TypeScript for type-safe server-side development
- Custom error handling middleware for consistent API error responses
- Request logging middleware for development debugging
- Static file serving for production builds

### Database Layer
- **Drizzle ORM** with PostgreSQL dialect for type-safe database operations
- **@neondatabase/serverless** for serverless-optimized database connections
- Schema-first approach with shared types between client and server
- Database migrations managed through Drizzle Kit

### Development Architecture
- **Vite integration** in development mode with HMR support
- Custom Vite middleware setup for seamless full-stack development
- **esbuild** for production server bundling with ESM output
- TypeScript configuration with path mapping for clean imports

## Data Storage Solutions

### Database Schema
- **PostgreSQL** as the primary database with user authentication tables
- **Drizzle schema** definitions in `shared/schema.ts` for type sharing across the stack
- **Zod integration** for runtime validation of database inputs
- Connection pooling and serverless optimization through Neon Database

### In-Memory Storage
- **MemStorage** class provides development/testing interface
- Implements consistent storage interface (`IStorage`) for easy swapping between memory and database storage
- Auto-incrementing ID management for development scenarios

## External Dependencies

### Database Services
- **Neon Database** - Serverless PostgreSQL provider
- **Drizzle ORM** - Type-safe database toolkit with migration support

### 3D Graphics and Audio
- **Three.js** ecosystem for 3D rendering and scene management
- **React Three Fiber** for React integration with Three.js
- **Web Audio API** for game audio and ambient sound management

### UI and Styling
- **Radix UI** - Primitive component library for accessible UI components
- **Tailwind CSS** - Utility-first CSS framework
- **Lucide React** - Icon library for consistent iconography

### Development Tools
- **TypeScript** for type safety across the entire stack
- **Vite** for fast development builds and HMR
- **esbuild** for production bundling
- **tsx** for TypeScript execution in development