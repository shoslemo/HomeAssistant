# Home Assistant Retro TUI (80s DOS & IBM 3270)

Et retro-inspirert terminalgrensesnitt (TUI) for **Home Assistant** med klassisk 80-talls DOS- og IBM 3270 / ISPF-mainframe-følelse — både for daglig styring og avansert feilsøking.

## Funksjoner

- 🎨 **12 retro-temaer med live forhåndsvisning** – bl.a. *DOS blå/hvit*, *Mørk blå/hvit*, *Neon Grønn/Sort*, *IBM 3270 Grønn*, *IBM 3270 ISPF*, *Sort/gul (Amber)*, *Commodore 64*, *Borland Skifer*, *VT220 Papir* og *Solarized Retro*
- 🖥️ **5 sider med gjennomgående toppmeny og hurtigtastlinje**:
  - **Konsoll**: 4-kolonners oversikt (*Areas → Domener → Enheter → Detaljer*) med live-logg
  - **IBM 3270 Inspektør (`F3` / `i`)**: Live-søk i alle entiteter, ISPF-kontrollskjema med brytere/tekstbokser/velgere, debug REST state- og attributt-redigering, tjenestekall, **Rå JSON** og **historikk med sparkline & blokk-graf** (`6t` / `24t` / `72t`)
  - **SysMon (`y`)**: Systemhelse med utilgjengelige entiteter, batterioversikt med fremdriftsbar, aktive varsler, ASCII domene-statistikk og HA systemkontroll (*check_config*, *reload*, *restart*)
  - **Wallboard (`w`)**: Flere navngitte Wallboards med valgfritt rutenett (`2x1` til `4x3`), egne valgte entiteter og 4 rute-typer (**Store 7-segment-tall**, **Historikk-sparkline**, **Multi-entitet** og **To-Do-liste**) lagret i `~/.ha_dos_wallboards.json`
  - **To-Do (`n` / `Shift+T`)**: Se og rediger Home Assistant `todo.*`-lister (kryss av, legg til med forfallsdato, rediger, slett og rydd fullførte)
- ⌨️ **IBM TSO Kommandolinje (`:`)** – lynrask styring (`on`, `off`, `toggle`, `dim`, `temp`, `vol`, `pos`, `go`, `set`, `call`, `watch`, `theme`, `profile`, `page`, `tmpl`, `reload`, `lock`, `unlock`, `export`) med **inline ghost-text autocomplete** (godtas med `Enter` / `→` / `Tab`), **live-filtrert forslagsliste**, piltastvalg og kommandohistorikk
- 🔒 **Lokal Read-Only-mode med valgfri PIN (`Shift+L`)** – hindrer skrivehandlinger i `Retro-UI-py` (endrer ingenting i selve HA). Støtter kryptert PIN-hash (kan settes ved førstegangsoppsett eller i **Oppsett**), valgfritt *Start alltid i Read-Only* (`--readonly`) og *Auto-lås* etter inaktivitet
- 🛠️ **Innebygde HA Debug-verktøy**:
  - **Live WebSocket Event-monitor (`o`)** for `ALLE (*)`, `state_changed`, `call_service`, `automation_triggered`, `zha_event` m.m. med pause og JSON-visning
  - **Jinja2 Template-tester (`g`)** mot `/api/template` med ferdige eksempler og historikk
  - **HA Error Log-leser (`Shift+E`)** mot `/api/error_log` med nivåfilter og søk
  - **Automasjons-tidslinje (`Shift+A`)** sortert etter sist utløst (`last_triggered`)
- ⚡ **Rask styring & overvåkning**:
  - Direkte **`+` / `-`** hurtigjustering av lysstyrke, temperatur, volum, cover, vifte og `input_number` med retro skyvebarer (`[███████░░░]`)
  - **Watch-stripe (`Shift+W`)** som overvåker opptil 4 entiteter i sanntid med varselblink (og valgfritt lydsignal)
  - **Eksport (`x`)** av entitet (JSON), historikk (CSV), live-logg og HA Error Log til `~/ha_exports/`
