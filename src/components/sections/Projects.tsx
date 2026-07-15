"use client";

import { useMemo, useState } from "react";
import Container from "@/components/ui/Container";
import SectionHeading from "@/components/ui/SectionHeading";
import Card from "@/components/ui/Card";
import Badge from "@/components/ui/Badge";
import Button from "@/components/ui/Button";
import FilterTabs from "@/components/ui/FilterTabs";
import FadeIn from "@/components/ui/FadeIn";
import { projectTags, projects, type ProjectTag } from "@/content/projects";
import GithubIcon from "@/components/icons/GithubIcon";

export default function Projects() {
  const [active, setActive] = useState<ProjectTag | "All">("All");

  const filtered = useMemo(() => {
    if (active === "All") return projects;
    return projects.filter((p) => p.tags.includes(active));
  }, [active]);

  return (
    <section id="projects">
      <Container className="py-16 sm:py-20">
        <SectionHeading
          title="Featured Projects"
          eyebrow="Portfolio"
          description="Filtering + premium cards + GitHub links."
        />

        <div className="flex items-center justify-between flex-wrap gap-3 mb-8">
          <FilterTabs<ProjectTag>
            tabs={["All", ...projectTags]}
            active={active}
            onChange={setActive}
          />

          <a
            href="https://github.com/Dhipin1"
            target="_blank"
            rel="noreferrer"
            className="text-sm text-accent hover:underline inline-flex items-center gap-2"
          >
            <GithubIcon className="h-4 w-4" /> View GitHub Profile
          </a>
        </div>

        <div className="grid gap-6 lg:grid-cols-2">
          {filtered.map((p, i) => (
            <FadeIn key={p.title} delay={i * 0.06}>
              <Card className="p-6 hover:-translate-y-1 transition will-change-transform">
                <div className="flex items-start justify-between gap-4">
                  <h3 className="font-display text-xl text-primary dark:text-white">
                    {p.title}
                  </h3>
                  <Button
                    href={p.github}
                    target="_blank"
                    variant="ghost"
                    className="px-4 py-2"
                  >
                    GitHub
                  </Button>
                </div>

                <p className="mt-3 text-slate-600 dark:text-slate-300 leading-relaxed">
                  {p.description}
                </p>

                <div className="mt-4 flex flex-wrap gap-2">
                  {p.tags.map((t) => (
                    <Badge key={t} className="border-accent/30">
                      {t}
                    </Badge>
                  ))}
                </div>

                <div className="mt-4 flex flex-wrap gap-2">
                  {p.tech.map((t) => (
                    <Badge key={t}>{t}</Badge>
                  ))}
                </div>
              </Card>
            </FadeIn>
          ))}
        </div>
      </Container>
    </section>
  );
}