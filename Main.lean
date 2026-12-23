import VersoBlog
import Profile

open Verso Genre Blog Site Syntax
open Lean (Html)

open Output Html Template in
def profileTheme : Theme := { Theme.default with
  pageTemplate := param "content"
  primaryTemplate := do
    let name ← param (α := String) "title"
    let lang :: _ := (← currentPath).toList
      | return html%{
          <html lang="ja">
            <head>
              <meta charset="utf-8"/>
              <meta name="viewport" content="width=device-width, initial-scale=1"/>
              <meta http-equiv="refresh" content="0; url=ja/"/>
              <link rel="canonical" href="ja/"/>
              <title>{name}</title>
            </head>
            <body>{← param "content"}</body>
          </html>
        }
    let ja := lang == "ja"
    return html%{
      <html lang={lang}>
        <head>
          <meta charset="utf-8"/>
          <meta name="viewport" content="width=device-width, initial-scale=1"/>
          <meta name="color-scheme" content="light"/>
          <title>{name}</title>
          {← builtinHeader}
          <link rel="alternate" hreflang="en" href="en/"/>
          <link rel="alternate" hreflang="ja" href="ja/"/>
          <link rel="icon" href="data:,"/>
          <link rel="stylesheet" href="assets/profile.css"/>
        </head>
        <body>
          <header>
            <div class="bar">
              <nav aria-label={if ja then "言語" else "Language"}>
                <a href="en/" lang="en" hreflang="en" aria-current={if ja then "false" else "page"}>English</a>
                <a href="ja/" lang="ja" hreflang="ja" aria-current={if ja then "page" else "false"}>日本語</a>
              </nav>
            </div>
          </header>
          <main>
            <div class="identity">
              <img class="avatar" src="assets/avatar.jpg" width="200" height="200" alt={name}/>
              <div>
                <h1>{name}</h1>
                <p lang={if ja then "en" else "ja"}>{if ja then "Asei Inoue" else "井上 亜星"}</p>
                <div class="actions">
                  <a href="https://github.com/Seasawher">
                    <img src="assets/icons.svg#github" alt="" width="18" height="18"/>
                    GitHub
                  </a>
                  <a href={lang ++ "/#contact"}>
                    <img src="assets/icons.svg#mail" alt="" width="18" height="18"/>
                    {if ja then "連絡先" else "Contact"}
                  </a>
                </div>
              </div>
            </div>
            <article>{← param "content"}</article>
          </main>
        </body>
      </html>
    }
}

def profileSite : Site := site Profile /
  "en" Profile.En
  "ja" Profile.Ja
  static "assets" ← "assets"

def main := blogMain profileTheme profileSite
