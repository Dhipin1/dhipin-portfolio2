import Container from "@/components/ui/Container";
import SectionHeading from "@/components/ui/SectionHeading";
import Timeline from "@/components/ui/Timeline";
import { experience } from "@/content/experience";

export default function Experience() {
  const items = experience.map((e) => ({
    title: e.role,
    org: e.org,
    place: e.place,
    period: e.period,
    bullets: e.bullets,
  }));

  return (
    <section id="experience" className="bg-alt dark:bg-navy/30 border-y border-slate-200/60 dark:border-slate-800/70">
      <Container className="py-16 sm:py-20">
        <SectionHeading title="Experience" eyebrow="Internships" />
        <Timeline items={items} />
      </Container>
    </section>
  );
}
