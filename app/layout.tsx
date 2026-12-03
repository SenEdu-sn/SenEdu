import type { Metadata } from "next";
import { Literata, Archivo } from "next/font/google";
import "./globals.css";
import { EnTeteSite } from "@/components/EnTeteSite";
import { PiedDePage } from "@/components/PiedDePage";

const literata = Literata({
  subsets: ["latin"],
  variable: "--font-literata",
  display: "swap",
});

const archivo = Archivo({
  subsets: ["latin"],
  variable: "--font-archivo",
  display: "swap",
});

const description =
  "Fiches de cours et annales corrigées pour le BFEM, le bac et les concours des grandes écoles.";

export const metadata: Metadata = {
  title: "SenEdu — Le programme sénégalais, chapitre par chapitre",
  description,
  // Ce que WhatsApp, Facebook ou LinkedIn affichent quand on partage un lien.
  // L'image elle-même est app/opengraph-image.png.
  openGraph: {
    title: "SenEdu — Le programme sénégalais, chapitre par chapitre",
    description,
    siteName: "SenEdu",
    locale: "fr_SN",
    type: "website",
  },
};

export default function RootLayout({
  children,
}: Readonly<{ children: React.ReactNode }>) {
  return (
    <html lang="fr" className={`${literata.variable} ${archivo.variable}`}>
      <body>
        {/* En-tête et bas de page communs à toutes les pages du site. */}
        <EnTeteSite />
        <div id="contenu">{children}</div>
        <PiedDePage />
      </body>
    </html>
  );
}
