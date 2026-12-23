const languages = document.querySelector(".languages");
const buttons = languages.querySelectorAll("button");
const pages = {
  ja: document.querySelector("main"),
  en: document.getElementById("english").content.querySelector("main"),
};

function show(lang) {
  if (document.documentElement.lang === lang) return;

  // Keep the heading or list entry nearest the header in the same place.
  const markers = "article h2, article dt, #talks + ul li";
  const edge = document.querySelector("header").getBoundingClientRect().bottom;
  const offsets = [...document.querySelectorAll(markers)].map(el => el.getBoundingClientRect().top);
  const index = offsets.reduce((i, y, j) =>
    Math.abs(y - edge) < Math.abs(offsets[i] - edge) ? j : i, 0);
  const atTop = window.scrollY <= 0;
  const atBottom = window.scrollY + window.innerHeight >= document.documentElement.scrollHeight - 1;

  const page = pages[lang];
  document.querySelector("main").replaceWith(page);
  document.documentElement.lang = lang;
  document.title = page.querySelector("h1").textContent;
  languages.setAttribute("aria-label", lang === "ja" ? "言語" : "Language");
  for (const button of buttons) {
    button.setAttribute("aria-pressed", String(button.lang === lang));
  }

  if (atTop) return;
  const marker = page.querySelectorAll(markers)[index];
  if (atBottom) window.scrollTo(0, document.documentElement.scrollHeight);
  else if (marker) window.scrollBy(0, marker.getBoundingClientRect().top - offsets[index]);
}

for (const button of buttons) {
  button.addEventListener("click", () => show(button.lang));
}
