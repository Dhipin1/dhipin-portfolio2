"use client";

import { useState } from "react";
import Container from "@/components/ui/Container";
import SectionHeading from "@/components/ui/SectionHeading";
import Card from "@/components/ui/Card";
import Button from "@/components/ui/Button";
import Toast from "@/components/ui/Toast";
import CopyButton from "@/components/ui/CopyButton";
import { profile } from "@/content/profile";
import GithubIcon from "@/components/icons/GithubIcon";
import LinkedInIcon from "@/components/icons/LinkedInIcon";
import { Mail, MapPin, Phone } from "lucide-react";

export default function Contact() {
  const [loading, setLoading] = useState(false);
  const [status, setStatus] = useState<string | null>(null);

  const [toastOpen, setToastOpen] = useState(false);
  const [toastMsg, setToastMsg] = useState("Copied!");
  const [toastVariant, setToastVariant] = useState<
    "default" | "success" | "error"
  >("success");

  async function onSubmit(e: React.FormEvent<HTMLFormElement>) {
    e.preventDefault();
    setLoading(true);
    setStatus(null);

    const form = new FormData(e.currentTarget);
    const payload = Object.fromEntries(form.entries());

    try {
      const res = await fetch("/api/contact", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(payload),
      });
      if (!res.ok) throw new Error("Request failed");

      setStatus("Message sent successfully. I’ll get back to you soon.");
      setToastMsg("Message sent successfully.");
      setToastVariant("success");
      setToastOpen(true);
      (e.currentTarget as HTMLFormElement).reset();
    } catch {
      setStatus("Could not send message right now. Please email me directly.");
      setToastMsg("Could not send. Try email instead.");
      setToastVariant("error");
      setToastOpen(true);
    } finally {
      setLoading(false);
    }
  }

  return (
    <section id="contact">
      <Container className="py-16 sm:py-20">
        <SectionHeading
          title="Contact"
          eyebrow="Let’s talk"
          description="Professional contact form + direct links + copy email."
        />

        <div className="grid gap-6 lg:grid-cols-2">
          <Card className="p-6">
            <h3 className="font-display text-xl text-primary dark:text-white">
              Send a Message
            </h3>

            <form onSubmit={onSubmit} className="mt-4 space-y-3">
              <input
                name="company"
                className="hidden"
                tabIndex={-1}
                autoComplete="off"
              />

              <div className="grid gap-3 sm:grid-cols-2">
                <label className="space-y-1">
                  <span className="text-sm text-slate-600 dark:text-slate-300">
                    Name
                  </span>
                  <input
                    name="name"
                    required
                    className="w-full rounded-xl2 border border-slate-200/70 dark:border-slate-700/70 bg-white/40 dark:bg-slate-900/20 px-4 py-3 text-sm"
                    placeholder="Your name"
                  />
                </label>

                <label className="space-y-1">
                  <span className="text-sm text-slate-600 dark:text-slate-300">
                    Email
                  </span>
                  <input
                    name="email"
                    type="email"
                    required
                    className="w-full rounded-xl2 border border-slate-200/70 dark:border-slate-700/70 bg-white/40 dark:bg-slate-900/20 px-4 py-3 text-sm"
                    placeholder="you@example.com"
                  />
                </label>
              </div>

              <label className="space-y-1 block">
                <span className="text-sm text-slate-600 dark:text-slate-300">
                  Subject
                </span>
                <input
                  name="subject"
                  className="w-full rounded-xl2 border border-slate-200/70 dark:border-slate-700/70 bg-white/40 dark:bg-slate-900/20 px-4 py-3 text-sm"
                  placeholder="Recruiter / Collaboration / Opportunity"
                />
              </label>

              <label className="space-y-1 block">
                <span className="text-sm text-slate-600 dark:text-slate-300">
                  Message
                </span>
                <textarea
                  name="message"
                  required
                  rows={6}
                  className="w-full rounded-xl2 border border-slate-200/70 dark:border-slate-700/70 bg-white/40 dark:bg-slate-900/20 px-4 py-3 text-sm"
                  placeholder="Write your message..."
                />
              </label>

              <button
                type="submit"
                disabled={loading}
                className="rounded-full bg-accent px-5 py-3 text-sm font-medium text-white hover:shadow-glow transition disabled:opacity-60"
              >
                {loading ? "Sending..." : "Send Message"}
              </button>

              {status ? (
                <p className="text-sm text-slate-600 dark:text-slate-300">
                  {status}
                </p>
              ) : null}
            </form>
          </Card>

          <Card className="p-6">
            <h3 className="font-display text-xl text-primary dark:text-white">
              Direct Contact
            </h3>

            <div className="mt-4 space-y-3 text-slate-600 dark:text-slate-300">
              <p className="flex items-center gap-2">
                <Mail className="h-4 w-4 text-accent" /> {profile.email}
              </p>
              <p className="flex items-center gap-2">
                <Phone className="h-4 w-4 text-accent" /> {profile.phone}
              </p>
              <p className="flex items-center gap-2">
                <MapPin className="h-4 w-4 text-accent" /> {profile.location}
              </p>
            </div>

            <div className="mt-5 flex flex-wrap gap-3">
              <CopyButton
                value={profile.email}
                onCopied={() => {
                  setToastMsg("Email copied to clipboard.");
                  setToastVariant("success");
                  setToastOpen(true);
                }}
              >
                Copy Email
              </CopyButton>

              <Button href={`mailto:${profile.email}`} variant="ghost">
                <span className="inline-flex items-center gap-2">
                  <Mail className="h-4 w-4" /> Email
                </span>
              </Button>
            </div>

            <div className="mt-6 flex flex-wrap gap-3">
              <Button
                href={profile.links.linkedin}
                target="_blank"
                variant="primary"
              >
                <span className="inline-flex items-center gap-2">
                  <LinkedInIcon className="h-4 w-4" /> LinkedIn
                </span>
              </Button>

              <Button
                href={profile.links.github}
                target="_blank"
                variant="ghost"
              >
                <span className="inline-flex items-center gap-2">
                  <GithubIcon className="h-4 w-4" /> GitHub
                </span>
              </Button>
            </div>

            <div className="mt-6">
              <Button
                href={profile.links.resumeDrive}
                target="_blank"
                variant="secondary"
              >
                Resume Download
              </Button>
            </div>
          </Card>
        </div>

        <Toast
          open={toastOpen}
          message={toastMsg}
          variant={toastVariant}
          onClose={() => setToastOpen(false)}
        />
      </Container>
    </section>
  );
}