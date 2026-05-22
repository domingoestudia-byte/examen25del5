import CursosTable from './components/CursosTable'
import Header from './components/Header'


export default function HomePage() {
  return (
    <main className="min-h-screen bg-zinc-100 px-4 py-8 md:p-10">
      <div className="mx-auto max-w-7xl space-y-6">
        <Header />

       <CursosTable />
      </div>
    </main>
  )
}