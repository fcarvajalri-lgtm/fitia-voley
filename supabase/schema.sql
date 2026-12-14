-- Esquema base para VoleyNutri CL en Supabase con Row Level Security (RLS)
create table if not exists public.athlete_profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null default 'Jugador',
  position text not null default 'Armador',
  age int,
  height_cm numeric(5,1),
  weight_kg numeric(5,2) not null default 85,
  lean_mass_kg numeric(5,2),
  body_fat_pct numeric(4,1),
  court_efficiency_score int not null default 77,
  reds_status text,
  updated_at timestamptz not null default now()
);

create table if not exists public.daily_nutrition_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  log_date date not null default current_date,
  day_type text not null default 'moderado',
  dish_name text not null,
  cooking_method text,
  kcal numeric(7,1) not null default 0,
  cho_g numeric(6,1) not null default 0,
  pro_g numeric(6,1) not null default 0,
  fat_g numeric(6,1) not null default 0,
  created_at timestamptz not null default now()
);

alter table public.athlete_profiles enable row level security;
alter table public.daily_nutrition_logs enable row level security;

create policy "Own athlete profile"
  on public.athlete_profiles for all
  using (auth.uid() = id)
  with check (auth.uid() = id);

create policy "Own daily nutrition logs"
  on public.daily_nutrition_logs for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
