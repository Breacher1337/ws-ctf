# ws-ctf

CTF field manual: one start page, one mini-guide per problem category.

Guides: unknown (triage), web, pwn, crypto, cracking, reversing,
forensics, stego, privesc, shells, linux-post, windows-post, ad, recon, misc, stuck, and a tools
inventory.

Each guide: recognition cues → first moves (commands) → tools → where to
look in the reference libraries. Online versions linked at the bottom of
each guide.

- Browsable offline: clone or open `index.html`
- Browsable online: https://breacher1337.github.io/ws-ctf/
- `toolbox/` — tool library generator (`build-library.sh`): checks the live
  system and produces a categorized catalog of every CTF tool (installed vs
  missing, UI type, launch command). The generated files are local-only
  (gitignored) — personal system inventory stays off the repo.

Note: the "Where to look" links inside the guides point into the full
local reference site (HackTricks, PayloadsAllTheThings, GTFOBins, etc.),
which lives on the laptop at ~/ctf/site/ and is too big to mirror here.
