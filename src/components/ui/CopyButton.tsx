"use client";
import { useCallback } from "react";

export default function CopyButton({ value, onCopied, children }: { value: string; onCopied: () => void; children: React.ReactNode }) {
  const copy = useCallback(async () => {
    await navigator.clipboard.writeText(value);
    onCopied();
  }, [value, onCopied]);

  return (
    <button
      type="button"
      onClick={copy}
      className="rounded-full border border-slate-200/70 dark:border-slate-700/70 px-4 py-2 text-sm text-slate-700 dark:text-slate-200 hover:shadow-soft transition"
    >
      {children}
    </button>
  );
}
