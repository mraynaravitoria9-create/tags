-- TAGS: esquema inicial. Execute no SQL Editor de um projeto Supabase.
create extension if not exists pgcrypto;

create table public.worlds (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  name text not null,
  description text,
  created_at timestamptz not null default now()
);

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  username text unique not null,
  display_name text not null,
  avatar_url text,
  created_at timestamptz not null default now()
);

create table public.characters (
  id uuid primary key default gen_random_uuid(),
  world_id uuid not null references public.worlds(id) on delete cascade,
  username text not null,
  display_name text not null,
  bio text,
  avatar_url text,
  personality jsonb not null default '{}'::jsonb,
  backstory text,
  speaking_style text,
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  unique(world_id, username),
  unique(id, world_id)
);

create table public.posts (
  id uuid primary key default gen_random_uuid(),
  world_id uuid not null references public.worlds(id) on delete cascade,
  character_id uuid,
  author_user_id uuid references public.profiles(id) on delete cascade,
  body text not null check (char_length(body) between 1 and 500),
  created_at timestamptz not null default now(),
  unique(id, world_id),
  constraint post_one_author check ((character_id is null) <> (author_user_id is null)),
  constraint post_character_same_world foreign key (character_id, world_id)
    references public.characters(id, world_id) on delete cascade
);

create table public.comments (
  id uuid primary key default gen_random_uuid(),
  world_id uuid not null references public.worlds(id) on delete cascade,
  post_id uuid not null,
  character_id uuid,
  author_user_id uuid references public.profiles(id) on delete cascade,
  body text not null check (char_length(body) between 1 and 1000),
  created_at timestamptz not null default now(),
  constraint comment_one_author check ((character_id is null) <> (author_user_id is null)),
  foreign key (post_id, world_id) references public.posts(id, world_id) on delete cascade,
  foreign key (character_id, world_id) references public.characters(id, world_id) on delete cascade
);

create table public.relationships (
  id uuid primary key default gen_random_uuid(),
  world_id uuid not null references public.worlds(id) on delete cascade,
  character_a uuid not null,
  character_b uuid not null,
  relationship_type text not null check (relationship_type in ('friendship','rivalry','family','romance','neutral')),
  strength smallint not null default 0 check (strength between -100 and 100),
  context jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  check (character_a <> character_b),
  foreign key (character_a, world_id) references public.characters(id, world_id) on delete cascade,
  foreign key (character_b, world_id) references public.characters(id, world_id) on delete cascade,
  unique(character_a, character_b)
);

create table public.messages (
  id uuid primary key default gen_random_uuid(),
  world_id uuid not null references public.worlds(id) on delete cascade,
  conversation_key text not null,
  sender_character_id uuid,
  sender_user_id uuid references public.profiles(id) on delete cascade,
  body text not null check (char_length(body) between 1 and 5000),
  created_at timestamptz not null default now(),
  constraint message_one_sender check ((sender_character_id is null) <> (sender_user_id is null)),
  foreign key (sender_character_id, world_id) references public.characters(id, world_id) on delete cascade
);

create table public.memories (
  id uuid primary key default gen_random_uuid(),
  world_id uuid not null references public.worlds(id) on delete cascade,
  character_id uuid not null,
  memory_type text not null,
  summary text not null,
  importance smallint not null default 1 check (importance between 1 and 5),
  occurred_at timestamptz not null default now(),
  foreign key (character_id, world_id) references public.characters(id, world_id) on delete cascade
);

create table public.world_events (
  id uuid primary key default gen_random_uuid(),
  world_id uuid not null references public.worlds(id) on delete cascade,
  title text not null,
  description text not null,
  event_data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create table public.likes (
  id uuid primary key default gen_random_uuid(),
  post_id uuid not null references public.posts(id) on delete cascade,
  user_id uuid not null references public.profiles(id) on delete cascade,
  created_at timestamptz not null default now(),
  unique(post_id, user_id)
);

create index posts_world_created_idx on public.posts(world_id, created_at desc);
create index comments_post_created_idx on public.comments(post_id, created_at);
create index memories_character_idx on public.memories(character_id, occurred_at desc);
create index events_world_created_idx on public.world_events(world_id, created_at desc);

-- RLS será habilitado antes de disponibilizar o backend ao aplicativo.
-- A API administrativa/IA deve usar Edge Functions e segredo apenas no servidor.
