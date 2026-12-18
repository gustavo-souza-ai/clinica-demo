-- 1) Garante a extensão de vetores ativa
create extension if not exists vector with schema extensions;

-- 2) Tabela da base de conhecimento (1536 = dimensão do text-embedding-3-small da OpenAI)
create table documents (
  id bigserial primary key,
  content text,
  metadata jsonb,
  embedding extensions.vector(1536)
);

-- 3) Função de busca por similaridade (padrão Supabase para n8n/LangChain)
create function match_documents (
  query_embedding extensions.vector(1536),
  match_count int default null,
  filter jsonb default '{}'
) returns table (id bigint, content text, metadata jsonb, similarity float)
language plpgsql
as $$
#variable_conflict use_column
begin
  return query
  select id, content, metadata,
         1 - (documents.embedding <=> query_embedding) as similarity
  from documents
  where metadata @> filter
  order by documents.embedding <=> query_embedding
  limit match_count;
end;
$$;

-- 4) Tabelas de apoio para follow-up e handoff (sem CPF nem dado clínico)
create table orcamentos (
  id bigserial primary key,
  paciente_ref text not null,
  canal_id text not null,
  procedimento text not null,
  valor_centavos int,
  enviado_em timestamptz default now(),
  status text default 'enviado',
  ultimo_followup_em timestamptz
);

create table handoffs (
  id bigserial primary key,
  canal_id text not null,
  motivo text,
  criado_em timestamptz default now(),
  ativo boolean default true
);

-- 5) Trava de segurança (RLS)
alter table documents enable row level security;
alter table orcamentos enable row level security;
alter table handoffs enable row level security;
