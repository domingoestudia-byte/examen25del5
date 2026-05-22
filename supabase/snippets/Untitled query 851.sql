-- =====================================================
-- TABLA PERFILES
-- =====================================================

CREATE TABLE public.perfiles (
    id uuid PRIMARY KEY
        REFERENCES auth.users(id)
        ON DELETE CASCADE,

    nombre text,

    rol text NOT NULL
        CHECK (rol IN ('alumno', 'instructor', 'admin'))
);

-- =====================================================
-- TABLA CURSOS
-- =====================================================

CREATE TABLE public.cursos (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    instructor_id uuid NOT NULL
        REFERENCES public.perfiles(id)
        ON DELETE CASCADE,

    titulo text NOT NULL,

    publicado boolean NOT NULL DEFAULT false,

    created_at timestamptz DEFAULT now()
);

-- =====================================================
-- TABLA MATRICULAS
-- =====================================================

CREATE TABLE public.matriculas (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    alumno_id uuid NOT NULL
        REFERENCES public.perfiles(id)
        ON DELETE CASCADE,

    curso_id bigint NOT NULL
        REFERENCES public.cursos(id)
        ON DELETE CASCADE,

    completado boolean NOT NULL DEFAULT false,

    created_at timestamptz DEFAULT now(),

    UNIQUE (alumno_id, curso_id)
);

-- =====================================================
-- TABLA LECCIONES
-- =====================================================

CREATE TABLE public.lecciones (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    curso_id bigint NOT NULL
        REFERENCES public.cursos(id)
        ON DELETE CASCADE,

    titulo text NOT NULL,

    contenido text NOT NULL,

    created_at timestamptz DEFAULT now()
);

-- =====================================================
-- ACTIVAR RLS
-- =====================================================

ALTER TABLE public.perfiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.cursos ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.matriculas ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.lecciones ENABLE ROW LEVEL SECURITY;

-- =====================================================
-- POLICIES RLS
-- =====================================================

-- Cursos
CREATE POLICY "Ver cursos"
ON public.cursos
FOR SELECT
USING (
    publicado = true
    OR instructor_id = auth.uid()
    OR EXISTS (
        SELECT 1
        FROM public.perfiles p
        WHERE p.id = auth.uid()
        AND p.rol = 'admin'
    )
);

-- Crear cursos
CREATE POLICY "Crear cursos"
ON public.cursos
FOR INSERT
WITH CHECK (
    EXISTS (
        SELECT 1
        FROM public.perfiles p
        WHERE p.id = auth.uid()
        AND p.rol IN ('instructor', 'admin')
    )
);

-- Editar cursos
CREATE POLICY "Actualizar cursos"
ON public.cursos
FOR UPDATE
USING (
    instructor_id = auth.uid()
)
WITH CHECK (
    instructor_id = auth.uid()
);
