-- 讓登入的使用者刪除「自己的」帳號；喜愛、購買記錄、設定會一起刪除
create or replace function public.delete_me() returns void
language sql security definer set search_path = '' as
$$ delete from auth.users where id = auth.uid() $$;
revoke all on function public.delete_me() from public, anon;
grant execute on function public.delete_me() to authenticated;
