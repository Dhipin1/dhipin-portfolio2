import Link from "next/link";
import { cn } from "@/lib/utils";

type Variant = "primary" | "secondary" | "ghost";

export default function Button({
  href, children, variant = "primary", className, target,
}: {
  href: string;
  children: React.ReactNode;
  variant?: Variant;
  className?: string;
  target?: "_blank";
}) {
  const base =
    "inline-flex items-center justify-center rounded-full px-5 py-3 text-sm font-medium transition will-change-transform";

  const styles: Record<Variant, string> = {
    primary: "bg-accent text-white shadow-soft hover:shadow-glow hover:-translate-y-0.5",
    secondary: "bg-primary text-white/95 hover:-translate-y-0.5 hover:shadow-soft",
    ghost:
      "bg-transparent text-primary dark:text-white border border-slate-200/70 dark:border-slate-700/70 hover:bg-slate-900/5 dark:hover:bg-white/5",
  };

  return (
    <Link href={href} target={target} className={cn(base, styles[variant], className)}>
      {children}
    </Link>
  );
}
