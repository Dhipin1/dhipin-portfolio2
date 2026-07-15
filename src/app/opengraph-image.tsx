import { ImageResponse } from "next/og";
import { profile } from "@/content/profile";

export const runtime = "edge";

export const size = {
  width: 1200,
  height: 630,
};

export const contentType = "image/png";

export default function OpenGraphImage() {
  const tagline =
    "LLMs • RAG • Computer Vision • Explainable AI • FastAPI";

  return new ImageResponse(
    (
      <div
        style={{
          width: "1200px",
          height: "630px",
          display: "flex",
          position: "relative",
          overflow: "hidden",
          background: "#FFFFFF",
        }}
      >
        {/* Background */}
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

        {/* Header */}
        <div
          style={{
            position: "absolute",
            left: 56,
            right: 56,
            top: 44,
            display: "flex",
            justifyContent: "space-between",
            alignItems: "center",
          }}
        >
          <div
            style={{
              display: "flex",
              alignItems: "center",
              gap: 12,
            }}
          >
            <div
              style={{
                width: 44,
                height: 44,
                borderRadius: 999,
                background: "#0A2540",
                color: "#fff",
                display: "flex",
                justifyContent: "center",
                alignItems: "center",
                fontSize: 18,
                fontWeight: 700,
              }}
            >
              DS
            </div>

            <div
              style={{
                fontSize: 18,
                color: "#0A2540",
                fontWeight: 700,
              }}
            >
              {profile.name}
            </div>
          </div>

          <div
            style={{
              padding: "10px 16px",
              borderRadius: 999,
              background: "rgba(255,255,255,0.75)",
              border: "1px solid rgba(226,232,240,0.9)",
              color: "#1E3A8A",
              fontSize: 15,
              fontWeight: 600,
            }}
          >
            AI / ML Engineer Portfolio
          </div>
        </div>

        {/* Main */}
        <div
          style={{
            display: "flex",
            flexDirection: "column",
            justifyContent: "center",
            padding: "120px 56px",
            gap: 18,
            width: "100%",
            zIndex: 2,
          }}
        >
          <div
            style={{
              fontSize: 58,
              fontWeight: 700,
              color: "#0A2540",
              lineHeight: 1.05,
            }}
          >
            {profile.name}
          </div>

          <div
            style={{
              fontSize: 28,
              color: "#334155",
            }}
          >
            Building modern AI applications with clarity, trust and measurable
            impact.
          </div>

          <div
            style={{
              display: "flex",
              alignItems: "center",
              gap: 10,
              width: "fit-content",
              padding: "12px 18px",
              borderRadius: 999,
              background: "rgba(255,255,255,0.8)",
              border: "1px solid rgba(226,232,240,0.9)",
            }}
          >
            <div
              style={{
                width: 10,
                height: 10,
                borderRadius: 999,
                background: "#3B82F6",
              }}
            />

            <div
              style={{
                fontSize: 17,
                color: "#1E3A8A",
                fontWeight: 600,
              }}
            >
              {tagline}
            </div>
          </div>

          <div
            style={{
              marginTop: 18,
              fontSize: 16,
              color: "#475569",
            }}
          >
            GitHub: github.com/Dhipin1 • LinkedIn:
            linkedin.com/in/dhipin-subhash-0008b1255
          </div>
        </div>
      </div>
    ),
    size
  );
}