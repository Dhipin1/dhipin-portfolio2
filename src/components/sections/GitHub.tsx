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
                      â˜… {r.stargazers_count} â€¢ Forks {r.forks_count}
                    </div>
                  </div>
                  <div className="mt-2 text-xs text-slate-500 dark:text-slate-400">
                    {r.language ? `Language: ${r.language}` : "Language: â€”"}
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
