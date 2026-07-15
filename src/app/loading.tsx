export default function Loading() {
  return (
    <div className="min-h-screen grid place-items-center">
      <div className="glass rounded-xl2 px-6 py-4">
        <div className="flex items-center gap-3">
          <span className="h-2.5 w-2.5 rounded-full bg-accent animate-pulse" />
          <p className="text-sm text-slate-600 dark:text-slate-300">Loadingâ€¦</p>
        </div>
      </div>
    </div>
  );
}
