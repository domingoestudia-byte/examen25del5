import { create } from 'zustand'
import { supabase } from '@/lib/supabase'

export const useCursosStore = create((set) => ({
  cursos: [],
  cargando: false,

  obtenerCursos: async () => {
    set({ cargando: true })

    const { data, error } = await supabase
      .from('cursos')
      .select('*')
      .order('id', { ascending: false })

    if (!error) {
      set({ cursos: data })
    }

    set({ cargando: false })
  },
}))
