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
