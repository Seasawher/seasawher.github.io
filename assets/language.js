const nav = document.querySelector("header nav");
const links = [...nav.querySelectorAll("a[hreflang]")];
const initialLang = document.documentElement.lang;
const alternate = links.find(link => link.lang !== initialLang);

function profile(doc) {
  return {
    title: doc.title,
    label: doc.querySelector("header nav").getAttribute("aria-label"),
    main: doc.querySelector("main"),
  };
}

// Keep both translations in memory, with only the active one in the document.
const pages = new Map([[initialLang, profile(document)]]);
async function loadTranslation() {
  const response = await fetch(alternate.href);
  if (!response.ok) return;
  const doc = new DOMParser().parseFromString(await response.text(), "text/html");
  if (doc.documentElement.lang === alternate.lang && doc.querySelector("main article")) {
    pages.set(alternate.lang, profile(doc));
  }
}
const ready = loadTranslation().catch(() => {}); // Keep the ordinary links as a fallback.

function show(lang) {
  const page = pages.get(lang);
  if (document.documentElement.lang === lang) return;

  // Match the heading or list entry nearest the fixed header across translations.
  const markers = "article h2, article dt";
  const edge = document.querySelector("header").getBoundingClientRect().bottom;
  const offsets = [...document.querySelectorAll(markers)].map(el => el.getBoundingClientRect().top);
  const index = offsets.reduce((i, y, j) => Math.abs(y - edge) < Math.abs(offsets[i] - edge) ? j : i, 0);
  const atTop = window.scrollY <= 0;
  const atBottom = window.scrollY + window.innerHeight >= document.documentElement.scrollHeight - 1;

  document.querySelector("main").replaceWith(page.main);
  document.documentElement.lang = lang;
  document.title = page.title;
  nav.setAttribute("aria-label", page.label);
  for (const link of links) {
    link.setAttribute("aria-current", link.lang === lang ? "page" : "false");
  }

  if (atTop) return;
  const marker = page.main.querySelectorAll(markers)[index];
  if (atBottom) window.scrollTo(0, document.documentElement.scrollHeight);
  else if (marker) window.scrollBy(0, marker.getBoundingClientRect().top - offsets[index]);
}

let requested = initialLang;
for (const link of links) {
  link.addEventListener("click", async event => {
    if (event.button !== 0 || event.ctrlKey || event.metaKey || event.shiftKey || event.altKey) return;
    event.preventDefault();
    requested = link.lang;
    await ready;
    if (requested !== link.lang || requested === document.documentElement.lang) return;

    const url = new URL(link.href);
    url.search = location.search;
    url.hash = location.hash;
    if (!pages.has(requested)) return location.assign(url);
    history.pushState(null, "", url);
    show(requested);
  });
}

window.addEventListener("popstate", () => {
  requested = links.find(link => link.pathname === location.pathname)?.lang ?? initialLang;
  if (pages.has(requested)) show(requested);
  else location.reload();
});