- 🔐 **Enkel oppstartsmeny & flere HA-profiler** – legg inn HA URL og token via meny ved første oppstart (ingen redigering av kildekoden nødvendig), og bytt mellom flere HA-servere med `p`
- ⚙️ **Tilpassbar visning** – rammestil (*Dobbel IBM 3270 ╔═╗*, *Enkel DOS*, *ASCII*), klassisk/kompakt header og bunnlinje, live-logg av/på og høyde, enhetsvisning (*Navn / ID / Begge*), sortering, alle HA-domener, valgfri retro boot-sekvens og musestøtte
- ⏱️ **Live nedtelling & «Spiller nå»**:
  - **Nedtellingstimere (`timer.*`)** teller ned live i sanntid (`finishes_at`) i Konsoll, Inspektør, Wallboard (store 7-segment-tall + fremdriftsbar), Watch-stripe og TSO, med full kontroll (*Start*, *Pause*, *Avbryt*, *Fullfør*, *Start med varighet*)
  - **Tidsstempel-sensorer (`device_class: timestamp`)** viser live relativ tid (f.eks. `om 14m 20s` / `for 5m siden`)
  - **Mediaspillere (`media_player.*`)** som Apple TV, Sonos og Spotify viser hva som spilles av (*serie/sesong/episode*, *artist – tittel*, *app/kilde*, *album*), **live avspillingsfremdrift** (`MM:SS / MM:SS`) samt *Forrige/Neste spor* og *Mute*
- 🔌 **Sanntids WebSocket** – løpende oppdatering av tilstander og hendelseslogg

---

## Installasjon

### Mac

#### Forutsetninger
- Python 3.9 eller høyere
- `pip` (pakkebehandler)

#### Trinn-for-trinn

1. **Klone eller last ned prosjektet:**
   ```bash
   cd ~/ha-tui
   ```

2. **Opprett virtuelt miljø:**
   ```bash
   python3 -m venv .venv
   source .venv/bin/activate
   ```

3. **Installer avhengigheter:**
   ```bash
   pip install requests websocket-client
   ```

4. **Kjør programmet:**
   ```bash
   .venv/bin/python Retro-UI-py
   ```
   Ved første oppstart åpnes tilkoblingsmenyen automatisk slik at du kan legge inn HA URL og token direkte.

---

### Windows

