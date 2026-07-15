import Container from "@/components/ui/Container";
import { profile } from "@/content/profile";
import GithubIcon from "@/components/icons/GithubIcon";
import LinkedInIcon from "@/components/icons/LinkedInIcon";
import { ArrowUp, Mail } from "lucide-react";

export default function Footer() {
  return (
    <footer className="border-t border-slate-200/60 dark:border-slate-800/70 bg-white/60 dark:bg-slate-950/30 backdrop-blur">
      <Container className="py-10">
        <div className="flex flex-col gap-6 sm:flex-row sm:items-center sm:justify-between">
          <div>
            <p className="font-display text-lg text-primary dark:text-white">
              {profile.name}
            </p>
            <p className="text-sm text-slate-600 dark:text-slate-300">
              AI/ML Engineer
            </p>
            <p className="mt-2 text-xs text-slate-500 dark:text-slate-400">
              © 2026 {profile.name}. All Rights Reserved.
            </p>
          </div>

          <div className="flex items-center gap-3">
            <a
              className="rounded-full border border-slate-200/70 dark:border-slate-700/70 p-2 hover:shadow-soft transition"
              href={profile.links.github}
              target="_blank"
              rel="noreferrer"
              aria-label="GitHub"
            >
              <GithubIcon className="h-5 w-5" />
            </a>

            <a
              className="rounded-full border border-slate-200/70 dark:border-slate-700/70 p-2 hover:shadow-soft transition"
              href={profile.links.linkedin}
              target="_blank"
              rel="noreferrer"
              aria-label="LinkedIn"
            >
              <LinkedInIcon className="h-5 w-5" />
            </a>

            <a
              className="rounded-full border border-slate-200/70 dark:border-slate-700/70 p-2 hover:shadow-soft transition"
              href={`mailto:${profile.email}`}
              aria-label="Email"
            >
              <Mail className="h-5 w-5" />
            </a>

            <a
              className="rounded-full bg-accent text-white p-2 hover:shadow-glow transition"
              href="#home"
              aria-label="Back to top"
            >
              <ArrowUp className="h-5 w-5" />
            </a>
          </div>
        </div>
      </Container>
    </footer>
  );
}