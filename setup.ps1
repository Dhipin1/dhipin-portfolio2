$ErrorActionPreference = "Stop"

function WriteFile([string]$path, [string]$content) {
  $full = Join-Path $PSScriptRoot $path
  $dir = Split-Path $full -Parent
  if ($dir -and !(Test-Path $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
  Set-Content -Path $full -Value $content -Encoding UTF8
}

function EnsureDir([string]$path) {
  $full = Join-Path $PSScriptRoot $path
  if (!(Test-Path $full)) { New-Item -ItemType Directory -Force -Path $full | Out-Null }
}

# Ensure directories
EnsureDir "public/images"
EnsureDir "public/resume"
EnsureDir "src/app/api/contact"
EnsureDir "src/components/nav"
EnsureDir "src/components/sections"
EnsureDir "src/components/ui"
EnsureDir "src/content"
EnsureDir "src/lib"

# -----------------------------
# Root env (placeholder values)
# -----------------------------
WriteFile ".env.local" @'
NEXT_PUBLIC_SITE_URL=http://localhost:3000

# Resend (email sending)
RESEND_API_KEY=your_resend_api_key
CONTACT_TO_EMAIL=dhipinsubhash2000@gmail.com
CONTACT_FROM_EMAIL=onboarding@resend.dev

# GitHub token (recommended to avoid rate limits)
GITHUB_TOKEN=your_github_token
'@

# -----------------------------
# Tailwind config
# -----------------------------
WriteFile "tailwind.config.ts" @'
import type { Config } from "tailwindcss";

export default {
  darkMode: ["class"],
  content: ["./src/**/*.{js,ts,jsx,tsx,mdx}"],
  theme: {
    extend: {
      colors: {
        primary: "#0A2540",
        secondary: "#1E3A8A",
        accent: "#3B82F6",
        alt: "#F8FAFC",
        navy: "#0F172A",
      },
      fontFamily: {
        sans: ["var(--font-inter)", "Inter", "system-ui", "sans-serif"],
        display: ["var(--font-space)", "Space Grotesk", "system-ui", "sans-serif"],
      },
      boxShadow: {
        soft: "0 10px 30px rgba(2, 6, 23, 0.08)",
        glow: "0 0 0 6px rgba(59, 130, 246, 0.12)",
      },
      borderRadius: { xl2: "1.25rem" },
    },
  },
  plugins: [],
} satisfies Config;
'@

# -----------------------------
# next.config.ts (safe defaults)
# -----------------------------
WriteFile "next.config.ts" @'
import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  images: { formats: ["image/avif", "image/webp"] },
};

export default nextConfig;
'@

# -----------------------------
# Globals CSS (includes scroll offset + mesh animation)
# -----------------------------
WriteFile "src/app/globals.css" @'
@tailwind base;
@tailwind components;
@tailwind utilities;

:root{
  --bg: 255 255 255;
  --fg: 2 6 23;
  --muted: 100 116 139;
  --border: 226 232 240;
  --navH: 72px;
}

.dark{
  --bg: 15 23 42;
  --fg: 226 232 240;
  --muted: 148 163 184;
  --border: 51 65 85;
}

html { scroll-behavior: smooth; scroll-padding-top: var(--navH); }
section { scroll-margin-top: var(--navH); }

body{
  color: rgb(var(--fg));
  background: rgb(var(--bg));
  text-rendering: optimizeLegibility;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
}

::selection{ background: rgba(59,130,246,0.25); }

.glass{
  background: rgba(255,255,255,0.6);
  border: 1px solid rgba(226,232,240,0.7);
  box-shadow: 0 10px 30px rgba(2, 6, 23, 0.08);
  backdrop-filter: blur(14px);
}
.dark .glass{
  background: rgba(2,6,23,0.45);
  border: 1px solid rgba(51,65,85,0.65);
  box-shadow: 0 12px 40px rgba(0,0,0,0.35);
}

:focus-visible{ outline: 2px solid #3B82F6; outline-offset: 3px; }

@keyframes shimmer {
  0% { background-position: 0% 50% }
  100% { background-position: 100% 50% }
}

@keyframes meshMove {
  0%   { transform: translate3d(0, 0, 0) scale(1); }
  50%  { transform: translate3d(2%, -3%, 0) scale(1.03); }
  100% { transform: translate3d(-2%, 2%, 0) scale(1.01); }
}

.mesh{
  position: absolute;
  inset: -40% -20% auto -20%;
  height: 90vh;
  pointer-events: none;
  background:
    radial-gradient(40% 40% at 20% 20%, rgba(59,130,246,0.25), transparent 60%),
    radial-gradient(40% 40% at 80% 30%, rgba(30,58,138,0.22), transparent 60%),
    radial-gradient(40% 40% at 50% 70%, rgba(10,37,64,0.18), transparent 60%);
  filter: blur(20px);
  transform: translateZ(0);
  animation: meshMove 14s ease-in-out infinite alternate;
}

.mesh::after{
  content:"";
  position:absolute;
  inset:0;
  background: linear-gradient(90deg, rgba(59,130,246,0.14), rgba(30,58,138,0.08), rgba(59,130,246,0.14));
  background-size: 200% 200%;
  animation: shimmer 12s ease infinite;
  mix-blend-mode: multiply;
  opacity: 0.7;
}

.dark .mesh{ opacity: 0.85; }
'@

# -----------------------------
# lib
# -----------------------------
WriteFile "src/lib/utils.ts" @'
import { clsx, type ClassValue } from "clsx";
import { twMerge } from "tailwind-merge";
export function cn(...inputs: ClassValue[]) { return twMerge(clsx(inputs)); }
'@

WriteFile "src/lib/seo.ts" @'
const siteUrl =
  process.env.NEXT_PUBLIC_SITE_URL?.replace(/\/$/, "") || "http://localhost:3000";

export const siteConfig = {
  name: "Dhipin Subhash",
  title: "Dhipin Subhash — AI/ML Engineer",
  description:
    "AI/ML Engineer portfolio focused on LLMs, RAG, Computer Vision, Explainable AI, FastAPI, and modern AI application development.",
  url: siteUrl,
  locale: "en_IN",
};
'@

WriteFile "src/lib/motion.ts" @'
export const motionPresets = {
  fadeUp: { hidden: { opacity: 0, y: 14 }, show: { opacity: 1, y: 0 } },
  fade: { hidden: { opacity: 0 }, show: { opacity: 1 } },
  transition: {
    soft: { duration: 0.6, ease: [0.2, 0.8, 0.2, 1] },
    fast: { duration: 0.35, ease: [0.2, 0.8, 0.2, 1] },
  },
};
'@

WriteFile "src/lib/useScrollSpy.ts" @'
"use client";
import { useEffect, useState } from "react";

export function useScrollSpy(sectionIds: string[]) {
  const [activeId, setActiveId] = useState<string>(sectionIds[0] ?? "home");

  useEffect(() => {
    const els = sectionIds.map((id) => document.getElementById(id)).filter(Boolean) as HTMLElement[];
    if (!els.length) return;

    const obs = new IntersectionObserver(
      (entries) => {
        const visible = entries
          .filter((e) => e.isIntersecting)
          .sort((a, b) => (b.intersectionRatio ?? 0) - (a.intersectionRatio ?? 0))[0];
        if (visible?.target?.id) setActiveId(visible.target.id);
      },
      { threshold: [0.12, 0.2, 0.35, 0.5, 0.65], rootMargin: "-20% 0px -70% 0px" }
    );

    els.forEach((el) => obs.observe(el));
    return () => obs.disconnect();
  }, [sectionIds]);

  return activeId;
}
'@

# -----------------------------
# content (ATS-friendly)
# -----------------------------
WriteFile "src/content/profile.ts" @'
export const profile = {
  name: "Dhipin Subhash",
  initials: "DS",
  location: "Pathanamthitta, Kerala, India",
  email: "dhipinsubhash2000@gmail.com",
  phone: "+91 6235888910",
  photoSrc: "/images/placeholder-avatar.svg", // change to "/images/profile.jpg" after you add it
  headlineRotating: [
    "AI/ML Engineer",
    "RAG Developer",
    "LLM Engineer",
    "Computer Vision Engineer",
    "Data Scientist",
  ],
  bio: `I'm Dhipin, an AI/ML enthusiast and recent MSc AI graduate from Cochin University of Science and Technology (CUSAT). I enjoy working at the intersection of machine learning and real-world impact—building things like RAG pipelines, LLM-powered applications, and explainable AI systems that make model decisions more transparent.

I'm passionate about continuous learning and currently looking for opportunities to grow as an AI/ML Engineer, applying my skills in Python, deep learning, and data science to solve meaningful problems.`,
  links: {
    github: "https://github.com/Dhipin1",
    linkedin: "https://www.linkedin.com/in/dhipin-subhash-0008b1255",
    resumeDrive:
      "https://drive.google.com/file/d/13R8cs5muq3tvThAIYVjj-knK9-VJb3_6/view?usp=sharing",
  },
};
'@

WriteFile "src/content/education.ts" @'
export const education = [
  {
    title: "MSc Artificial Intelligence",
    org: "Cochin University of Science and Technology (CUSAT)",
    place: "Ernakulam, Kerala",
    period: "2024–2026",
  },
  {
    title: "BSc Cyber Forensics",
    org: "School of Technology and Applied Science (STAS)",
    place: "Pathanamthitta, Kerala",
    period: "2020–2023",
  },
];
'@

WriteFile "src/content/experience.ts" @'
export const experience = [
  {
    role: "Artificial Intelligence & Machine Learning Intern",
    org: "Edunet Foundation",
    place: "Bengaluru",
    period: "May 2025 – Jun 2025",
    bullets: [
      "Data collection",
      "Data cleaning",
      "Exploratory Data Analysis",
      "Feature Engineering",
      "Improved ML model quality using statistical analysis",
    ],
  },
  {
    role: "Machine Learning Engineer Intern",
    org: "International Virtual Assistance Pvt. Ltd.",
    place: "Trivandrum",
    period: "Dec 2025 – Apr 2026",
    bullets: [
      "Automated Python data pipelines",
      "Delivered three analysis-ready datasets",
      "Model evaluation",
      "Statistical validation",
      "Improved reliability and accuracy",
    ],
  },
];
'@

WriteFile "src/content/skills.ts" @'
export const skills = [
  { category: "Programming Languages", items: ["Python", "SQL", "Bash"] },
  {
    category: "AI / ML",
    items: [
      "Machine Learning",
      "Deep Learning",
      "NLP",
      "Large Language Models",
      "Retrieval-Augmented Generation",
      "Computer Vision",
      "Prompt Engineering",
      "Embeddings",
      "Vector Search",
      "Feature Engineering",
      "EDA",
      "Statistical Modeling",
      "Explainable AI",
    ],
  },
  { category: "Frameworks", items: ["TensorFlow", "PyTorch", "Scikit-learn", "CNN", "Hugging Face", "Ollama", "FAISS"] },
  { category: "Deployment", items: ["FastAPI", "REST APIs", "Docker"] },
  { category: "Databases", items: ["MySQL", "MongoDB"] },
  { category: "Visualization", items: ["Power BI", "Tableau", "Matplotlib", "Seaborn"] },
  { category: "MLOps", items: ["MLflow", "CI/CD", "Model Versioning"] },
  { category: "Tools", items: ["Git", "GitHub", "Jupyter Notebook"] },
];
'@

WriteFile "src/content/services.ts" @'
export const services = [
  { title: "AI/ML Model Development", points: ["Classification", "Regression", "Prediction", "Deep Learning"], icon: "Brain" },
  { title: "LLM & RAG Development", points: ["Local LLMs", "Ollama", "Vector Databases", "Semantic Search", "Knowledge Assistants"], icon: "Sparkles" },
  { title: "Computer Vision Solutions", points: ["CNN", "Image Classification", "Disease Detection", "Grad-CAM Explainability"], icon: "ScanEye" },
  { title: "Data Analysis & Visualization", points: ["EDA", "Dashboards", "Power BI", "Plotly"], icon: "BarChart3" },
  { title: "Predictive Analytics", points: ["Fraud Detection", "Churn Prediction", "Forecasting"], icon: "TrendingUp" },
  { title: "FastAPI Development", points: ["REST APIs", "ML Model Deployment", "Inference APIs"], icon: "Server" },
  { title: "Explainable AI", points: ["SHAP", "Grad-CAM", "Transparent AI"], icon: "ShieldCheck" },
] as const;
'@

WriteFile "src/content/projects.ts" @'
export type ProjectTag =
  | "RAG"
  | "LLM"
  | "Computer Vision"
  | "Machine Learning"
  | "Explainable AI"
  | "FastAPI";

export const projectTags: ProjectTag[] = [
  "RAG",
  "LLM",
  "Computer Vision",
  "Machine Learning",
  "Explainable AI",
  "FastAPI",
];

export const projects = [
  {
    title: "Intelligent Document Question-Answering Chatbot (RAG)",
    description:
      "Built a Retrieval-Augmented Generation (RAG) chatbot using a locally deployed LLM via Ollama, with FAISS and vector embeddings for semantic search. Included a FastAPI-based REST API for document indexing and low-latency question answering.",
    tech: ["Python", "Ollama", "FAISS", "LLM", "FastAPI"],
    tags: ["RAG", "LLM", "FastAPI"] as ProjectTag[],
    github: "https://github.com/Dhipin1/intelligent-doc-qa-rag-app",
  },
  {
    title: "Explainable Multi-Crop Disease Diagnosis",
    description:
      "Combined CNN models (MobileNet and DINOv3) with a locally deployed LLM and Retrieval-Augmented Generation for multi-crop disease diagnosis. Implemented Grad-CAM explainability for transparent predictions.",
    tech: ["Python", "CNN", "MobileNet", "DINOv3", "Ollama", "RAG", "Grad-CAM"],
    tags: ["Computer Vision", "RAG", "LLM", "Explainable AI"] as ProjectTag[],
    github: "https://github.com/Dhipin1/PhyllAi",
  },
  {
    title: "Customer Churn Prediction & Business Intelligence Platform",
    description:
      "Developed a CatBoost-based customer churn prediction model with SHAP explainability. Built a FastAPI-powered BI dashboard using Plotly for churn driver analysis and visualization.",
    tech: ["Python", "CatBoost", "SHAP", "FastAPI", "Plotly"],
    tags: ["Machine Learning", "Explainable AI", "FastAPI"] as ProjectTag[],
    github: "https://github.com/Dhipin1/customer-churn-bi-platform",
  },
  {
    title: "E-Commerce Fraud Detection using Machine Learning",
    description:
      "Built fraud detection classification models using Decision Tree and SVM with SMOTE to handle imbalanced datasets. Developed a Python Tkinter application for real-time fraud prediction.",
    tech: ["Python", "Scikit-learn", "Decision Tree", "SVM", "SMOTE", "Tkinter"],
    tags: ["Machine Learning"] as ProjectTag[],
    github: "https://github.com/Dhipin1/ecommerce-fraud-detection-gui",
  },
] as const;
'@

WriteFile "src/content/socials.ts" @'
import { profile } from "./profile";

export const socials = [
  { label: "GitHub", href: profile.links.github },
  { label: "LinkedIn", href: profile.links.linkedin },
  { label: "Email", href: `mailto:${profile.email}` },
] as const;
'@

# -----------------------------
# Theme provider
# -----------------------------
WriteFile "src/components/ThemeProvider.tsx" @'
"use client";
import * as React from "react";
import { ThemeProvider as NextThemesProvider } from "next-themes";

export default function ThemeProvider({ children }: { children: React.ReactNode }) {
  return (
    <NextThemesProvider attribute="class" defaultTheme="system" enableSystem>
      {children}
    </NextThemesProvider>
  );
}
'@

# -----------------------------
# App layout / page / SEO routes
# -----------------------------
WriteFile "src/app/layout.tsx" @'
import type { Metadata } from "next";
import "./globals.css";
import ThemeProvider from "@/components/ThemeProvider";
import { siteConfig } from "@/lib/seo";
import { Inter, Space_Grotesk } from "next/font/google";

const inter = Inter({ subsets: ["latin"], variable: "--font-inter", display: "swap" });
const space = Space_Grotesk({ subsets: ["latin"], variable: "--font-space", display: "swap" });

export const metadata: Metadata = {
  metadataBase: new URL(siteConfig.url),
  title: { default: siteConfig.title, template: `%s — ${siteConfig.name}` },
  description: siteConfig.description,
  openGraph: {
    title: siteConfig.title,
    description: siteConfig.description,
    url: siteConfig.url,
    siteName: siteConfig.name,
    locale: siteConfig.locale,
    type: "website",
    images: [{ url: "/opengraph-image", width: 1200, height: 630, alt: `${siteConfig.name} — Portfolio` }],
  },
  twitter: {
    card: "summary_large_image",
    title: siteConfig.title,
    description: siteConfig.description,
    images: ["/opengraph-image"],
  },
  icons: { icon: [{ url: "/favicon.ico" }] },
};

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return (
    <html lang="en" suppressHydrationWarning>
      <body className={`${inter.variable} ${space.variable} font-sans`}>
        <ThemeProvider>{children}</ThemeProvider>
      </body>
    </html>
  );
}
'@

WriteFile "src/app/page.tsx" @'
import Navbar from "@/components/nav/Navbar";
import ScrollProgress from "@/components/ui/ScrollProgress";
import Hero from "@/components/sections/Hero";
import About from "@/components/sections/About";
import Education from "@/components/sections/Education";
import Experience from "@/components/sections/Experience";
import Skills from "@/components/sections/Skills";
import Services from "@/components/sections/Services";
import Projects from "@/components/sections/Projects";
import GitHub from "@/components/sections/GitHub";
import Contact from "@/components/sections/Contact";
import Footer from "@/components/Footer";
import { profile } from "@/content/profile";
import { siteConfig } from "@/lib/seo";

export default function Page() {
  const jsonLd = {
    "@context": "https://schema.org",
    "@type": "Person",
    name: profile.name,
    jobTitle: "AI/ML Engineer",
    url: siteConfig.url,
    sameAs: [profile.links.github, profile.links.linkedin],
    email: profile.email,
    address: {
      "@type": "PostalAddress",
      addressLocality: "Pathanamthitta",
      addressRegion: "Kerala",
      addressCountry: "India",
    },
  };

  return (
    <>
      <ScrollProgress />
      <Navbar />
      <main className="relative">
        <script type="application/ld+json" dangerouslySetInnerHTML={{ __html: JSON.stringify(jsonLd) }} />
        <Hero />
        <About />
        <Education />
        <Experience />
        <Skills />
        <Services />
        <Projects />
        <GitHub />
        <Contact />
      </main>
      <Footer />
    </>
  );
}
'@

WriteFile "src/app/loading.tsx" @'
export default function Loading() {
  return (
    <div className="min-h-screen grid place-items-center">
      <div className="glass rounded-xl2 px-6 py-4">
        <div className="flex items-center gap-3">
          <span className="h-2.5 w-2.5 rounded-full bg-accent animate-pulse" />
          <p className="text-sm text-slate-600 dark:text-slate-300">Loading…</p>
        </div>
      </div>
    </div>
  );
}
'@

WriteFile "src/app/robots.ts" @'
import type { MetadataRoute } from "next";
import { siteConfig } from "@/lib/seo";

export default function robots(): MetadataRoute.Robots {
  return {
    rules: [{ userAgent: "*", allow: "/" }],
    sitemap: `${siteConfig.url}/sitemap.xml`,
  };
}
'@

WriteFile "src/app/sitemap.ts" @'
import type { MetadataRoute } from "next";
import { siteConfig } from "@/lib/seo";

export default function sitemap(): MetadataRoute.Sitemap {
  return [{ url: siteConfig.url, lastModified: new Date() }];
}
'@

# -----------------------------
# Automatic OG image route
# -----------------------------
WriteFile "src/app/opengraph-image.tsx" @'
import { ImageResponse } from "next/og";
import { profile } from "@/content/profile";

export const runtime = "edge";
export const size = { width: 1200, height: 630 };
export const contentType = "image/png";

async function loadGoogleFont(family: string, weight: number) {
  const cssUrl = `https://fonts.googleapis.com/css2?family=${family}:wght@${weight}&display=swap`;
  const css = await fetch(cssUrl, { headers: { "User-Agent": "Mozilla/5.0" }, cache: "force-cache" }).then((r) => r.text());
  const match = css.match(/src: url\((https:\/\/fonts\.gstatic\.com\/[^)]+)\) format\('woff2'\)/);
  if (!match?.[1]) throw new Error(`Font URL not found for ${family} ${weight}`);
  return fetch(match[1], { cache: "force-cache" }).then((r) => r.arrayBuffer());
}

