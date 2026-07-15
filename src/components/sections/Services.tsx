import type { ElementType } from "react";
import { createElement } from "react";
import Container from "@/components/ui/Container";
import SectionHeading from "@/components/ui/SectionHeading";
import Card from "@/components/ui/Card";
import FadeIn from "@/components/ui/FadeIn";
import { services } from "@/content/services";
import {
  Brain,
  Sparkles,
  ScanEye,
  BarChart3,
  TrendingUp,
  Server,
  ShieldCheck,
} from "lucide-react";

const iconMap: Record<string, ElementType> = {
  Brain,
  Sparkles,
  ScanEye,
  BarChart3,
  TrendingUp,
  Server,
  ShieldCheck,
};

export default function Services() {
  return (
    <section
      id="services"
      className="bg-alt dark:bg-navy/30 border-y border-slate-200/60 dark:border-slate-800/70"
    >
      <Container className="py-16 sm:py-20">
        <SectionHeading
          title="Services"
          eyebrow="What I can deliver"
          description="Clear outcomes presented with premium glass UI."
        />

        <div className="grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
          {services.map((s, i) => {
            const Icon = iconMap[s.icon] ?? Sparkles;

            return (
              <FadeIn key={s.title} delay={i * 0.05}>
                <Card className="p-6 hover:-translate-y-1 transition will-change-transform">
                  <div className="flex items-center gap-3">
                    <div className="rounded-xl2 border border-slate-200/70 dark:border-slate-700/70 p-2 bg-white/40 dark:bg-slate-900/20">
                      {createElement(Icon, {
                        className: "h-5 w-5 text-accent",
                      })}
                    </div>
                    <h3 className="font-display text-xl text-primary dark:text-white">
                      {s.title}
                    </h3>
                  </div>

                  <ul className="mt-4 list-disc pl-5 text-slate-600 dark:text-slate-300 space-y-2">
                    {s.points.map((p) => (
                      <li key={p}>{p}</li>
                    ))}
                  </ul>
                </Card>
              </FadeIn>
            );
          })}
        </div>
      </Container>
    </section>
  );
}