#### Forutsetninger
- Python 3.9 eller høyere fra [python.org](https://www.python.org/downloads/)
- Windows Terminal / PowerShell eller Git Bash

#### Trinn-for-trinn

1. **Last ned eller klone prosjektet** til en mappe

2. **Åpne PowerShell** og naviger til mappen:
   ```powershell
   cd C:\Path\To\ha-tui
   ```

3. **Opprett virtuelt miljø:**
   ```powershell
   python -m venv .venv
   .venv\Scripts\Activate.ps1
   ```

   *Hvis du får en feilmelding om execution policy, kjør:*
   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   ```

4. **Installer avhengigheter:**
   ```powershell
   pip install requests websocket-client windows-curses
   ```

5. **Kjør programmet:**
   ```powershell
   .venv\Scripts\python.exe Retro-UI-py
   ```

---

### Linux (Ubuntu/Debian)

#### Forutsetninger
- Python 3.9 eller høyere
- `pip`

#### Trinn-for-trinn

1. **Installer Python og pip:**
   ```bash
   sudo apt update
   sudo apt install python3 python3-pip python3-venv
   ```

2. **Klone eller last ned prosjektet:**
   ```bash
   cd ~/ha-tui
   ```

3. **Opprett virtuelt miljø:**
   ```bash
   python3 -m venv .venv
   source .venv/bin/activate
   ```

4. **Installer avhengigheter:**
   ```bash
   pip install requests websocket-client
   ```

5. **Kjør programmet:**
   ```bash
   .venv/bin/python Retro-UI-py
   ```

---

## Førstegangs oppsett

### 1. Opprett Long-Lived Access Token i Home Assistant
1. Åpne Home Assistant i nettleseren
2. Klikk på profilbildet ditt nederst i venstremenyen → **Sikkerhet**
3. Bla ned til **Long-lived access tokens**, opprett et nytt token og kopier det

### 2. Koble til via oppstartsmenyen
Når du starter `Retro-UI-py` første gang, åpnes **Home Assistant – Førstegangsoppsett**:
1. Velg **Profil** (valgfritt navn, f.eks. `Hjemme` eller `Hytte`)
2. Velg **HA URL** (f.eks. `http://192.168.1.10:8123` eller `https://ha.mittdomene.no`)
3. Velg **Token** og lim inn tokenet ditt
4. Velg **«Test og lagre tilkobling»** – programmet tester `/api/` og lagrer konfigurasjonen automatisk

### Konfigurasjonsfiler (`~/.ha_dos_tui.conf` & `~/.ha_dos_wallboards.json`)
- **`~/.ha_dos_tui.conf`** (`chmod 600`): Lagrer HA URL, token, profiler, tema, visningsvalg, favoritter, Watch-liste, Read-Only-valg og kryptert PIN-hash (SHA-256 med salt).
- **`~/.ha_dos_wallboards.json`**: Lagrer alle dine egendefinerte Wallboards, rutenettstørrelser og rute-oppsett.

### Kommandolinjeflagg

```bash
python3 Retro-UI-py --setup              # Åpne tilkoblingsmenyen ved oppstart
python3 Retro-UI-py --inspector          # Start direkte på IBM 3270 Inspektør
python3 Retro-UI-py --sysmon             # Start direkte på SysMon (Systemhelse)
python3 Retro-UI-py --wallboard          # Start direkte på Retro Wallboard
python3 Retro-UI-py --todo               # Start direkte på To-Do-lister
python3 Retro-UI-py --readonly           # Start i lokal Read-Only-mode
python3 Retro-UI-py --profile Hytte      # Start med en bestemt HA-profil
python3 Retro-UI-py --config ./min.conf  # Bruk egendefinert konfigfil
```

---

## Brukerveiledning

### Generell navigasjon & sider

| Tast | Handling |
|------|----------|
| **:** | Åpne **IBM TSO Kommandolinje** (inline ghost-text + live forslag, `Enter`/`→`/`Tab`/`↓`/`↑`) |
| **m** eller **F9** | Aktiver/forlat gjennomgående toppmeny (`←`/`→`, `↓`/`Enter`, `ESC`) |
| **i** eller **F3** | Bytt mellom **Konsoll** og **IBM 3270 Inspektør** |
| **y** | Åpne/bytt til **SysMon** (Systemhelse & kontroll) |
| **w** | Åpne/bytt til **Wallboard** (Egne boards & ruter) |
| **n** eller **Shift+T** | Åpne/bytt til **To-Do-lister** |
| **Shift+L** | Aktiver / lås opp lokal **Read-Only-mode** (PIN hvis satt) |
| **Tab / Shift+Tab** | Bytt mellom paneler |
| **↑ / ↓ / PgUp / PgDn** | Bla i lister, skjemaer og detaljer |
| **Space** | Toggle enhet (på/av, kjør scene/script) |
| **+ / -** | Hurtigjuster lysstyrke, temperatur, volum, cover, vifte eller tall |
| **Enter** | Åpne kontroll-vindu / rediger felt / hopp til Inspektør |
| **Mus** | Klikk på toppmeny, nedtrekksmenyer, paneler og forslag |

### Globale hurtigtaster & debug-verktøy

| Tast | Handling |
|------|----------|
| **o** | Åpne **Live WebSocket Event-monitor** |
| **g** | Åpne **Jinja2 Template-tester** (`/api/template`) |
| **Shift+E** | Åpne **HA Error Log** (`/api/error_log`) |
| **Shift+A** | Åpne **Sist utløste automasjoner** (`last_triggered`) |
| **f** | Legg til / fjern favoritt (`*`) |
| **Shift+W** | Legg til / fjern fra live **Watch-stripe** (maks 4) |
| **x** | Eksporter entitet (JSON), historikk (CSV) eller logg (TXT) til `~/ha_exports/` |
| **p** | Hurtigbytt HA-profil (eller opprett/slett profiler) |
| **u** | Åpne tilkoblings- og profiloppsett |
| **l** | Åpne full live-logg |
| **r** eller **F5** | Oppdater states, områder og historikk fra HA |
| **t** | Endre tittel i topplinjen |
| **h** eller **?** | Åpne hjelp og full hurtigtastoversikt |
| **q** eller **F10** | Lagre konfigurasjon og avslutt |

### Konsoll-spesifikke taster

| Tast | Handling |
|------|----------|
| **d** eller **F2** | Bytt mellom favoritt-visning og vanlig visning |
| **F1** | Sykle visningsmodus (*Domene / Favoritter / Søk*) |
| **s** / **c** | Søk i alle entiteter / nullstill søk |

### Inspektør-spesifikke taster (IBM 3270)

| Tast | Handling |
|------|----------|
| **F2** eller **/** | Aktiver live-søk i `SØK ===>` (filtrerer mens du skriver) |
| **F4** | Filtrer på valgt HA-domene (`ALLE` eller spesifikt domene) |
| **j** eller **F7** | Sykle nedre panel: **Tabell → Rå JSON → Historikk/Graf** |
| **v** | Vis historikk og bytt tidsrom (`6t` / `24t` / `72t`) |
| **k** eller **F6** | Kall valgfri HA-tjeneste med JSON-payload |
| **e** eller **F8** | Overstyr state direkte (Debug REST API) |
| **c** | Nullstill søk og domene-filter |

### Wallboard-spesifikke taster

| Tast | Handling |
|------|----------|
| **[** / **]** | Bytt mellom dine lagrede Wallboards |
| **e** | Rediger valgt rute (tittel, visningstype: Enkel / Graf / Multi / To-Do, velg entiteter) |
| **b** | Administrer Wallboards (opprett nytt, endre rutenett `2x1`–`4x3`, gi navn, slett) |
| **1–9** | Hurtig-toggle rute 1–9 (eller åpne To-Do for To-Do-rute) |
| **Piltaster** | Velg rute (`Space` toggler, `+`/`-` justerer, `Enter` åpner i Inspektør/To-Do) |

### To-Do-spesifikke taster (`n` / `Shift+T`)

| Tast | Handling |
|------|----------|
| **Tab** / **←** / **→** | Bytt mellom listekolonne og punktliste |
| **Space** / **Enter** | Kryss av / gjenåpne valgt punkt |
| **a** | Legg til nytt punkt (med valgfri forfallsdato) |
| **e** | Rediger tekst og forfallsdato på valgt punkt |
| **d** | Slett valgt punkt |
| **x** | Rydd alle fullførte punkter i listen |
| **v** | Vis / skjul fullførte punkter |

### Eksempler på IBM TSO-kommandoer (`:`)

```text
go stue                 # Live-filtrerer entiteter (domene valgfritt) – velg med ↓ og Enter
go l.st                 # Kortform med domene-prefix (light.* med 'st')
dim light.stue_tak 50%  # Sett lysstyrke (viser kun lys og ferdige %-forslag underveis)
temp climate.stue 22.5  # Sett temperatur
vol media_player.tv 35% # Sett volum
on / off / toggle <id>  # Slå på, av eller bytt tilstand
set <id> <state>        # Debug REST state override
call light.turn_on {"entity_id":"light.stue_tak","brightness":180}
watch sensor.ute_temp   # Pin entitet til live Watch-stripe
theme neon              # Bytt tema til Neon Grønn/Sort
profile Hytte           # Bytt til annen HA-profil
page sysmon             # Bytt side (konsoll / inspektør / sysmon / wallboard)
tmpl {{ now() }}        # Evaluer Jinja2-mal direkte
reload automations      # Reload automations / scripts / scenes / templates / core
export light.stue_tak   # Eksporter entitet som JSON til ~/ha_exports/
```


## Bidra

Har du ideer til nye funksjoner, funnet en feil, eller vil legge til et nytt retro-tema? Pull requests og Issues er hjertelig velkomne!

## Lisens & Ansvarsfraskrivelse

Dette prosjektet er lisensiert under [GNU General Public License v3.0](LICENSE) – du står fritt til å bruke, endre og dele det videre, men alle distribuerte endringer og videreutviklinger må også være åpen kildekode under samme lisens.

Programvaren leveres «som den er» (as is), uten garantier av noe slag. Bruk skjer på eget ansvar. Verktøyet gir tilgang til kraftige funksjoner (som `set` / REST state override og direkte tjenestekall) – ta gjerne backup av Home Assistant før du eksperimenterer.
---

## Skjermbilder

<img width="1290" height="1314" alt="image" src="https://github.com/user-attachments/assets/aa5988b1-47f1-42ec-ad03-959d812faf16" />
<img width="1290" height="1330" alt="image" src="https://github.com/user-attachments/assets/541352f8-37d5-46d7-babf-fdad3147309c" />
<img width="1290" height="1329" alt="image" src="https://github.com/user-attachments/assets/56fcc6ab-212a-434c-89e0-79e1664524c2" />
<img width="1290" height="1291" alt="image" src="https://github.com/user-attachments/assets/271a4878-eed4-4730-8adc-1cd842a92039" />
<img width="1290" height="1321" alt="image" src="https://github.com/user-attachments/assets/89fe1989-0a4e-4e2e-9561-d7d84c83e78c" />
<img width="1290" height="1304" alt="image" src="https://github.com/user-attachments/assets/d25811e7-3b8d-44e8-9a17-58a0c01b47f8" />
<img width="1290" height="1347" alt="image" src="https://github.com/user-attachments/assets/aded929a-dca9-4100-9d97-c74103a9b57c" />
<img width="1290" height="1347" alt="image" src="https://github.com/user-attachments/assets/f0b0868f-6b3f-496d-8f53-97ad49abccb8" />
<img width="1290" height="1298" alt="image" src="https://github.com/user-attachments/assets/b5785435-4879-4993-953a-eb13c91f9c28" />
<img width="1290" height="1347" alt="image" src="https://github.com/user-attachments/assets/73ebcf6a-bba1-4999-960d-5932bcbd937d" />
<img width="1290" height="1322" alt="image" src="https://github.com/user-attachments/assets/bc2ab1f3-00a8-426b-acd7-cfbe5e3a7610" />
<img width="1290" height="1329" alt="image" src="https://github.com/user-attachments/assets/34cfee17-af0f-4017-9c31-556cb152d418" />
<img width="1290" height="1314" alt="image" src="https://github.com/user-attachments/assets/df9b5060-ab45-41ac-821b-f7931faf6e58" />
<img width="1290" height="1305" alt="image" src="https://github.com/user-attachments/assets/296cadca-7cb5-48de-8ba3-468646cc4bee" />