export default async function OpenGraphImage() {
  let inter400: ArrayBuffer | undefined;
  let inter700: ArrayBuffer | undefined;
  let space600: ArrayBuffer | undefined;

  try {
    inter400 = await loadGoogleFont("Inter", 400);
    inter700 = await loadGoogleFont("Inter", 700);
    space600 = await loadGoogleFont("Space+Grotesk", 600);
  } catch {}

  const tagline = "LLMs • RAG • Computer Vision • Explainable AI • FastAPI";

  return new ImageResponse(
    (
      <div style={{ width: "1200px", height: "630px", display: "flex", position: "relative", overflow: "hidden", background: "#FFFFFF" }}>
        <div
          style={{
            position: "absolute",
            inset: "-20%",
            background:
              "radial-gradient(40% 40% at 20% 20%, rgba(59,130,246,0.25), transparent 60%)," +
              "radial-gradient(40% 40% at 80% 30%, rgba(30,58,138,0.22), transparent 60%)," +
              "radial-gradient(40% 40% at 50% 70%, rgba(10,37,64,0.18), transparent 60%)",
            filter: "blur(22px)",
          }}
        />

        <div style={{ position: "absolute", left: 56, right: 56, top: 44, height: 54, display: "flex", alignItems: "center", justifyContent: "space-between" }}>
          <div style={{ display: "flex", alignItems: "center", gap: 12 }}>
            <div
              style={{
                width: 44,
                height: 44,
                borderRadius: 999,
                background: "#0A2540",
                color: "white",
                display: "flex",
                alignItems: "center",
                justifyContent: "center",
                fontSize: 18,
                fontWeight: 700,
                boxShadow: "0 10px 30px rgba(2,6,23,0.12)",
              }}
            >
              DS
            </div>
            <div style={{ fontSize: 18, color: "#0A2540", fontWeight: 700 }}>{profile.name}</div>
          </div>

          <div
            style={{
              padding: "10px 14px",
              borderRadius: 999,
              border: "1px solid rgba(226,232,240,0.9)",
              background: "rgba(255,255,255,0.65)",
              boxShadow: "0 10px 30px rgba(2,6,23,0.08)",
              color: "#1E3A8A",
              fontSize: 14,
              fontWeight: 600,
            }}
          >
            AI/ML Engineer Portfolio
          </div>
        </div>

        <div style={{ position: "relative", zIndex: 2, padding: "120px 56px 56px 56px", width: "100%", display: "flex", flexDirection: "column", justifyContent: "center", gap: 18 }}>
          <div style={{ fontSize: 56, lineHeight: 1.05, color: "#0A2540", letterSpacing: "-0.02em", fontWeight: 600 }}>
            {profile.name}
          </div>

          <div style={{ fontSize: 26, color: "rgba(2,6,23,0.72)", fontWeight: 400 }}>
            Building modern AI applications with clarity, trust, and measurable impact.
          </div>

          <div
            style={{
              marginTop: 6,
              display: "flex",
              alignItems: "center",
              gap: 10,
              width: "fit-content",
              padding: "12px 16px",
              borderRadius: 999,
              border: "1px solid rgba(226,232,240,0.9)",
              background: "rgba(255,255,255,0.65)",
              boxShadow: "0 10px 30px rgba(2,6,23,0.08)",
            }}
          >
            <div style={{ width: 10, height: 10, borderRadius: 999, background: "#3B82F6", boxShadow: "0 0 0 6px rgba(59,130,246,0.14)" }} />
            <div style={{ fontSize: 16, color: "#1E3A8A", fontWeight: 600 }}>{tagline}</div>
          </div>

          <div style={{ marginTop: 20, fontSize: 16, color: "rgba(2,6,23,0.62)" }}>
            GitHub: github.com/Dhipin1 • LinkedIn: /in/dhipin-subhash-0008b1255
          </div>
        </div>

        <div
          style={{
            position: "absolute",
            left: 0,
            right: 0,
            bottom: -40,
            height: 160,
            background: "linear-gradient(90deg, rgba(59,130,246,0.18), rgba(30,58,138,0.10), rgba(59,130,246,0.18))",
            filter: "blur(10px)",
          }}
        />
      </div>
    ),
    {
      ...size,
      fonts: [
        ...(space600 ? [{ name: "Space Grotesk", data: space600, weight: 600, style: "normal" as const }] : []),
        ...(inter400 ? [{ name: "Inter", data: inter400, weight: 400, style: "normal" as const }] : []),
        ...(inter700 ? [{ name: "Inter", data: inter700, weight: 700, style: "normal" as const }] : []),
      ],
    }
  );
}
'@

