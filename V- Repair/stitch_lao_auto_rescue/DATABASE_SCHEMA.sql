-- V-Repair Laos database schema
-- Designed for PostgreSQL / Supabase-style backends.

create table app_users (
  id uuid primary key default gen_random_uuid(),
  phone text not null unique,
  display_name text not null,
  role text not null default 'customer' check (role in ('customer', 'merchant', 'admin')),
  city text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table customer_vehicles (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references app_users(id) on delete cascade,
  vehicle_type text not null check (vehicle_type in ('motorcycle', 'car', 'pickup', 'truck', 'other')),
  brand text,
  model text,
  plate_number text,
  is_primary boolean not null default false,
  created_at timestamptz not null default now()
);

create table shops (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references app_users(id) on delete cascade,
  name text not null,
  category text not null check (category in ('motorcycle_repair', 'car_repair', 'towing', 'mixed')),
  phone text not null,
  address text not null,
  city text not null default 'Vientiane',
  latitude numeric(10, 7),
  longitude numeric(10, 7),
  description text,
  is_open_now boolean not null default false,
  verification_status text not null default 'pending' check (verification_status in ('pending', 'verified', 'rejected')),
  rating numeric(2, 1) not null default 0,
  review_count integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table shop_services (
  id uuid primary key default gen_random_uuid(),
  shop_id uuid not null references shops(id) on delete cascade,
  name text not null,
  description text,
  base_price_kip integer,
  is_available boolean not null default true,
  created_at timestamptz not null default now()
);

create table shop_hours (
  id uuid primary key default gen_random_uuid(),
  shop_id uuid not null references shops(id) on delete cascade,
  day_of_week integer not null check (day_of_week between 0 and 6),
  opens_at time,
  closes_at time,
  is_closed boolean not null default false,
  unique (shop_id, day_of_week)
);

create table rescue_requests (
  id uuid primary key default gen_random_uuid(),
  customer_id uuid not null references app_users(id) on delete cascade,
  vehicle_id uuid references customer_vehicles(id) on delete set null,
  assigned_shop_id uuid references shops(id) on delete set null,
  request_type text not null check (request_type in ('repair', 'towing', 'battery', 'tire', 'other')),
  vehicle_type text not null,
  problem_description text not null,
  contact_phone text not null,
  location_text text not null,
  latitude numeric(10, 7),
  longitude numeric(10, 7),
  status text not null default 'pending' check (status in ('pending', 'accepted', 'rejected', 'on_the_way', 'in_progress', 'completed', 'cancelled')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table rescue_request_events (
  id uuid primary key default gen_random_uuid(),
  request_id uuid not null references rescue_requests(id) on delete cascade,
  actor_id uuid references app_users(id) on delete set null,
  status text not null,
  note text,
  created_at timestamptz not null default now()
);

create table conversations (
  id uuid primary key default gen_random_uuid(),
  request_id uuid references rescue_requests(id) on delete cascade,
  customer_id uuid not null references app_users(id) on delete cascade,
  shop_id uuid not null references shops(id) on delete cascade,
  created_at timestamptz not null default now(),
  unique (request_id, customer_id, shop_id)
);

create table messages (
  id uuid primary key default gen_random_uuid(),
  conversation_id uuid not null references conversations(id) on delete cascade,
  sender_id uuid not null references app_users(id) on delete cascade,
  body text not null,
  attachment_url text,
  created_at timestamptz not null default now()
);

create table shop_reviews (
  id uuid primary key default gen_random_uuid(),
  shop_id uuid not null references shops(id) on delete cascade,
  customer_id uuid not null references app_users(id) on delete cascade,
  request_id uuid references rescue_requests(id) on delete set null,
  rating integer not null check (rating between 1 and 5),
  comment text,
  created_at timestamptz not null default now(),
  unique (shop_id, customer_id, request_id)
);

create index idx_shops_category_open on shops(category, is_open_now);
create index idx_rescue_requests_customer on rescue_requests(customer_id, created_at desc);
create index idx_rescue_requests_shop_status on rescue_requests(assigned_shop_id, status);
create index idx_messages_conversation_time on messages(conversation_id, created_at);

