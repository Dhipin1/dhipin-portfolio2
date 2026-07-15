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
