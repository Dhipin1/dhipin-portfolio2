const siteUrl =
  process.env.NEXT_PUBLIC_SITE_URL?.replace(/\/$/, "") || "http://localhost:3000";

export const siteConfig = {
  name: "Dhipin Subhash",
  title: "Dhipin Subhash â€” AI/ML Engineer",
  description:
    "AI/ML Engineer portfolio focused on LLMs, RAG, Computer Vision, Explainable AI, FastAPI, and modern AI application development.",
  url: siteUrl,
  locale: "en_IN",
};
