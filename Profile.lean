import VersoBlog
import Profile.En
import Profile.Ja

open Verso Genre Blog Doc
open Lean (Html)

namespace Profile

def ja : Part Page := %doc Profile.Ja
def en : Part Page := %doc Profile.En

def document : Part Page := { ja with
  content := ja.content ++ en.content
  subParts := ja.subParts ++ en.subParts
}

-- Verso renders the preamble blocks first, followed by the top-level sections.
def translations (nodes : Array Html) : Html × Html :=
  let preambles := document.content.size
  let englishSections := preambles + ja.subParts.size
  let japanese := nodes.extract 0 ja.content.size ++ nodes.extract preambles englishSections
  let english := nodes.extract ja.content.size preambles ++ nodes.extract englishSections
  (.seq japanese, .seq english)

end Profile
