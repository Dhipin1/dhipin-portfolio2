"use client";
import { useEffect } from "react";
import { cn } from "@/lib/utils";

export default function Toast({
  open, message, onClose, variant = "default",
}: { open: boolean; message: string; onClose: () => void; variant?: "default" | "success" | "error" }) {
  useEffect(() => {
    if (!open) return;
    const t = setTimeout(onClose, 2400);
    return () => clearTimeout(t);
  }, [open, onClose]);

  if (!open) return null;

  const v = {
    default: "border-slate-200/70 dark:border-slate-700/70",
    success: "border-emerald-200/70 dark:border-emerald-700/50",
    error: "border-rose-200/70 dark:border-rose-700/50",
  }[variant];

  return (
    <div className="fixed bottom-5 left-0 right-0 z-[80] flex justify-center px-4">
      <div className={cn("glass rounded-full px-4 py-3 text-sm text-slate-700 dark:text-slate-200 border", v)}>
        {message}
      </div>
    </div>
  );
}
