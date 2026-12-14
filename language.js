(() => {
  const key = 'portfolio-language';
  const lang = document.documentElement.lang;
  // Only the neutral home URL redirects. Direct links always open in their stated language.
  if (lang === 'fr' && location.pathname.endsWith('/')) {
    let saved;
    try { saved = localStorage.getItem(key); } catch {}
    const preferred = (navigator.languages || [navigator.language])
      .map(code => code.split('-')[0]).find(code => ['fr', 'en'].includes(code));
    if ((saved || preferred) === 'en') {
      location.replace('en/' + location.search + location.hash);
      return;
    }
  }
  document.addEventListener('DOMContentLoaded', () => {
    document.querySelectorAll('.languages a').forEach(link => {
      link.search = location.search;
      link.hash = location.hash;
      link.addEventListener('click', () => {
        try { localStorage.setItem(key, link.hreflang); } catch {}
      });
    });
  });
})();
