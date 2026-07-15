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
              <Badge>Premium â€¢ Minimal â€¢ Recruiter-focused</Badge>
              <Badge>LLMs â€¢ RAG â€¢ CV â€¢ XAI</Badge>
              <Badge>FastAPI â€¢ Deployment</Badge>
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
                <p className="mt-1 font-display text-primary dark:text-white">Python â€¢ FastAPI</p>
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
                  <span className="text-slate-300 dark:text-slate-700">â€¢</span>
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
