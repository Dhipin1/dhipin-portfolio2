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

  const tagline = "LLMs â€¢ RAG â€¢ Computer Vision â€¢ Explainable AI â€¢ FastAPI";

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
            GitHub: github.com/Dhipin1 â€¢ LinkedIn: /in/dhipin-subhash-0008b1255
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