# -----------------------------
# API: Contact (Resend)
# -----------------------------
WriteFile "src/app/api/contact/route.ts" @'
import { NextResponse } from "next/server";
import { Resend } from "resend";

export async function POST(req: Request) {
  try {
    const { name, email, subject, message, company } = await req.json();

    // honeypot
    if (company) return NextResponse.json({ ok: true });

    if (!name || !email || !message) {
      return NextResponse.json({ ok: false, error: "Missing fields" }, { status: 400 });
    }

    const apiKey = process.env.RESEND_API_KEY;
    const to = process.env.CONTACT_TO_EMAIL;
    const from = process.env.CONTACT_FROM_EMAIL;

    if (!apiKey || !to || !from) {
      return NextResponse.json(
        { ok: false, error: "Email service not configured (missing env vars)." },
        { status: 500 }
      );
    }

    const resend = new Resend(apiKey);
    const safeSubject = subject?.trim() ? `Portfolio Contact: ${subject.trim()}` : "Portfolio Contact";

    await resend.emails.send({
      from,
      to,
      replyTo: email,
      subject: safeSubject,
      text: `Name: ${name}\nEmail: ${email}\n\n${message}`,
      html: `
        <div style="font-family:Inter,Arial,sans-serif;line-height:1.6">
          <h2>New message from portfolio</h2>
          <p><strong>Name:</strong> ${escapeHtml(name)}</p>
          <p><strong>Email:</strong> ${escapeHtml(email)}</p>
          <p><strong>Subject:</strong> ${escapeHtml(subject || "-")}</p>
          <hr/>
          <p style="white-space:pre-wrap">${escapeHtml(message)}</p>
        </div>
      `,
    });

    return NextResponse.json({ ok: true });
  } catch {
    return NextResponse.json({ ok: false, error: "Server error" }, { status: 500 });
  }
}

