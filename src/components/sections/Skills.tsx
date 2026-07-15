import Container from "@/components/ui/Container";
import SectionHeading from "@/components/ui/SectionHeading";
import Card from "@/components/ui/Card";
import Badge from "@/components/ui/Badge";
import FadeIn from "@/components/ui/FadeIn";
import { skills } from "@/content/skills";

export default function Skills() {
  return (
    <section id="skills">
      <Container className="py-16 sm:py-20">
        <SectionHeading title="Skills" eyebrow="Core toolkit" description="Categorized skills optimized for readability and ATS parsing." />

        <div className="grid gap-6 md:grid-cols-2">
          {skills.map((s, i) => (
            <FadeIn key={s.category} delay={i * 0.05}>
              <Card className="p-6">
                <h3 className="font-display text-xl text-primary dark:text-white">{s.category}</h3>
                <div className="mt-4 flex flex-wrap gap-2">
                  {s.items.map((it) => <Badge key={it}>{it}</Badge>)}
                </div>
              </Card>
            </FadeIn>
          ))}
        </div>
      </Container>
    </section>
  );
}
