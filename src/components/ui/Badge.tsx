import { cn } from "@/lib/utils";
export default function Badge({ children, className }: { children: React.ReactNode; className?: string }) {
  return (
    <span className={cn(
      "inline-flex items-center rounded-full border border-slate-200/70 dark:border-slate-700/70 px-3 py-1 text-xs text-slate-700 dark:text-slate-200 bg-white/40 dark:bg-slate-900/20",
      className
    )}>
      {children}
    </span>
  );
}