function escapeHtml(str: string) {
  return String(str)
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;")
    .replaceAll('"', "&quot;")
    .replaceAll("'", "&#039;");
}
'@

# -----------------------------
# UI components
# -----------------------------
WriteFile "src/components/ui/Container.tsx" @'
import { cn } from "@/lib/utils";
export default function Container({ className, children }: { className?: string; children: React.ReactNode }) {
  return <div className={cn("mx-auto w-full max-w-6xl px-4 sm:px-6 lg:px-8", className)}>{children}</div>;
}
'@

WriteFile "src/components/ui/Card.tsx" @'
import { cn } from "@/lib/utils";
export default function Card({ className, children }: { className?: string; children: React.ReactNode }) {
  return <div className={cn("glass rounded-xl2", className)}>{children}</div>;
}
'@

WriteFile "src/components/ui/Badge.tsx" @'
import { cn } from "@/lib/utils";
export default function Badge({ children, className }: { children: React.ReactNode; className?: string }) {
  return (
    <span className={cn(
      "inline-flex items-center rounded-full border border-slate-200/70 dark:border-slate-700/70 px-3 py-1 text-xs text-slate-700 dark:text-slate-200 bg-white/40 dark:bg-slate-900/20",
      className
    )}>
      {children}
    </span>
  );
}
'@

WriteFile "src/components/ui/Button.tsx" @'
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
'@

WriteFile "src/components/ui/SectionHeading.tsx" @'
export default function SectionHeading({
  eyebrow, title, description,
}: { eyebrow?: string; title: string; description?: string }) {
  return (
    <div className="mb-8">
      {eyebrow ? <p className="text-xs tracking-widest uppercase text-slate-500 dark:text-slate-400">{eyebrow}</p> : null}
      <h2 className="font-display text-3xl sm:text-4xl text-primary dark:text-white mt-2">{title}</h2>
      {description ? <p className="mt-3 max-w-2xl text-slate-600 dark:text-slate-300 leading-relaxed">{description}</p> : null}
    </div>
  );
}
'@

WriteFile "src/components/ui/ScrollProgress.tsx" @'
"use client";
import { useEffect, useState } from "react";

