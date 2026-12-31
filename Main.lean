import VersoBlog
import Profile

open Verso Genre Blog
open Lean (Html)

private def siteUrl := "https://seasawher.github.io/"
private def avatarPath := "assets/avatar.jpg"

open Output Html Template in
def profileMain (name otherName otherLang spinLabel : String) (content : Html) : Html :=
  html%{
    <main>
      <div class="identity">
        <button class="avatar" type="button" aria-label={spinLabel}>
          <img src={avatarPath} width="200" height="200" alt={name} draggable="false"/>
        </button>
        <div>
          <h1>{name}</h1>
          <p lang={otherLang}>{otherName}</p>
          <div class="actions">
            <a href="https://github.com/Seasawher">
              <img src="assets/icons.svg#github" alt="" width="18" height="18"/>
              GitHub
            </a>
            <a href="https://seasawher.fanbox.cc/">
              <img src="assets/icons.svg#fanbox" alt="" width="18" height="18"/>
              pixivFANBOX
            </a>
            <a href={siteUrl ++ "blog/"}>
              <img src="assets/icons.svg#blog" alt="" width="18" height="18"/>
              Blog
            </a>
          </div>
        </div>
      </div>
      <article>{content}</article>
    </main>
  }

open Output Html Template in
def profileTheme : Theme := { Theme.default with
  pageTemplate := do
    let .seq nodes ← param (α := Html) "content"
      | throw <| .wrongParamType "content" ``Html
    let (ja, en) := Profile.translations nodes
    return html%{
      {profileMain Profile.ja.titleString Profile.en.titleString "en" "プロフィール画像を回す" ja}
      <template id="english">
        {profileMain Profile.en.titleString Profile.ja.titleString "ja" "Spin profile picture" en}
      </template>
    }
  primaryTemplate := do
    let title := Profile.ja.titleString
    let description := "Lean 言語と数学が好きです"
    let imageUrl := siteUrl ++ avatarPath
    return html%{
      <html lang="ja">
        <head>
          <meta charset="utf-8"/>
          <meta name="viewport" content="width=device-width, initial-scale=1"/>
          <meta name="color-scheme" content="light"/>
          <title>{title}</title>
          <meta name="description" content={description}/>
          <meta property="og:type" content="website"/>
          <meta property="og:url" content={siteUrl}/>
          <meta property="og:locale" content="ja_JP"/>
          <meta property="og:title" content={title}/>
          <meta property="og:description" content={description}/>
          <meta property="og:image" content={imageUrl}/>
          <meta property="og:image:alt" content={title}/>
          <meta name="twitter:card" content="summary"/>
          <meta name="twitter:title" content={title}/>
          <meta name="twitter:description" content={description}/>
          <meta name="twitter:image" content={imageUrl}/>
          <meta name="twitter:image:alt" content={title}/>
          {← builtinHeader}
          <link rel="icon" href="data:,"/>
          <link rel="stylesheet" href="assets/profile.css"/>
          <script type="module" src="assets/language.js"></script>
          <script type="module" src="assets/avatar.js"></script>
        </head>
        <body>
          <header>
            <div class="bar">
              <div class="languages" role="group" aria-label="言語">
                <button type="button" lang="en" aria-pressed="false">English</button>
                <button type="button" lang="ja" aria-pressed="true">日本語</button>
              </div>
            </div>
          </header>
          {← param "content"}
        </body>
      </html>
    }
}

def profileSite : Site :=
  .page `Profile Profile.document #[.static "assets" "assets"]

def main := blogMain profileTheme profileSite
