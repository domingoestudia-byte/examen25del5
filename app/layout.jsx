import './globals.css'

export const metadata = {
  title: 'Plataforma de Cursos',
  description: 'Next.js + Supabase + Zustand',
}

export default function RootLayout({ children }) {
  return (
    <html lang="es">
      <body className="bg-zinc-100 text-zinc-900 antialiased">
        {children}
      </body>
    </html>
  )
}