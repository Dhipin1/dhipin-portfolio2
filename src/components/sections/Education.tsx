import Container from "@/components/ui/Container";
import SectionHeading from "@/components/ui/SectionHeading";
import Timeline from "@/components/ui/Timeline";
import { education } from "@/content/education";

export default function Education() {
  return (
    <section id="education">
      <Container className="py-16 sm:py-20">
        <SectionHeading title="Education" eyebrow="Timeline" />
        <Timeline items={education} />
      </Container>
    </section>
  );
}
