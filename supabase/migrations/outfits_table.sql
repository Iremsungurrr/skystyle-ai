create table if not exists outfits (
  id text primary key,
  user_id uuid references auth.users not null,
  items jsonb not null default '[]',
  weather jsonb not null,
  location jsonb not null,
  match_score float8 default 0,
  weather_compatibility_score float8 default 0,
  style_compatibility_score float8 default 0,
  ai_explanation text default '',
  style_notes jsonb default '[]',
  is_saved boolean default true,
  created_at timestamptz default now()
);

alter table outfits enable row level security;

create policy "outfits_own" on outfits
  for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create index outfits_user_id_idx on outfits (user_id);
create index outfits_created_at_idx on outfits (created_at desc);
