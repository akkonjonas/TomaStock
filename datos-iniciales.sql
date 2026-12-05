-- =========================================================
--  Faltas y Pedidos · datos que ya tenías cargados en Claude
--  Correr DESPUÉS de supabase.sql (SQL Editor → Run).
--  Trae: usuarios Agustina, Iván y Mauro con sus PIN, y las
--  sucursales La Falda y Buscapies con la pausa de 60 s.
--  "on conflict do nothing": si ya existen, no los pisa.
-- =========================================================
insert into public.fyp_docs (col, id, data) values
  ('usuarios', 'umx9ndk5q', '{"activo": true, "creado": 1796428886606, "nombre": "Agustina", "pin": "92a85171", "pinv": "1234", "rol": "rrhh", "sucursal": "*", "tomar": true}'::jsonb),
  ('usuarios', 'umx9nnukw', '{"activo": true, "creado": 1796429366672, "nombre": "Iván", "pin": "92a85171", "pinv": "1234", "rol": "toma", "sucursal": "La Falda", "tomar": true}'::jsonb),
  ('usuarios', 'umx9no6gw', '{"activo": true, "creado": 1796429382080, "nombre": "Mauro", "pin": "92a85171", "pinv": "1234", "rol": "toma", "sucursal": "Buscapies", "tomar": true}'::jsonb),
  ('ajustes', 'general', '{"pausaSeg": 60, "sucursales": ["La Falda", "Buscapies"]}'::jsonb)
on conflict (col, id) do nothing;
