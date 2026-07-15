"use client";
import { cn } from "@/lib/utils";

export default function FilterTabs<T extends string>({
  tabs, active, onChange,
}: { tabs: (T | "All")[]; active: T | "All"; onChange: (t: T | "All") => void }) {
  return (
    <div className="flex flex-wrap gap-2">
      {tabs.map((t) => {
        const isActive = t === active;
        return (
          <button
            key={t}
            onClick={() => onChange(t)}
            className={cn(
              "rounded-full px-4 py-2 text-sm border transition",
              isActive
                ? "bg-accent text-white border-accent shadow-glow"
                : "bg-white/40 dark:bg-slate-900/20 text-slate-700 dark:text-slate-200 border-slate-200/70 dark:border-slate-700/70 hover:-translate-y-0.5"
            )}
            aria-pressed={isActive}
          >
            {t}
          </button>
        );
      })}
    </div>
  );
}
