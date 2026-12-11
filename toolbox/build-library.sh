#!/bin/bash
# build-library.sh — regenerate the CTF toolbox library (LIBRARY.md + LIBRARY.html)
# Catalog format: name|check|category|gui|launch|description
# check = pacman package name (or "cmd:xxx" to check a command in PATH)

CATALOG='Burp Suite|burpsuite|Web & Proxies|GUI|burpsuite|Web proxy: intercept, Repeater, Intruder (limited in Community)
OWASP ZAP|zaproxy|Web & Proxies|GUI|zap-ctf <box-name> (or zaproxy)|Free Burp rival with active scanner, fuzzer, 12 CTF addons installed
zap-ctf-browser|cmd:zap-ctf-browser|Web & Proxies|GUI|zap-ctf-browser (after zap-ctf <box>)|Disposable Firefox through ZAP: isolated profile, auto-proxy, trusted CA — wipe between challenges
jSQL Injection|cmd:jsql|Web & Proxies|GUI|java -jar jsql-injection.jar|Point-and-click SQLi, Ghidra-style tree browsing of dumps
Wireshark|wireshark-qt|Web & Proxies|GUI|wireshark|Packet capture analysis, protocol dissection, stream reassembly
nmap|nmap|Recon & Scanning|CLI|nmap -sV -A -p- <target>|Port/service/OS scanning, NSE scripts
ffuf|cmd:ffuf|Recon & Scanning|CLI|ffuf -u http://x/FUZZ -w words.txt|Fast web fuzzer: dirs, params, vhosts
nuclei|nuclei|Recon & Scanning|CLI|nuclei -u http://x|8,000+ templated vulnerability/misconfig checks
masscan|masscan|Recon & Scanning|CLI|masscan -p80,443 10.0.0.0/8 --rate=1000|Internet-scale port scanning
gobuster|gobuster|Recon & Scanning|CLI|gobuster dir -u http://x -w list|Directory/subdomain brute-forcing
nikto|nikto|Recon & Scanning|CLI|nikto -h http://x|Classic web server scanner
wafw00f|cmd:wafw00f|Recon & Scanning|CLI|wafw00f -a http://x|WAF fingerprinting (check before choosing sqlmap vs ghauri)
arjun|cmd:arjun|Recon & Scanning|CLI|arjun -u http://x|Hidden GET/POST parameter discovery
webtri|cmd:webtri|Recon & Scanning|CLI|webtri http://x|One-shot triage pipeline: WAF + nuclei + dir fuzz + params
sqlmap|sqlmap|Injection & Exploitation|CLI|sqlmap -r request.txt --batch|Automated SQL injection and DB takeover
Ghauri|ghauri|Injection & Exploitation|CLI|ghauri -u "http://x/?id=1"|Modern SQLi, often beats sqlmap behind WAFs
commix|commix|Injection & Exploitation|CLI|commix -u "http://x/?ip=127.0.0.1"|OS command injection, sqlmap-like UX
NoSQLMap|nosqlmap|Injection & Exploitation|TUI|nosqlmap|NoSQL (MongoDB etc.) injection automation
jwt_tool|cmd:jwt_tool|Injection & Exploitation|CLI|python3 jwt_tool.py <token>|JWT tampering, cracking, forgery
tplmap|cmd:tplmap|Injection & Exploitation|CLI|tplmap -u http://x|Server-side template injection (SSTI)
dalfox|cmd:dalfox|Injection & Exploitation|CLI|dalfox url http://x|XSS scanner, param mining and blind XSS
qsreplace|cmd:qsreplace|Injection & Exploitation|CLI|echo "http://x?a=1" \| qsreplace FUZZ|Swap every param value for a payload (URL pipeline glue)
Gopherus|cmd:gopherus|Injection & Exploitation|CLI|gopherus --exploit redis|SSRF gopher:// payload generator (internal port attacks)
Ghidra|ghidra|Reversing & Binary|GUI|ghidraRun|Disassembly + decompiler, the standard for binary RE
radare2|radare2|Reversing & Binary|CLI|r2 -A ./binary|Scriptable reversing framework (r2, rabin2, rafind2)
Cutter|cutter|Reversing & Binary|GUI|cutter|Qt GUI front-end for radare2/rizin
binwalk|binwalk|Reversing & Binary|CLI|binwalk -e firmware.bin|Embedded-file extraction, firmware analysis
binutils|binutils|Reversing & Binary|CLI|objdump -d, strings, nm, readelf|Binary inspection staples
jadx|jadx|Reversing & Binary|GUI|jadx-gui app.apk|Android app decompiler with GUI
jd-gui|jd-gui|Reversing & Binary|GUI|jd-gui|Java .jar decompiler GUI
wine|wine|Reversing & Binary|CLI|wine crackme.exe|Run Windows binaries for Windows-target challenges
gdb + pwndbg|pwndbg|Pwn & Exploitation|TUI|gdb ./binary|Debugger with pwn-friendly UI: heap/stack views, ROP gadgets
pwntools|python-pwntools|Pwn & Exploitation|Python|from pwn import *|Exploit-dev library: packing, shells, remote(), fmtstr
ROPgadget|ropgadget|Pwn & Exploitation|CLI|ROPgadget --binary x|Find ROP chains in binaries
ropper|ropper|Pwn & Exploitation|CLI|ropper --file x|ROP gadget finder (alt to ROPgadget)
z3|python-z3-solver|Pwn & Exploitation|Python|from z3 import *|SMT solver for constraint-heavy crackmes
angr|cmd:angr|Pwn & Exploitation|Python|import angr|Symbolic execution engine
StegSolve|cmd:stegsolve|Stego & Media|GUI|java -jar stegsolve.jar|Image-layer stego viewer (LSB, planes, alpha)
steghide|steghide|Stego & Media|CLI|steghide extract -sf x.jpg|Embed/extract in JPEG/BMP/WAV
zsteg|cmd:zsteg|Stego & Media|CLI|zsteg png.png|PNG/BMP LSB stego detection
sonic-visualiser|sonic-visualiser|Stego & Media|GUI|sonic-visualiser|Audio spectrogram stego (hidden messages in freq domain)
audacity|audacity|Stego & Media|GUI|audacity|Audio editing, spectrogram view, morse/SSTV
exiftool|perl-image-exiftool|Stego & Media|CLI|exiftool x.jpg|Metadata read/strip/fuzz
ImageMagick|imagemagick|Stego & Media|CLI|convert, identify|Image processing, compare (visual diff), split frames
oletools|python-oletools|Stego & Media|CLI|olevba macro.docm|Malicious Office macro analysis
Volatility 3|volatility3|Forensics & Recovery|CLI|vol -f mem.dmp windows.info|RAM dump forensics
Volatility Workbench|cmd:volatility-workbench|Forensics & Recovery|GUI|VolatilityWorkbench|GUI front-end for Volatility
Autopsy|autopsy|Forensics & Recovery|GUI|autopsy|Disk-image forensics GUI (timeline, file carving, keyword search)
testdisk/photorec|testdisk|Forensics & Recovery|TUI|photorec|Deleted-file recovery and partition repair
DB Browser (SQLite)|sqlitebrowser|Forensics & Recovery|GUI|sqlitebrowser data.db|GUI for SQLite DBs (also ZAP .session files)
YARA|yara|Forensics & Recovery|CLI|yara rule.yar sample|Malware pattern matching
hashcat|hashcat|Cracking & Wordlists|CLI|hashcat -m 1000 hash.txt -w rockyou.txt|GPU hash cracking (500+ modes)
John the Ripper|john|Cracking & Wordlists|CLI|john --wordlist=rockyou.txt hash.txt|CPU hash cracking, many formats
Johnny|johnny|Cracking & Wordlists|GUI|johnny|Qt GUI for John the Ripper
ophcrack|ophcrack|Cracking & Wordlists|GUI|ophcrack|Rainbow-table Windows password cracking (GUI)
hydra|hydra|Cracking & Wordlists|CLI|hydra -l admin -P list.txt x ssh|Parallelized network login brute-forcer
medusa|medusa|Cracking & Wordlists|CLI|medusa -h x -U u -P p -M ssh|Login brute-forcer (alt to hydra)
SecLists|seclists|Cracking & Wordlists|Data|/usr/share/seclists/|The wordlist mega-collection (dirs, params, pw, fuzz)
exploitdb|exploitdb|Cracking & Wordlists|CLI|searchsploit apache 2.4|Offline exploit archive search
pycryptodome|python-pycryptodome|Crypto & Math|Python|from Crypto.Cipher import AES|Crypto primitives (your import Crypto is missing this)
python-cryptography|python-cryptography|Crypto & Math|Python|from cryptography...|TLS-era crypto library (installed)
RsaCtfTool|cmd:RsactfTool|Crypto & Math|CLI|RsaCtfTool.py --public key.pem|RSA attack Swiss-army knife
SageMath|sage|Crypto & Math|CLI|sage|Serious math for crypto (lattices, discrete log)
jadx (Android)|jadx|Mobile|GUI|jadx-gui app.apk|APK decompilation (listed under Reversing too)
apktool|apktool|Mobile|CLI|apktool d app.apk|APK disassembly + resource decoding
impacket|python-impacket|Network & Infra|CLI|secretsdump.py, psexec.py|SMB/AD protocol scripts (pentest-leaning)
aircrack-ng|aircrack-ng|Network & Radio|CLI|aircrack-ng cap.pcap|WiFi capture/crack suite
Kismet|kismet|Network & Radio|Web UI|kismet (localhost:2501)|WiFi monitor with modern web interface
GNU Radio|gnuradio|Network & Radio|GUI|gnuradio-companion|SDR flowgraph GUI (radio/hardware challenges)
DBeaver|dbeaver|Scripting & Dev|GUI|dbeaver|Universal DB GUI (MySQL/PG/SQLite/remote)
Python + ipython|ipython|Scripting & Dev|CLI|ipython|REPL for exploit scripting (pwntools, z3, angr live here)
CyberChef|cmd:cyberchef|Scripting & Dev|Web UI|firefox CyberChef.html|Encode/decode/analyze pipeline swiss army knife'

