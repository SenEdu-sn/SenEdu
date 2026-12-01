// Bas de page du site.
// Mentions légales et confidentialité viendront quand la société existera.
export function PiedDePage() {
  return (
    <footer className="border-t border-trait">
      <div className="mx-auto flex max-w-6xl flex-wrap items-center justify-between gap-x-8 gap-y-2 px-5 py-8 sm:px-8">
        <span className="font-serif text-lg font-semibold text-vert">
          SenEdu
        </span>
        <a
          href="mailto:senedusn@gmail.com"
          className="py-3 text-encre-douce hover:text-vert"
        >
          Nous écrire
        </a>
        <span className="text-gris">Dakar, Sénégal</span>
      </div>
    </footer>
  );
}
