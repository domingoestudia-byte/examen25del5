export default function CursoRow({ curso }) {
  return (
    <tr className="border-b border-zinc-100 hover:bg-zinc-50">
      <td className="px-6 py-4">
        {curso.id}
      </td>

      <td className="px-6 py-4 font-medium text-zinc-900">
        {curso.titulo}
      </td>

      <td className="px-6 py-4">
        <span
          className={`rounded-full px-3 py-1 text-xs font-medium ${
            curso.modalidad
              ? 'bg-emerald-100 text-emerald-700'
              : 'bg-amber-100 text-amber-700'
          }`}
        >
          {curso.modalidad ? 'online' : 'presencial'}
        </span>
 </td>
        
      <td className="px-6 py-4 font-medium text-zinc-900">
        {curso.horas}
      </td>
        
     
    </tr>
    
  )
}

// const [formData, setFormData] = useState({
//         titulo: "",
//         descripcion: "",
//     });
//     const agregarCurso = useCursosStore((state) => state.agregarCurso);

//     const handleChange = (e) => {
//         const { name, value } = e.target;

//         setFormData((prev) => ({
//             ...prev,
//             [name]: value,
//         }));
//     };

//     const handleSubmit = async (e) => {
//         e.preventDefault();

//         const nuevoCurso= {
//             titulo: formData.titulo,
//             descripcion: formData.descripcion,
//         };

//         // Insertar en Supabase
//         const { data, error } = await supabase
//             .from("cursos")
//             .insert([nuevoCurso])
//             .select()
//             .single();

//         if (error) {
//             console.error("Error al guardar en BD:", error);
//             return;
//         }

//         // Agregar al store local para mostrar inmediatamente
//         agregarCurso(data);

//         // Reset del formulario
//         setFormData({
//             titulo: "",
//             descripcion: "",
//         });
//     };

   