OUTMD="$(dirname "$(readlink -f "$0")")/LIBRARY.md"
OUTHTML="$(dirname "$(readlink -f "$0")")/LIBRARY.html"
mkdir -p "$(dirname "$(readlink -f "$0")")"

is_installed() {
  local check="$1"
  if [[ "$check" == cmd:* ]]; then command -v "${check#cmd:}" >/dev/null 2>&1; else pacman -Q "$check" >/dev/null 2>&1; fi
}

installed=0; missing=0
declare -A CATS
while IFS='|' read -r name check cat gui launch desc; do
  if is_installed "$check"; then status="INSTALLED"; ((installed++)); else status="MISSING"; ((missing++)); fi
  CATS["$cat"]+="$name|$check|$gui|$launch|$desc|$status"$'\n'
done <<< "$CATALOG"

{
  echo "# CTF Toolbox — Library"
  echo
  echo "_Generated $(date '+%Y-%m-%d %H:%M') by \`build-library.sh\` — $installed installed, $missing missing._"
  echo
  for cat in "Web & Proxies" "Recon & Scanning" "Injection & Exploitation" "Reversing & Binary" "Pwn & Exploitation" "Stego & Media" "Forensics & Recovery" "Cracking & Wordlists" "Crypto & Math" "Mobile" "Network & Infra" "Network & Radio" "Scripting & Dev"; do
    [ -z "${CATS[$cat]}" ] && continue
    echo "## $cat"
    echo
    echo "| Tool | Status | UI | Launch | What it does |"
    echo "|---|---|---|---|---|"
    while IFS='|' read -r name check gui launch desc status; do
      [ -z "$name" ] && continue
      mark="✅"; [ "$status" = "MISSING" ] && mark="⬜"
      echo "| **$name** | $mark | $gui | \`$launch\` | $desc |"
    done <<< "${CATS[$cat]}"
    echo
  done
} > "$OUTMD"

