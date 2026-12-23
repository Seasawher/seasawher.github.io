import VersoBlog
import Profile

open Verso Genre Blog Site Syntax
open Lean (Html)

open Output Html Template in
def profileTheme : Theme := { Theme.default with
  primaryTemplate := do
    return html%{
      <html lang="en">
        <head>
          <meta charset="utf-8"/>
          <meta name="viewport" content="width=device-width, initial-scale=1"/>
          <meta name="color-scheme" content="light dark"/>
          <title>Asei Inoue (井上亜星) · Seasawher</title>
          <link rel="icon" href="data:,"/>
          {← builtinHeader}
          <link rel="stylesheet" href="assets/profile.css"/>
        </head>
        <body>
          <main>{← param "content"}</main>
        </body>
      </html>
    }
}

def profileSite : Site := site Profile /
  static "assets" ← "assets"

def main := blogMain profileTheme profileSite
