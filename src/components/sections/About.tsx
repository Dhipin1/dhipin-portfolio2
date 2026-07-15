import Container from "@/components/ui/Container";
import SectionHeading from "@/components/ui/SectionHeading";
import Card from "@/components/ui/Card";
import FadeIn from "@/components/ui/FadeIn";

export default function About() {
  return (
    <section id="about" className="bg-alt dark:bg-navy/30 border-y border-slate-200/60 dark:border-slate-800/70">
      <Container className="py-16 sm:py-20">
        <SectionHeading
          eyebrow="Overview"
          title="About Me"
          description="Professional summary optimized for recruiters and ATS parsing."
        />

        <div className="grid gap-6 lg:grid-cols-3">
          {[
            {
              title: "Professional Introduction",
              text: "Iâ€™m an AI/ML engineer focused on building reliable ML systems and modern AI applications with strong foundations in data, modeling, and deployment.",
            },
            {
              title: "Career Objective",
              text: "Seeking an AI/ML Engineer role where I can contribute to production-grade ML/LLM solutions and grow through challenging real-world problems.",
            },
            {
              title: "Current Focus",
              text: "LLMs, Retrieval-Augmented Generation, explainability (SHAP / Grad-CAM), vector search, and FastAPI-based inference systems.",
            },
          ].map((c, i) => (
            <FadeIn key={c.title} delay={i * 0.06}>
              <Card className="p-6">
                <h3 className="font-display text-xl text-primary dark:text-white">{c.title}</h3>
                <p className="mt-3 text-slate-600 dark:text-slate-300 leading-relaxed">{c.text}</p>
              </Card>
            </FadeIn>
          ))}
        </div>

        <div className="mt-6 grid gap-6 lg:grid-cols-2">
          <FadeIn delay={0.02}>
            <Card className="p-6">
              <h3 className="font-display text-xl text-primary dark:text-white">Passion Areas</h3>
              <ul className="mt-3 list-disc pl-5 text-slate-600 dark:text-slate-300 space-y-2">
                <li>Interest in LLMs for automation and knowledge interfaces</li>
                <li>RAG pipelines for trustworthy, source-grounded responses</li>
                <li>Explainable AI for transparent, human-auditable decisions</li>
                <li>Computer vision solutions with robust evaluation</li>
              </ul>
            </Card>
          </FadeIn>

          <FadeIn delay={0.08}>
            <Card className="p-6">
              <h3 className="font-display text-xl text-primary dark:text-white">Mission</h3>
              <p className="mt-3 text-slate-600 dark:text-slate-300 leading-relaxed">
                Solve real-world problems using AI with a balance of innovation and engineering rigor:
                clean data practices, measurable evaluation, explainability, and reliable deployment.
              </p>
            </Card>
          </FadeIn>
        </div>
      </Container>
    </section>
  );
}