export default function ScrollProgress() {
  const [p, setP] = useState(0);

  useEffect(() => {
    const onScroll = () => {
      const h = document.documentElement;
      const progress = (h.scrollTop / (h.scrollHeight - h.clientHeight || 1)) * 100;
      setP(progress);
    };
    onScroll();
    window.addEventListener("scroll", onScroll, { passive: true });
    return () => window.removeEventListener("scroll", onScroll);
  }, []);

  return (
    <div className="fixed top-0 left-0 right-0 z-[60] h-1 bg-transparent">
      <div className="h-1 bg-accent" style={{ width: `${p}%`, transition: "width 100ms linear" }} />
    </div>
  );
}
'@

WriteFile "src/components/ui/AnimatedCounter.tsx" @'
"use client";
import { useEffect, useState } from "react";

export default function AnimatedCounter({ to, duration = 900 }: { to: number; duration?: number }) {
  const [value, setValue] = useState(0);
  useEffect(() => {
    let raf = 0;
    const t0 = performance.now();
    const tick = (t: number) => {
      const progress = Math.min(1, (t - t0) / duration);
      const eased = 1 - Math.pow(1 - progress, 3);
      setValue(Math.round(eased * to));
      if (progress < 1) raf = requestAnimationFrame(tick);
    };
    raf = requestAnimationFrame(tick);
    return () => cancelAnimationFrame(raf);
  }, [to, duration]);

  return <span>{value}</span>;
}
'@

WriteFile "src/components/ui/FadeIn.tsx" @'
"use client";
import { useRef } from "react";
import { motion, useInView } from "framer-motion";
import { motionPresets } from "@/lib/motion";

export default function FadeIn({ children, delay = 0, className }: { children: React.ReactNode; delay?: number; className?: string }) {
  const ref = useRef<HTMLDivElement | null>(null);
  const inView = useInView(ref, { once: true, margin: "-10% 0px -10% 0px" });

  return (
    <motion.div
      ref={ref}
      className={className}
      variants={motionPresets.fadeUp}
      initial="hidden"
      animate={inView ? "show" : "hidden"}
      transition={{ ...motionPresets.transition.soft, delay }}
    >
      {children}
    </motion.div>
  );
}
'@

WriteFile "src/components/ui/FilterTabs.tsx" @'
"use client";
import { cn } from "@/lib/utils";

export default function FilterTabs<T extends string>({
  tabs, active, onChange,
}: { tabs: (T | "All")[]; active: T | "All"; onChange: (t: T | "All") => void }) {
  return (
    <div className="flex flex-wrap gap-2">
      {tabs.map((t) => {
        const isActive = t === active;
        return (
          <button
            key={t}
            onClick={() => onChange(t)}
            className={cn(
              "rounded-full px-4 py-2 text-sm border transition",
              isActive
                ? "bg-accent text-white border-accent shadow-glow"
                : "bg-white/40 dark:bg-slate-900/20 text-slate-700 dark:text-slate-200 border-slate-200/70 dark:border-slate-700/70 hover:-translate-y-0.5"
            )}
            aria-pressed={isActive}
          >
            {t}
          </button>
        );
      })}
    </div>
  );
}
'@

WriteFile "src/components/ui/Toast.tsx" @'
"use client";
import { useEffect } from "react";
import { cn } from "@/lib/utils";

export default function Toast({
  open, message, onClose, variant = "default",
}: { open: boolean; message: string; onClose: () => void; variant?: "default" | "success" | "error" }) {
  useEffect(() => {
    if (!open) return;
    const t = setTimeout(onClose, 2400);
    return () => clearTimeout(t);
  }, [open, onClose]);

  if (!open) return null;

  const v = {
    default: "border-slate-200/70 dark:border-slate-700/70",
    success: "border-emerald-200/70 dark:border-emerald-700/50",
    error: "border-rose-200/70 dark:border-rose-700/50",
  }[variant];

  return (
    <div className="fixed bottom-5 left-0 right-0 z-[80] flex justify-center px-4">
      <div className={cn("glass rounded-full px-4 py-3 text-sm text-slate-700 dark:text-slate-200 border", v)}>
        {message}
      </div>
    </div>
  );
}
'@

WriteFile "src/components/ui/CopyButton.tsx" @'
"use client";
import { useCallback } from "react";

export default function CopyButton({ value, onCopied, children }: { value: string; onCopied: () => void; children: React.ReactNode }) {
  const copy = useCallback(async () => {
    await navigator.clipboard.writeText(value);
    onCopied();
  }, [value, onCopied]);

  return (
    <button
      type="button"
      onClick={copy}
      className="rounded-full border border-slate-200/70 dark:border-slate-700/70 px-4 py-2 text-sm text-slate-700 dark:text-slate-200 hover:shadow-soft transition"
    >
      {children}
    </button>
  );
}
'@

WriteFile "src/components/ui/Timeline.tsx" @'
import Card from "./Card";
import FadeIn from "./FadeIn";

export default function Timeline({
  items,
}: {
  items: { title: string; org: string; place: string; period: string; bullets?: string[] }[];
}) {
  return (
    <div className="relative">
      <div className="absolute left-3 top-0 h-full w-px bg-slate-200 dark:bg-slate-800" />
      <div className="space-y-6">
        {items.map((item, idx) => (
          <div key={idx} className="relative pl-10">
            <div className="absolute left-[7px] top-6 h-3 w-3 rounded-full bg-accent shadow-glow" />
            <FadeIn delay={idx * 0.06}>
              <Card className="p-6">
                <div className="flex flex-col gap-2 sm:flex-row sm:items-start sm:justify-between">
                  <div>
                    <h3 className="font-display text-xl text-primary dark:text-white">{item.title}</h3>
                    <p className="text-slate-700 dark:text-slate-200">{item.org}</p>
                    <p className="text-sm text-slate-500 dark:text-slate-400">{item.place}</p>
                  </div>
                  <p className="text-sm text-slate-500 dark:text-slate-400">{item.period}</p>
                </div>
                {item.bullets?.length ? (
                  <ul className="mt-4 list-disc pl-5 text-slate-600 dark:text-slate-300 space-y-1">
                    {item.bullets.map((b, i) => <li key={i}>{b}</li>)}
                  </ul>
                ) : null}
              </Card>
            </FadeIn>
          </div>
        ))}
      </div>
    </div>
  );
}
'@

# -----------------------------
# Nav (scroll spy + dark mode)
# -----------------------------
WriteFile "src/components/nav/MobileMenu.tsx" @'
"use client";
import { useState } from "react";
import { Menu, X } from "lucide-react";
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

export default function MobileMenu() {
  const [open, setOpen] = useState(false);

  return (
    <div className="md:hidden">
      <button
        className="rounded-full border border-slate-200/70 dark:border-slate-700/70 p-2"
        onClick={() => setOpen((v) => !v)}
        aria-label="Toggle menu"
      >
        {open ? <X className="h-5 w-5" /> : <Menu className="h-5 w-5" />}
      </button>

      <div className={cn("fixed inset-0 z-50 transition", open ? "pointer-events-auto" : "pointer-events-none")}>
        <div
          className={cn("absolute inset-0 bg-slate-900/30 backdrop-blur-sm transition-opacity", open ? "opacity-100" : "opacity-0")}
          onClick={() => setOpen(false)}
        />
        <div
          className={cn(
            "absolute right-4 top-16 w-[92vw] max-w-sm glass rounded-xl2 p-4 transition-transform",
            open ? "translate-y-0 opacity-100" : "-translate-y-2 opacity-0"
          )}
        >
          <nav className="flex flex-col">
            {links.map((l) => (
              <a
                key={l.href}
                href={l.href}
                onClick={() => setOpen(false)}
                className="rounded-lg px-3 py-2 text-slate-700 dark:text-slate-200 hover:bg-slate-900/5 dark:hover:bg-white/5"
              >
                {l.label}
              </a>
            ))}
            <a href="#contact" onClick={() => setOpen(false)} className="mt-2 rounded-full bg-accent px-4 py-2 text-white text-center">
              Get in Touch
            </a>
          </nav>
        </div>
      </div>
    </div>
  );
}
'@

