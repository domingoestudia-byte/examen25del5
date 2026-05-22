WITH cursos_seed (instructor_id, titulo, publicado) AS (
  VALUES
    ('22222222-2222-2222-2222-222222222222'::uuid, 'React desde cero', true),
    ('22222222-2222-2222-2222-222222222222'::uuid, 'Next.js avanzado', false),
    ('33333333-3333-3333-3333-333333333333'::uuid, 'Node.js API REST', true),
    ('33333333-3333-3333-3333-333333333333'::uuid, 'PostgreSQL con RLS', true)
)
INSERT INTO public.cursos (instructor_id, titulo, publicado)
SELECT instructor_id, titulo, publicado
FROM cursos_seed
WHERE EXISTS (
  SELECT 1
  FROM public.perfiles p
  WHERE p.id = cursos_seed.instructor_id
    AND p.rol IN ('instructor', 'admin')
)
AND NOT EXISTS (
  SELECT 1
  FROM public.cursos c
  WHERE c.instructor_id = cursos_seed.instructor_id
    AND c.titulo = cursos_seed.titulo
);
