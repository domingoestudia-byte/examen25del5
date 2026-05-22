'use client'

import { useMemo, useState } from 'react'

import CursoRow from './CursoRow'
import SearchInput from './SearchInput'

export default function CursosTable() {
  const [busqueda, setBusqueda] = useState('')

  const cursos = [
    {
      id: 1,
      titulo: 'React Avanzado',
      publicado: true,
      horas: 16,
    },
    {
      id: 2,
      titulo: 'PostgreSQL con RLS',
      publicado: false,
       horas: 16,
    },
    {
      id: 3,
      titulo: 'Next.js Fullstack',
      publicado: true,
      horas: 16,
    },
  ]

  const cursosFiltrados = useMemo(() => {
    return cursos.filter((curso) =>
      curso.titulo
        .toLowerCase()
        .includes(busqueda.toLowerCase())
    )
  }, [busqueda])

  return (
    <div className="overflow-hidden rounded-3xl bg-white shadow-sm">
      <div className="flex flex-col gap-4 border-b border-zinc-200 p-6 md:flex-row md:items-center md:justify-between">
        <div>
          <h2 className="text-xl font-semibold text-zinc-900">
            Cursos
          </h2>

          <p className="text-sm text-zinc-500">
            Inserta nuevo curso.
          </p>
        </div>

         <article className="w-full max-w-md mx-auto my-6 p-6 rounded-2xl shadow-lg bg-white border border-gray-200 hover:shadow-xl transition duration-300">

            {/* Título */}
            <h2 className="text-2xl font-bold text-gray-800 mb-2 text-center">
                {cursos.titulo}
            </h2>

            {/* Contenido */}
            <p className="text-gray-600 text-center mb-6">
                {cursos.texto}
            </p>

            
        </article>
      </div>

      <div className="overflow-x-auto">
        <table className="w-full border-collapse">
          <thead>
            <tr className="border-b bg-zinc-100 text-left text-sm text-zinc-500">
              <th className="px-6 py-4 font-medium">
                ID
              </th>

              <th className="px-6 py-4 font-medium">
                Título
              </th>

              <th className="px-6 py-4 font-medium">
                Modalidad
              </th>

                <th className="px-6 py-4 font-medium">
              Horas
              </th>
      <th className="px-6 py-4 font-medium">
                 <button
                    onClick={() => setExiste(false)}
                    className="bg-red-500 hover:bg-red-600 active:scale-95 transition transform text-white font-semibold px-5 py-2 rounded-lg shadow-md"
                >
                    Eliminar
                </button>
              </th>
 
              
      
             
           
           </tr>
          </thead>

          <tbody>
            {cursosFiltrados.map((curso) => (
              <CursoRow
                key={curso.id}
                curso={curso}
              />
            ))}
          </tbody>
        </table>
      </div>
    </div>
  )
}