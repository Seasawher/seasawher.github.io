import VersoBlog

open Verso.Output Html
open Lean (Html)

namespace Profile.SpeakerDeck

private def link (event slug : String) : Html :=
  html%{
    <a href={s!"https://speakerdeck.com/inoueasei/{slug}"} title="Speaker Deck">
      <img src="assets/icons.svg#speakerdeck" alt={s!"Speaker Deck ({event})"} width="18" height="18"/>
    </a>
  }

def fpMatsuri2025 := link "関数型まつり2025"
  "leanyan-yu-haxin-shi-dai-nochun-cui-guan-shu-xing-yan-yu-ninareruka"

def tpp2025 := link "TPP 2025"
  "leandeben-wozhi-bi-suru"

def lambdaKansai2026 := link "λ Kansai in Winter 2026"
  "lean-puroziekutonoyi-cun-guan-xi-wo-zi-dong-geng-xin-suru"

def aiForMath2026 := link "AI for Math 2026"
  "lean-hazheng-ming-nozheng-sisawoque-ren-surutamedakenoturututesi-tutemasenka"

def tpp2026 := link "TPP 2026"
  "slide-aa115490-ea99-4286-9de2-40794f4e861f"

end Profile.SpeakerDeck
