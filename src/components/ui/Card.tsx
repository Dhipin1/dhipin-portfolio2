import { cn } from "@/lib/utils";
export default function Card({ className, children }: { className?: string; children: React.ReactNode }) {
  return <div className={cn("glass rounded-xl2", className)}>{children}</div>;
}