{
  echo '<!DOCTYPE html><html><head><meta charset="utf-8"><title>CTF Toolbox</title>'
  echo '<style>body{background:#141824;color:#cdd6f4;font-family:system-ui;max-width:1100px;margin:2em auto;padding:0 1em}'
  echo 'h1{color:#89b4fa}h2{color:#f5c2e7;border-bottom:1px solid #313244;padding-bottom:.2em;margin-top:2em}'
  echo 'table{border-collapse:collapse;width:100%}td,th{border:1px solid #313244;padding:6px 10px;text-align:left;font-size:14px}'
  echo 'th{background:#1e1e2e}code{background:#1e1e2e;color:#a6e3a1;padding:1px 5px;border-radius:3px}'
  echo '.ok{color:#a6e3a1}.miss{color:#6c7086}</style></head><body>'
  echo "<h1>CTF Toolbox</h1><p>Generated $(date '+%Y-%m-%d %H:%M') — $installed installed, $missing missing</p>"
  for cat in "Web & Proxies" "Recon & Scanning" "Injection & Exploitation" "Reversing & Binary" "Pwn & Exploitation" "Stego & Media" "Forensics & Recovery" "Cracking & Wordlists" "Crypto & Math" "Mobile" "Network & Infra" "Network & Radio" "Scripting & Dev"; do
    [ -z "${CATS[$cat]}" ] && continue
    echo "<h2>$cat</h2><table><tr><th>Tool</th><th>UI</th><th>Launch</th><th>What it does</th></tr>"
    while IFS='|' read -r name check gui launch desc status; do
      [ -z "$name" ] && continue
      cls="ok"; [ "$status" = "MISSING" ] && cls="miss"
      echo "<tr class=\"$cls\"><td><span class=\"$cls\">$([ "$status" = INSTALLED ] && echo ✔ || echo ✘)</span> <b>$name</b></td><td>$gui</td><td><code>$launch</code></td><td>$desc</td></tr>"
    done <<< "${CATS[$cat]}"
    echo "</table>"
  done
  echo '</body></html>'
} > "$OUTHTML"

echo "Library written: $OUTMD ($installed installed / $missing missing)"
