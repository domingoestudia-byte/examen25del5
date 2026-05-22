CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA extensions;

INSERT INTO auth.users (
  id,
  instance_id,
  aud,
  role,
  email,
  encrypted_password,
  email_confirmed_at,
  raw_app_meta_data,
  raw_user_meta_data,
  created_at,
  updated_at
)
VALUES
  (
    '11111111-1111-1111-1111-111111111111',
    '00000000-0000-0000-0000-000000000000',
    'authenticated',
    'authenticated',
    'admin.demo@example.com',
    extensions.crypt('demo123456', extensions.gen_salt('bf')),
    now(),
    '{"provider":"email","providers":["email"]}',
    '{"nombre":"Admin General"}',
    now(),
    now()
  ),
  (
    '22222222-2222-2222-2222-222222222222',
    '00000000-0000-0000-0000-000000000000',
    'authenticated',
    'authenticated',
    'react.demo@example.com',
    extensions.crypt('demo123456', extensions.gen_salt('bf')),
    now(),
    '{"provider":"email","providers":["email"]}',
    '{"nombre":"Profesor React"}',
    now(),
    now()
  ),
  (
    '33333333-3333-3333-3333-333333333333',
    '00000000-0000-0000-0000-000000000000',
    'authenticated',
    'authenticated',
    'node.demo@example.com',
    extensions.crypt('demo123456', extensions.gen_salt('bf')),
    now(),
    '{"provider":"email","providers":["email"]}',
    '{"nombre":"Profesor Node"}',
    now(),
    now()
  ),
  (
    '44444444-4444-4444-4444-444444444444',
    '00000000-0000-0000-0000-000000000000',
    'authenticated',
    'authenticated',
    'juan.demo@example.com',
    extensions.crypt('demo123456', extensions.gen_salt('bf')),
    now(),
    '{"provider":"email","providers":["email"]}',
    '{"nombre":"Alumno Juan"}',
    now(),
    now()
  ),
  (
    '55555555-5555-5555-5555-555555555555',
    '00000000-0000-0000-0000-000000000000',
    'authenticated',
    'authenticated',
    'ana.demo@example.com',
    extensions.crypt('demo123456', extensions.gen_salt('bf')),
    now(),
    '{"provider":"email","providers":["email"]}',
    '{"nombre":"Alumno Ana"}',
    now(),
    now()
  ),
  (
    '66666666-6666-6666-6666-666666666666',
    '00000000-0000-0000-0000-000000000000',
    'authenticated',
    'authenticated',
    'luis.demo@example.com',
    extensions.crypt('demo123456', extensions.gen_salt('bf')),
    now(),
    '{"provider":"email","providers":["email"]}',
    '{"nombre":"Alumno Luis"}',
    now(),
    now()
  )
ON CONFLICT (id) DO NOTHING;

INSERT INTO public.perfiles (id, nombre, rol)
VALUES
  ('11111111-1111-1111-1111-111111111111', 'Admin General', 'admin'),
  ('22222222-2222-2222-2222-222222222222', 'Profesor React', 'instructor'),
  ('33333333-3333-3333-3333-333333333333', 'Profesor Node', 'instructor'),
  ('44444444-4444-4444-4444-444444444444', 'Alumno Juan', 'alumno'),
  ('55555555-5555-5555-5555-555555555555', 'Alumno Ana', 'alumno'),
  ('66666666-6666-6666-6666-666666666666', 'Alumno Luis', 'alumno')
ON CONFLICT (id) DO UPDATE
SET
  nombre = EXCLUDED.nombre,
  rol = EXCLUDED.rol;
