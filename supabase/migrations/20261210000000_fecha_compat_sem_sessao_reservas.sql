-- Sem sessão, estas funções aceitavam qualquer p_user_id (modo de compatibilidade do login antigo; último uso
-- registrado em logs "Chamada sem sessão (compat.)": 14/10/2026). Desde o login pelo Supabase Auth todo uso traz
-- sessão: tirar o EXECUTE de anon fecha a porta para quem não entrou. Aplicada em 10/12/2026.
revoke execute on function public.cancel_reservation(uuid, uuid, text) from public, anon;
revoke execute on function public.reserve_number(uuid, uuid, text, text, text, text, text, date, jsonb) from public, anon;
revoke execute on function public.set_secretaria_counter(uuid, text, integer, integer) from public, anon;
revoke execute on function public.update_reservation(uuid, uuid, text, text, text, text, text, date, jsonb) from public, anon;
grant execute on function public.cancel_reservation(uuid, uuid, text) to authenticated, service_role;
grant execute on function public.reserve_number(uuid, uuid, text, text, text, text, text, date, jsonb) to authenticated, service_role;
grant execute on function public.set_secretaria_counter(uuid, text, integer, integer) to authenticated, service_role;
grant execute on function public.update_reservation(uuid, uuid, text, text, text, text, text, date, jsonb) to authenticated, service_role;
