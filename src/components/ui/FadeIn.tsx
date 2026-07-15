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
