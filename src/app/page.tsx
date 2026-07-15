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
