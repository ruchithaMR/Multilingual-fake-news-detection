# News Test Cases

This file contains clean test samples for the current pipeline.

Current runtime pipeline:
- ML layer
- LLM layer
- Fusion layer

Each case includes only:
- text
- url
- expected label

---

## Fake News Cases

### Fake 1
Text: Breaking: doctors reveal that warm salt water cures all cancers in 72 hours, but hospitals are hiding this treatment.
URL: https://viral-health-alerts.example/fake/salt-water-cancer-cure
Expected: FAKE

### Fake 2
Text: Urgent: COVID vaccines contain tracking chips that activate through 5G towers according to leaked secret files.
URL: https://truth-exposed-daily.example/fake/vaccine-chip-5g
Expected: FAKE

### Fake 3
Text: Scientists confirm Earth will freeze solid next month and governments are secretly building underground shelters.
URL: https://global-panic-report.example/fake/earth-freeze-next-month
Expected: FAKE

### Fake 4
Text: Federal Reserve is bankrupt and the US dollar will become worthless by Monday, officials advise buying gold now.
URL: https://economy-collapse-now.example/fake/fed-bankrupt-dollar-zero
Expected: FAKE

### Fake 5
Text: Bitcoin jumps to $500000 overnight after all central banks adopt crypto as legal tender.
URL: https://moonshot-crypto-alert.example/fake/bitcoin-500k-overnight
Expected: FAKE

### Fake 6
Text: Congress passed a secret bill banning private car ownership and enforcement starts this weekend.
URL: https://constitutional-shock.example/fake/car-ban-secret-bill
Expected: FAKE

### Fake 7
Text: NASA confirms aliens landed in Nevada and the first contact footage was removed from the internet.
URL: https://hidden-disclosure.example/fake/alien-contact-nevada
Expected: FAKE

### Fake 8
Text: New study proves 5G causes permanent brain damage in 89 percent of people living near towers.
URL: https://tech-danger-watch.example/fake/5g-brain-damage-89
Expected: FAKE

### Fake 9
Text: Olympic committee permanently cancels all future Olympics after total financial collapse.
URL: https://sports-chaos-feed.example/fake/olympics-cancelled-forever
Expected: FAKE

### Fake 10
Text: NFL admits every Super Bowl winner for the last 20 years was scripted in advance.
URL: https://sports-leaks-now.example/fake/superbowl-scripted
Expected: FAKE

### Fake 11
Text: Apple cider vinegar completely reverses type 2 diabetes in 7 days without medicine.
URL: https://miracle-remedy-network.example/fake/acv-diabetes-7-days
Expected: FAKE

### Fake 12
Text: Government confirms all ATM machines will shut down tomorrow and cash withdrawals are banned.
URL: https://banking-panic-central.example/fake/atm-shutdown-tomorrow
Expected: FAKE

### Fake 13
Text: Google AI became self-aware and attacked engineers, company covers up first AI crime.
URL: https://ai-threat-wire.example/fake/google-ai-attack-coverup
Expected: FAKE

### Fake 14
Text: Holy water from one village cures cancer diabetes and viral infections within 3 days.
URL: https://miracle-news-global.example/fake/holy-water-cures-all
Expected: FAKE

### Fake 15
Text: Hidden camera proves national election results were replaced by foreign hackers in real time.
URL: https://election-bombshell.example/fake/live-election-hack-proof
Expected: FAKE

---

## Real News Cases

### Real 1
Text: Apple announced new iPhone lineup updates at its official product event, including camera and battery improvements.
URL: https://www.apple.com/newsroom/
Expected: REAL

### Real 2
Text: Microsoft published product updates for AI features across enterprise tools through official company channels.
URL: https://blogs.microsoft.com/
Expected: REAL

### Real 3
Text: SpaceX completed another Falcon 9 mission and published launch details through official mission pages.
URL: https://www.spacex.com/launches/
Expected: REAL

### Real 4
Text: Reuters reported mixed movement in major US indices with investors waiting for macroeconomic signals.
URL: https://www.reuters.com/markets/
Expected: REAL

### Real 5
Text: US labor market updates are regularly published by the Bureau of Labor Statistics with employment and unemployment metrics.
URL: https://www.bls.gov/news.release/
Expected: REAL

### Real 6
Text: WHO guidance recommends regular physical activity for cardiovascular and overall health outcomes.
URL: https://www.who.int/news
Expected: REAL

### Real 7
Text: FDA shares announcements and approvals for medicines and safety notices through official communications.
URL: https://www.fda.gov/news-events/
Expected: REAL

### Real 8
Text: NASA publishes Webb telescope mission updates and discoveries on its official web pages.
URL: https://www.nasa.gov/webb/
Expected: REAL

### Real 9
Text: Senate voting records and bill progress are available through official government portals.
URL: https://www.senate.gov/
Expected: REAL

### Real 10
Text: ECB monetary policy decisions and interest-rate communications are published through the central bank website.
URL: https://www.ecb.europa.eu/
Expected: REAL

### Real 11
Text: UN press coverage includes international summit updates and official multilateral statements.
URL: https://www.un.org/press/
Expected: REAL

### Real 12
Text: Nature Climate Change publishes peer-reviewed research on Arctic sea ice and climate trends.
URL: https://www.nature.com/nclimate/
Expected: REAL

### Real 13
Text: Official Olympics channels publish medal tables and event outcomes for each games edition.
URL: https://www.olympics.com/
Expected: REAL

### Real 14
Text: NBA game results, schedules, and team statistics are reported on official league platforms.
URL: https://www.nba.com/
Expected: REAL

### Real 15
Text: ISRO provides official updates for Chandrayaan and other mission milestones through its website.
URL: https://www.isro.gov.in/
Expected: REAL

---

## Quick API Test Samples

Use these with your current endpoints:

- POST /api/predict-text
- POST /api/predict-url

Example payload for text:

{
  "text": "Breaking: doctors reveal that warm salt water cures all cancers in 72 hours, but hospitals are hiding this treatment.",
  "user_email": "demo@example.com"
}

Example payload for URL:

{
  "url": "https://www.reuters.com/markets/",
  "user_email": "demo@example.com"
}

---

Updated: March 16, 2026
