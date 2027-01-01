import { defineConfig, fontProviders } from "astro/config";

const face = (weight: number) => ({
  weight,
  style: "normal" as const,
  src: [`@fontsource/bricolage-grotesque/files/bricolage-grotesque-latin-${weight}-normal.woff2`] as [string],
});

export default defineConfig({
  // Also where a build reads what the one before published (src/mileage.ts).
  site: "https://mileage.fwoelffel.me",
  build: { inlineStylesheets: "always" },
  // Self-hosted, with a fallback face sized to its metrics, so the swap does not move the page.
  fonts: [
    {
      provider: fontProviders.local(),
      name: "Bricolage Grotesque",
      cssVariable: "--font-body",
      fallbacks: ["system-ui", "sans-serif"],
      options: {
        variants: [face(300), face(400), face(800)],
      },
    },
  ],
});
