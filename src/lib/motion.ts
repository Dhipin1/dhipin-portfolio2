export const motionPresets = {
  fadeUp: { hidden: { opacity: 0, y: 14 }, show: { opacity: 1, y: 0 } },
  fade: { hidden: { opacity: 0 }, show: { opacity: 1 } },
  transition: {
    soft: { duration: 0.6, ease: [0.2, 0.8, 0.2, 1] as [number, number, number, number] },
    fast: { duration: 0.35, ease: [0.2, 0.8, 0.2, 1] as [number, number, number, number] },
  },
};