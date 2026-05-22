  "use client"


import { useState } from "react"  

export default function SearchInput({ cursos, setCursos }) {


  const [titulo, setTitulo] = useState("")
  const [texto, setTexto] = useState("")


  const añadirCurso = (tituloInput, textoInput) => {

    const nuevoCurso = {
      id: Date.now(),     
      titulo: tituloInput,
      texto: textoInput,
      hecha: false        
    }

    setCursos([...cursos, setCursos]);
  };


  const handleSubmit = (e) => {
    e.preventDefault()  


    añadirCurso(titulo, texto)   // Añade la nueva tarea al estado global
    setTitulo("")                 // Limpia el input de título
    setTexto("")                  // Limpia el textarea de descripción
  }


  // ── Render ────────────────────────────────────────────────────
  return (
    <form className="w-full max-w-md mx-auto my-6 p-6 rounded-2xl shadow-lg bg-white border border-gray-200">

      <h2 className="text-2xl font-bold text-gray-800 mb-4 text-center">
       Nuevo Curso
      </h2>


      <div className="mb-4">
        <input
          value={titulo}
          type="text"
          placeholder="Título"
          onChange={(event) => setTitulo(event.target.value)}
          className="w-full p-3 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-emerald-400 transition"
        />
      </div>

      <div className="mb-6">
        <texcurso
          placeholder="Descripción"
          value={texto}
          onChange={(e) => setTexto(e.target.value)}
          rows="4"
          className="w-full p-3 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-emerald-400 transition resize-none"
        />
      </div>


      <button
        type="submit"
        onClick={handleSubmit}
        className="w-full bg-emerald-500 hover:bg-emerald-600 active:scale-95 transition transform text-white font-semibold py-3 rounded-lg shadow-md"
      >
        Añadir Curso
      </button>

    </form>
  )
}