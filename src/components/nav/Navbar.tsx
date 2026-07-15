"use client";

import { useEffect, useState } from "react";
import { useTheme } from "next-themes";
import { Moon, Sun } from "lucide-react";
import Container from "@/components/ui/Container";
import MobileMenu from "./MobileMenu";
import { profile } from "@/content/profile";
import { useScrollSpy } from "@/lib/useScrollSpy";
import { cn } from "@/lib/utils";

const links = [
  { label: "Home", href: "#home" },
  { label: "About", href: "#about" },
  { label: "Education", href: "#education" },
  { label: "Experience", href: "#experience" },
  { label: "Skills", href: "#skills" },
  { label: "Services", href: "#services" },
  { label: "Projects", href: "#projects" },
  { label: "GitHub", href: "#github" },
  { label: "Contact", href: "#contact" },
];

export default function Navbar() {
  const { theme, setTheme } = useTheme();
  const [mounted, setMounted] = useState(false);
  useEffect(() => setMounted(true), []);

  const sectionIds = ["home","about","education","experience","skills","services","projects","github","contact"];
  const activeId = useScrollSpy(sectionIds);

  return (
    <header className="sticky top-0 z-40 border-b border-slate-200/60 dark:border-slate-800/70 bg-white/70 dark:bg-slate-950/30 backdrop-blur-xl">
      <Container className="flex h-[72px] items-center justify-between">
        <a href="#home" className="flex items-center gap-2">
          <span className="inline-flex h-9 w-9 items-center justify-center rounded-full bg-primary text-white font-semibold">
            {profile.initials}
          </span>
          <span className="hidden sm:block font-display text-primary dark:text-white">
            {profile.name}
          </span>
        </a>

        <nav className="hidden md:flex items-center gap-6">
          {links.map((l) => {
            const id = l.href.replace("#", "");
            const active = id === activeId;
            return (
              <a
                key={l.href}
                href={l.href}
                className={cn(
                  "text-sm transition",
                  active
                    ? "text-primary dark:text-white"
                    : "text-slate-600 dark:text-slate-300 hover:text-primary dark:hover:text-white"
                )}
                aria-current={active ? "page" : undefined}
              >
                {l.label}
              </a>
            );
          })}
        </nav>

        <div className="flex items-center gap-2">
          <button
            className="rounded-full border border-slate-200/70 dark:border-slate-700/70 p-2 hover:shadow-soft transition"
            onClick={() => setTheme(theme === "dark" ? "light" : "dark")}
            aria-label="Toggle dark mode"
          >
            {mounted && theme === "dark" ? <Sun className="h-5 w-5" /> : <Moon className="h-5 w-5" />}
          </button>

          <a href="#contact" className="hidden md:inline-flex rounded-full bg-accent px-4 py-2 text-sm font-medium text-white hover:shadow-glow transition">
            Get in Touch
          </a>

          <MobileMenu />
        </div>
      </Container>
    </header>
  );
}
