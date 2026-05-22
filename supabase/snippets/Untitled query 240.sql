WITH lecciones_seed (curso_titulo, titulo, contenido) AS (
  VALUES
    ('React desde cero', 'Introduccion a React', 'JSX, componentes y props'),
    ('React desde cero', 'Estado y hooks', 'useState y useEffect'),
    ('Next.js avanzado', 'App Router', 'Nueva estructura de Next.js'),
    ('Node.js API REST', 'API REST basica', 'Express + Node'),
    ('PostgreSQL con RLS', 'Row Level Security', 'Como proteger datos en PostgreSQL')
)
INSERT INTO public.lecciones (curso_id, titulo, contenido)
SELECT c.id, ls.titulo, ls.contenido
FROM lecciones_seed ls
JOIN public.cursos c
  ON c.titulo = ls.curso_titulo
WHERE NOT EXISTS (
  SELECT 1
  FROM public.lecciones l
  WHERE l.curso_id = c.id
    AND l.titulo = ls.titulo
);