WriteFile "src/components/nav/Navbar.tsx" @'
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
'@

# -----------------------------
# Sections
# -----------------------------
WriteFile "src/components/sections/Hero.tsx" @'
"use client";

import Image from "next/image";
import Container from "@/components/ui/Container";
import Button from "@/components/ui/Button";
import Badge from "@/components/ui/Badge";
import { profile } from "@/content/profile";
import { TypeAnimation } from "react-type-animation";
import { motion } from "framer-motion";
import AnimatedCounter from "@/components/ui/AnimatedCounter";
import { motionPresets } from "@/lib/motion";

export default function Hero() {
  return (
    <section id="home" className="relative overflow-hidden">
      <div className="mesh" />

      <Container className="relative py-16 sm:py-24">
        <div className="grid items-center gap-10 lg:grid-cols-[1.2fr_0.8fr]">
          <div>
            <div className="flex flex-wrap gap-2 mb-5">
              <Badge>Premium • Minimal • Recruiter-focused</Badge>
              <Badge>LLMs • RAG • CV • XAI</Badge>
              <Badge>FastAPI • Deployment</Badge>
            </div>

            <motion.h1
              variants={motionPresets.fadeUp}
              initial="hidden"
              animate="show"
              transition={motionPresets.transition.soft}
              className="font-display text-4xl sm:text-5xl lg:text-6xl text-primary dark:text-white leading-tight"
            >
              {profile.name}
            </motion.h1>

            <p className="mt-4 text-lg text-slate-600 dark:text-slate-300 max-w-2xl">
              <span className="text-slate-500 dark:text-slate-400">Role: </span>
              <span className="text-primary dark:text-white font-medium">
                <TypeAnimation
                  sequence={[...profile.headlineRotating.flatMap((t) => [t, 1300])]}
                  wrapper="span"
                  speed={60}
                  repeat={Infinity}
                  cursor
                />
              </span>
            </p>

            <p className="mt-6 text-slate-600 dark:text-slate-300 leading-relaxed max-w-2xl whitespace-pre-line">
              {profile.bio}
            </p>

            <div className="mt-8 flex flex-wrap gap-3">
              <Button href="#projects" variant="primary">View Projects</Button>
              <Button href={profile.links.resumeDrive} target="_blank" variant="secondary">Download Resume</Button>
              <Button href="#contact" variant="ghost">Contact Me</Button>
            </div>

            <div className="mt-10 grid grid-cols-2 sm:grid-cols-4 gap-4">
              <div className="glass rounded-xl2 p-4">
                <p className="text-xs text-slate-500 dark:text-slate-400">Focus</p>
                <p className="mt-1 font-display text-primary dark:text-white">RAG + LLM Apps</p>
              </div>
              <div className="glass rounded-xl2 p-4">
                <p className="text-xs text-slate-500 dark:text-slate-400">Projects</p>
                <p className="mt-1 font-display text-primary dark:text-white"><AnimatedCounter to={4} />+</p>
              </div>
              <div className="glass rounded-xl2 p-4">
                <p className="text-xs text-slate-500 dark:text-slate-400">Stack</p>
                <p className="mt-1 font-display text-primary dark:text-white">Python • FastAPI</p>
              </div>
              <div className="glass rounded-xl2 p-4">
                <p className="text-xs text-slate-500 dark:text-slate-400">Strength</p>
                <p className="mt-1 font-display text-primary dark:text-white">Explainable AI</p>
              </div>
            </div>
          </div>

          <motion.div
            variants={motionPresets.fadeUp}
            initial="hidden"
            animate="show"
            transition={{ ...motionPresets.transition.soft, delay: 0.05 }}
            className="flex justify-center lg:justify-end"
          >
            <div className="glass rounded-xl2 p-6 w-full max-w-sm">
              <div className="flex items-center gap-4">
                <div className="relative h-20 w-20 overflow-hidden rounded-full border border-slate-200/70 dark:border-slate-700/70">
                  <Image
                    src={profile.photoSrc}
                    alt="Dhipin Subhash profile photo"
                    fill
                    className="object-cover"
                    sizes="80px"
                    priority
                  />
                </div>
                <div>
                  <p className="font-display text-xl text-primary dark:text-white">{profile.name}</p>
                  <p className="text-sm text-slate-500 dark:text-slate-400">{profile.location}</p>
                </div>
              </div>

              <div className="mt-6 rounded-xl2 border border-slate-200/70 dark:border-slate-700/70 p-4 bg-white/40 dark:bg-slate-900/20">
                <p className="text-sm text-slate-600 dark:text-slate-300">
                  Building AI products with strong fundamentals, modern tooling, and recruiter-friendly clarity.
                </p>
                <div className="mt-4 flex gap-2">
                  <a href={profile.links.github} target="_blank" className="text-sm text-accent hover:underline">GitHub</a>
                  <span className="text-slate-300 dark:text-slate-700">•</span>
                  <a href={profile.links.linkedin} target="_blank" className="text-sm text-accent hover:underline">LinkedIn</a>
                </div>
              </div>

              <p className="mt-5 text-xs text-slate-500 dark:text-slate-400">
                Add your photo at <code>public/images/profile.jpg</code> and update <code>profile.photoSrc</code>.
              </p>
            </div>
          </motion.div>
        </div>
      </Container>
    </section>
  );
}
'@

WriteFile "src/components/sections/About.tsx" @'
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
              text: "I’m an AI/ML engineer focused on building reliable ML systems and modern AI applications with strong foundations in data, modeling, and deployment.",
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
'@

WriteFile "src/components/sections/Education.tsx" @'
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
'@

WriteFile "src/components/sections/Experience.tsx" @'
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
'@

WriteFile "src/components/sections/Skills.tsx" @'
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
'@

WriteFile "src/components/sections/Services.tsx" @'
import Container from "@/components/ui/Container";
import SectionHeading from "@/components/ui/SectionHeading";
import Card from "@/components/ui/Card";
import FadeIn from "@/components/ui/FadeIn";
import { services } from "@/content/services";
import * as Icons from "lucide-react";

type IconName = keyof typeof Icons;

