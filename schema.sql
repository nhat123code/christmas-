create table if not exists public.wishes (
 id bigint generated always as identity primary key,
 sender_name text,
 message text not null check (char_length(message) between 2 and 500),
 created_at timestamptz not null default now()
);
alter table public.wishes enable row level security;
drop policy if exists "Anyone can submit a wish" on public.wishes;
create policy "Anyone can submit a wish" on public.wishes
for insert to anon with check (
 char_length(message) between 2 and 500
 and (sender_name is null or char_length(sender_name) <= 40)
);
-- Không tạo policy SELECT cho anon: khách không thể đọc danh sách lời nhắn.
