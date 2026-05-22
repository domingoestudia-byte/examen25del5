WITH matriculas_seed (alumno_id, curso_titulo, completado) AS (
  VALUES
    ('44444444-4444-4444-4444-444444444444'::uuid, 'React desde cero', false),
    ('44444444-4444-4444-4444-444444444444'::uuid, 'Node.js API REST', true),
    ('55555555-5555-5555-5555-555555555555'::uuid, 'React desde cero', true),
    ('55555555-5555-5555-5555-555555555555'::uuid, 'PostgreSQL con RLS', false),
    ('66666666-6666-6666-6666-666666666666'::uuid, 'Next.js avanzado', false)
)
INSERT INTO public.matriculas (alumno_id, curso_id, completado)
SELECT ms.alumno_id, c.id, ms.completado
FROM matriculas_seed ms
JOIN public.perfiles p
  ON p.id = ms.alumno_id
  AND p.rol = 'alumno'
JOIN public.cursos c
  ON c.titulo = ms.curso_titulo
ON CONFLICT (alumno_id, curso_id) DO UPDATE
SET completado = EXCLUDED.completado;