export default function Services() {
  return (
    <section id="services" className="bg-alt dark:bg-navy/30 border-y border-slate-200/60 dark:border-slate-800/70">
      <Container className="py-16 sm:py-20">
        <SectionHeading title="Services" eyebrow="What I can deliver" description="Clear outcomes presented with premium glass UI." />

        <div className="grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
          {services.map((s, i) => {
            const Icon = Icons[s.icon as IconName] ?? Icons.Sparkles;
            return (
              <FadeIn key={s.title} delay={i * 0.05}>
                <Card className="p-6 hover:-translate-y-1 transition will-change-transform">
                  <div className="flex items-center gap-3">
                    <div className="rounded-xl2 border border-slate-200/70 dark:border-slate-700/70 p-2 bg-white/40 dark:bg-slate-900/20">
                      <Icon className="h-5 w-5 text-accent" />
                    </div>
                    <h3 className="font-display text-xl text-primary dark:text-white">{s.title}</h3>
                  </div>
                  <ul className="mt-4 list-disc pl-5 text-slate-600 dark:text-slate-300 space-y-2">
                    {s.points.map((p) => <li key={p}>{p}</li>)}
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
'@

WriteFile "src/components/sections/Projects.tsx" @'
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
import { Github } from "lucide-react";

export default function Projects() {
  const [active, setActive] = useState<ProjectTag | "All">("All");

  const filtered = useMemo(() => {
    if (active === "All") return projects;
    return projects.filter((p) => p.tags.includes(active));
  }, [active]);

  return (
    <section id="projects">
      <Container className="py-16 sm:py-20">
        <SectionHeading title="Featured Projects" eyebrow="Portfolio" description="Filtering + premium cards + GitHub links." />

        <div className="flex items-center justify-between flex-wrap gap-3 mb-8">
          <FilterTabs<ProjectTag> tabs={["All", ...projectTags]} active={active} onChange={setActive} />
          <a href="https://github.com/Dhipin1" target="_blank" className="text-sm text-accent hover:underline inline-flex items-center gap-2">
            <Github className="h-4 w-4" /> View GitHub Profile
          </a>
        </div>

        <div className="grid gap-6 lg:grid-cols-2">
          {filtered.map((p, i) => (
            <FadeIn key={p.title} delay={i * 0.06}>
              <Card className="p-6 hover:-translate-y-1 transition will-change-transform">
                <div className="flex items-start justify-between gap-4">
                  <h3 className="font-display text-xl text-primary dark:text-white">{p.title}</h3>
                  <Button href={p.github} target="_blank" variant="ghost" className="px-4 py-2">GitHub</Button>
                </div>

                <p className="mt-3 text-slate-600 dark:text-slate-300 leading-relaxed">{p.description}</p>

                <div className="mt-4 flex flex-wrap gap-2">
                  {p.tags.map((t) => <Badge key={t} className="border-accent/30">{t}</Badge>)}
                </div>

                <div className="mt-4 flex flex-wrap gap-2">
                  {p.tech.map((t) => <Badge key={t}>{t}</Badge>)}
                </div>
              </Card>
            </FadeIn>
          ))}
        </div>
      </Container>
    </section>
  );
}
'@

WriteFile "src/components/sections/GitHub.tsx" @'
import Container from "@/components/ui/Container";
import SectionHeading from "@/components/ui/SectionHeading";
import Card from "@/components/ui/Card";
import Button from "@/components/ui/Button";
import { profile } from "@/content/profile";

type Repo = {
  id: number;
  name: string;
  html_url: string;
  description: string | null;
  stargazers_count: number;
  language: string | null;
  forks_count: number;
};

async function getRepos(): Promise<Repo[]> {
  const headers: HeadersInit = { Accept: "application/vnd.github+json" };
  if (process.env.GITHUB_TOKEN) headers.Authorization = `Bearer ${process.env.GITHUB_TOKEN}`;

  const res = await fetch(`https://api.github.com/users/Dhipin1/repos?per_page=100`, {
    headers,
    next: { revalidate: 3600 },
  });

  if (!res.ok) return [];
  const data = (await res.json()) as Repo[];
  return data.sort((a, b) => b.stargazers_count - a.stargazers_count).slice(0, 6);
}

export default async function GitHub() {
  const repos = await getRepos();

  return (
    <section id="github" className="bg-alt dark:bg-navy/30 border-y border-slate-200/60 dark:border-slate-800/70">
      <Container className="py-16 sm:py-20">
        <SectionHeading title="GitHub" eyebrow="Open-source" description="Contribution graph + top repositories for fast recruiter scanning." />

        <div className="grid gap-6 lg:grid-cols-2">
          <Card className="p-6">
            <h3 className="font-display text-xl text-primary dark:text-white">Contribution Graph</h3>
            <p className="mt-2 text-sm text-slate-600 dark:text-slate-300">Live embed (external image).</p>

            <div className="mt-4 overflow-hidden rounded-xl2 border border-slate-200/70 dark:border-slate-700/70 bg-white/40 dark:bg-slate-900/20 p-2">
              <img
                src="https://ghchart.rshah.org/3B82F6/Dhipin1"
                alt="GitHub contributions graph"
                className="w-full"
                loading="lazy"
              />
            </div>

            <div className="mt-4">
              <Button href={profile.links.github} target="_blank" variant="primary">Open GitHub Profile</Button>
            </div>
          </Card>

          <Card className="p-6">
            <h3 className="font-display text-xl text-primary dark:text-white">Top Repositories</h3>
            <p className="mt-2 text-sm text-slate-600 dark:text-slate-300">Auto-fetched (token improves reliability).</p>

            <div className="mt-4 grid gap-3">
              {repos.length ? repos.map((r) => (
                <a
                  key={r.id}
                  href={r.html_url}
                  target="_blank"
                  className="rounded-xl2 border border-slate-200/70 dark:border-slate-700/70 p-4 bg-white/40 dark:bg-slate-900/20 hover:-translate-y-0.5 transition"
                >
                  <div className="flex items-start justify-between gap-4">
                    <div>
                      <p className="font-medium text-primary dark:text-white">{r.name}</p>
                      <p className="mt-1 text-sm text-slate-600 dark:text-slate-300">{r.description ?? "No description provided."}</p>
                    </div>
                    <div className="text-xs text-slate-500 dark:text-slate-400 whitespace-nowrap">
                      ★ {r.stargazers_count} • Forks {r.forks_count}
                    </div>
                  </div>
                  <div className="mt-2 text-xs text-slate-500 dark:text-slate-400">
                    {r.language ? `Language: ${r.language}` : "Language: —"}
                  </div>
                </a>
              )) : (
                <p className="text-sm text-slate-600 dark:text-slate-300">
                  Unable to fetch repos right now (rate limit). Add <code>GITHUB_TOKEN</code> in Vercel env.
                </p>
              )}
            </div>
          </Card>
        </div>
      </Container>
    </section>
  );
}
'@

WriteFile "src/components/sections/Contact.tsx" @'
"use client";

import { useState } from "react";
import Container from "@/components/ui/Container";
import SectionHeading from "@/components/ui/SectionHeading";
import Card from "@/components/ui/Card";
import Button from "@/components/ui/Button";
import Toast from "@/components/ui/Toast";
import CopyButton from "@/components/ui/CopyButton";
import { profile } from "@/content/profile";
import { Github, Linkedin, Mail, MapPin, Phone } from "lucide-react";

export default function Contact() {
  const [loading, setLoading] = useState(false);
  const [status, setStatus] = useState<string | null>(null);

  const [toastOpen, setToastOpen] = useState(false);
  const [toastMsg, setToastMsg] = useState("Copied!");
  const [toastVariant, setToastVariant] = useState<"default" | "success" | "error">("success");

  async function onSubmit(e: React.FormEvent<HTMLFormElement>) {
    e.preventDefault();
    setLoading(true);
    setStatus(null);

    const form = new FormData(e.currentTarget);
    const payload = Object.fromEntries(form.entries());

    try {
      const res = await fetch("/api/contact", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(payload),
      });
      if (!res.ok) throw new Error("Request failed");

      setStatus("Message sent successfully. I’ll get back to you soon.");
      setToastMsg("Message sent successfully.");
      setToastVariant("success");
      setToastOpen(true);
      (e.currentTarget as HTMLFormElement).reset();
    } catch {
      setStatus("Could not send message right now. Please email me directly.");
      setToastMsg("Could not send. Try email instead.");
      setToastVariant("error");
      setToastOpen(true);
    } finally {
      setLoading(false);
    }
  }

  return (
    <section id="contact">
      <Container className="py-16 sm:py-20">
        <SectionHeading title="Contact" eyebrow="Let’s talk" description="Professional contact form + direct links + copy email." />

        <div className="grid gap-6 lg:grid-cols-2">
          <Card className="p-6">
            <h3 className="font-display text-xl text-primary dark:text-white">Send a Message</h3>

            <form onSubmit={onSubmit} className="mt-4 space-y-3">
              <input name="company" className="hidden" tabIndex={-1} autoComplete="off" />

              <div className="grid gap-3 sm:grid-cols-2">
                <label className="space-y-1">
                  <span className="text-sm text-slate-600 dark:text-slate-300">Name</span>
                  <input name="name" required className="w-full rounded-xl2 border border-slate-200/70 dark:border-slate-700/70 bg-white/40 dark:bg-slate-900/20 px-4 py-3 text-sm" placeholder="Your name" />
                </label>

                <label className="space-y-1">
                  <span className="text-sm text-slate-600 dark:text-slate-300">Email</span>
                  <input name="email" type="email" required className="w-full rounded-xl2 border border-slate-200/70 dark:border-slate-700/70 bg-white/40 dark:bg-slate-900/20 px-4 py-3 text-sm" placeholder="you@example.com" />
                </label>
              </div>

              <label className="space-y-1 block">
                <span className="text-sm text-slate-600 dark:text-slate-300">Subject</span>
                <input name="subject" className="w-full rounded-xl2 border border-slate-200/70 dark:border-slate-700/70 bg-white/40 dark:bg-slate-900/20 px-4 py-3 text-sm" placeholder="Recruiter / Collaboration / Opportunity" />
              </label>

              <label className="space-y-1 block">
                <span className="text-sm text-slate-600 dark:text-slate-300">Message</span>
                <textarea name="message" required rows={6} className="w-full rounded-xl2 border border-slate-200/70 dark:border-slate-700/70 bg-white/40 dark:bg-slate-900/20 px-4 py-3 text-sm" placeholder="Write your message..." />
              </label>

              <button type="submit" disabled={loading} className="rounded-full bg-accent px-5 py-3 text-sm font-medium text-white hover:shadow-glow transition disabled:opacity-60">
                {loading ? "Sending..." : "Send Message"}
              </button>

              {status ? <p className="text-sm text-slate-600 dark:text-slate-300">{status}</p> : null}
            </form>
          </Card>

          <Card className="p-6">
            <h3 className="font-display text-xl text-primary dark:text-white">Direct Contact</h3>

            <div className="mt-4 space-y-3 text-slate-600 dark:text-slate-300">
              <p className="flex items-center gap-2"><Mail className="h-4 w-4 text-accent" /> {profile.email}</p>
              <p className="flex items-center gap-2"><Phone className="h-4 w-4 text-accent" /> {profile.phone}</p>
              <p className="flex items-center gap-2"><MapPin className="h-4 w-4 text-accent" /> {profile.location}</p>
            </div>

            <div className="mt-5 flex flex-wrap gap-3">
              <CopyButton
                value={profile.email}
                onCopied={() => {
                  setToastMsg("Email copied to clipboard.");
                  setToastVariant("success");
                  setToastOpen(true);
                }}
              >
                Copy Email
              </CopyButton>

              <Button href={`mailto:${profile.email}`} variant="ghost">
                <span className="inline-flex items-center gap-2"><Mail className="h-4 w-4" /> Email</span>
              </Button>
            </div>

            <div className="mt-6 flex flex-wrap gap-3">
              <Button href={profile.links.linkedin} target="_blank" variant="primary">
                <span className="inline-flex items-center gap-2"><Linkedin className="h-4 w-4" /> LinkedIn</span>
              </Button>
              <Button href={profile.links.github} target="_blank" variant="ghost">
                <span className="inline-flex items-center gap-2"><Github className="h-4 w-4" /> GitHub</span>
              </Button>
            </div>

            <div className="mt-6">
              <Button href={profile.links.resumeDrive} target="_blank" variant="secondary">Resume Download</Button>
            </div>
          </Card>
        </div>

        <Toast open={toastOpen} message={toastMsg} variant={toastVariant} onClose={() => setToastOpen(false)} />
      </Container>
    </section>
  );
}
'@

# -----------------------------
# Footer
# -----------------------------
WriteFile "src/components/Footer.tsx" @'
import Container from "@/components/ui/Container";
import { profile } from "@/content/profile";
import { Github, Linkedin, Mail, ArrowUp } from "lucide-react";

export default function Footer() {
  return (
    <footer className="border-t border-slate-200/60 dark:border-slate-800/70 bg-white/60 dark:bg-slate-950/30 backdrop-blur">
      <Container className="py-10">
        <div className="flex flex-col gap-6 sm:flex-row sm:items-center sm:justify-between">
          <div>
            <p className="font-display text-lg text-primary dark:text-white">{profile.name}</p>
            <p className="text-sm text-slate-600 dark:text-slate-300">AI/ML Engineer</p>
            <p className="mt-2 text-xs text-slate-500 dark:text-slate-400">
              © 2026 {profile.name}. All Rights Reserved.
            </p>
          </div>

          <div className="flex items-center gap-3">
            <a className="rounded-full border border-slate-200/70 dark:border-slate-700/70 p-2 hover:shadow-soft transition" href={profile.links.github} target="_blank" aria-label="GitHub">
              <Github className="h-5 w-5" />
            </a>
            <a className="rounded-full border border-slate-200/70 dark:border-slate-700/70 p-2 hover:shadow-soft transition" href={profile.links.linkedin} target="_blank" aria-label="LinkedIn">
              <Linkedin className="h-5 w-5" />
            </a>
            <a className="rounded-full border border-slate-200/70 dark:border-slate-700/70 p-2 hover:shadow-soft transition" href={`mailto:${profile.email}`} aria-label="Email">
              <Mail className="h-5 w-5" />
            </a>
            <a className="rounded-full bg-accent text-white p-2 hover:shadow-glow transition" href="#home" aria-label="Back to top">
              <ArrowUp className="h-5 w-5" />
            </a>
          </div>
        </div>
      </Container>
    </footer>
  );
}
'@

# -----------------------------
# Placeholder avatar SVG
# -----------------------------
WriteFile "public/images/placeholder-avatar.svg" @'
<svg width="512" height="512" viewBox="0 0 512 512" fill="none" xmlns="http://www.w3.org/2000/svg">
  <rect width="512" height="512" rx="256" fill="#0A2540"/>
  <path d="M256 274c52.467 0 95-42.533 95-95s-42.533-95-95-95-95 42.533-95 95 42.533 95 95 95Z" fill="#3B82F6"/>
  <path d="M106 438c22-76 85-130 150-130s128 54 150 130" stroke="#F8FAFC" stroke-width="18" stroke-linecap="round"/>
  <path d="M132 132h56M324 132h56M132 324h56M324 324h56" stroke="#1E3A8A" stroke-width="14" stroke-linecap="round"/>
</svg>
'@

Write-Host "Done. Files generated. Next: run npm run dev" -ForegroundColor Green