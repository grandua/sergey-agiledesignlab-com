---
layout: default
title: Commercial Underwriting Platform (~51K LOC) — Case Study
description: Solo 0-to-1 commercial underwriting platform (~51.3K LOC, ~2,300+ tests, ~85 commits/mo) processing digital and scanned bank statements for cents per page.
permalink: /portfolio/commercial-underwriting-platform/
---

<section class="hero-band">
  <div class="container">
    <p class="hero-micro" style="margin-bottom:10px"><a href="/portfolio/">← Back to Portfolio</a> · Case Study 01</p>
    <div class="eyebrow-pill">Fintech · Solo 0-to-1 Build · .NET 9 · Angular 19 · Azure AI · Vertex AI</div>
    <h1 class="hero-title">Commercial Underwriting Platform (<em>~51K LOC</em>)</h1>
    <p class="hero-copy">Single-handedly designed, architected, and shipped from scratch alongside a full-time CTO role — turning manual 15–30 minute bank-statement scrubbing into sub-second digital and cents-per-page scanned underwriting reports.</p>
    <div class="hero-actions">
      <a href="https://cal.com/sergey-getmanets-c4kq8o/15min-fit" target="_blank" rel="noopener noreferrer" class="btn btn-pri">Discuss a Similar 0-to-1 Build</a>
      <a href="https://contra.com/p/crUBXBNA-commercial-underwriting-platform-51-k-loc" target="_blank" rel="noopener noreferrer" class="btn btn-sec">Also on Contra →</a>
    </div>
  </div>
</section>

<section class="band band--blue">
  <div class="container">
    <div class="pf-kpi-strip">
      <div class="pf-kpi-tile"><div class="pf-kpi-val">~51.3K LOC</div><div class="pf-kpi-lbl">Net-final production code</div></div>
      <div class="pf-kpi-tile"><div class="pf-kpi-val">~2,300+</div><div class="pf-kpi-lbl">Automated runtime tests</div></div>
      <div class="pf-kpi-tile"><div class="pf-kpi-val">~85 / mo</div><div class="pf-kpi-lbl">Commits sustained ~1 year</div></div>
      <div class="pf-kpi-tile"><div class="pf-kpi-val">15–30 min</div><div class="pf-kpi-lbl">Saved per scrub report</div></div>
    </div>
  </div>
</section>

<section class="band">
  <div class="container">
    <div class="risk-cols" style="grid-template-columns: 1fr 1fr; margin-bottom: 28px;">
      <div class="risk-col">
        <div class="risk-kicker">THE BOTTLENECK</div>
        <h4>Manual Multi-Page Bank Statement Scrubbing</h4>
        <p>Commercial underwriting requires extracting deposits, daily funder pulls, not sufficient funds (NSFs), inter-account transfers, and revenue snapshots from both digital and scanned multi-page bank statements — a manual process taking 15–30 minutes per report.</p>
      </div>
      <div class="risk-col risk-col--green">
        <div class="risk-kicker">THE RESULT</div>
        <h4>Hybrid Zero-AI Digital + Low-Cost Scanned Pipeline</h4>
        <p>Processes digital PDFs from the top 10 US banks <strong>sub-second with zero AI</strong>, and 25+ page scanned PDFs for a few cents per page using cloud OCR + AI (visual language models and large language models) — saving 15–30 minutes per Bank Scrub report for 6 sales reps and an underwriter (~51.3K net-final LOC, ~2,300+ runtime test cases, ~85 commits/month sustained for nearly a year). Multiple funders are selected based on the report, and the uploaded application is sent directly to the selected funders.</p>
      </div>
    </div>
    <div class="pf-gallery">
      <div class="pf-img-card">
        <a href="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/mnw3dlrbxdxk9ikc9sht.webp" target="_blank" rel="noopener noreferrer">
          <img src="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/mnw3dlrbxdxk9ikc9sht.webp" alt="Underwriting Upload UI (redacted)" loading="lazy">
        </a>
        <div class="pf-cap"><strong>Upload UI (redacted):</strong> drag-and-drop client application and bank statement PDFs (digital or scanned) to generate a full underwriting scrub report.</div>
      </div>
      <div class="pf-img-card">
        <a href="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/vclyvytngryiv5pru9ms.webp" target="_blank" rel="noopener noreferrer">
          <img src="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/vclyvytngryiv5pru9ms.webp" alt="Steps 1-2: Overview, monthly deposits, daily funder pull counts, and detailed balance metrics (redacted)" loading="lazy">
        </a>
        <div class="pf-cap"><strong>Steps 1–2 (redacted):</strong> overview, monthly deposits, daily funder pull counts, and detailed balance metrics.</div>
      </div>
      <div class="pf-img-card">
        <a href="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/m1xifievme0lvw5g7zxv.webp" target="_blank" rel="noopener noreferrer">
          <img src="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/m1xifievme0lvw5g7zxv.webp" alt="Steps 3-4: Payment Activity and per-bank Monthly Summary (redacted)" loading="lazy">
        </a>
        <div class="pf-cap"><strong>Steps 3–4 (redacted):</strong> Payment Activity (daily pulls, monthly averages, lender deposits, % of revenue pulled) and per-bank Monthly Summary.</div>
      </div>
      <div class="pf-img-card">
        <a href="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/ty13q4ig3ghho7vo4vod.webp" target="_blank" rel="noopener noreferrer">
          <img src="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/ty13q4ig3ghho7vo4vod.webp" alt="Steps 5-6: Transfer Accounts Identified and Top Incoming Revenue Sources (redacted)" loading="lazy">
        </a>
        <div class="pf-cap"><strong>Steps 5–6 (redacted):</strong> Transfer Accounts Identified (inter-account transfer detection) and Top Incoming Revenue Sources.</div>
      </div>
      <div class="pf-img-card">
        <a href="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/rnwpt83vi4iebfk2fbuy.webp" target="_blank" rel="noopener noreferrer">
          <img src="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/rnwpt83vi4iebfk2fbuy.webp" alt="Steps 7-9 and Funder Submission: risk flags, combined revenue snapshot, and direct funder submission (redacted)" loading="lazy">
        </a>
        <div class="pf-cap"><strong>Steps 7–9 &amp; Funder Submission (redacted):</strong> risk flags, combined revenue snapshot, % of revenue pulled, and direct submission to selected funders.</div>
      </div>
    </div>
    <div class="pf-pager">
      <a href="/portfolio/">← All Portfolio Case Studies</a>
      <a href="/portfolio/digitalworker-agent/">Next: DigitalWorker Agent →</a>
    </div>
  </div>
</section>

<section class="bottom-band">
  <div class="container">
    <h2>Building a Complex Line-of-Business or AI System?</h2>
    <p class="sec-sub" style="margin-bottom:18px">Start with a free 15-minute scoping call or a fixed-scope diagnostic ($950 / $2,800, 100% credited).</p>
    <div class="hero-actions">
      <a href="https://cal.com/sergey-getmanets-c4kq8o/15min-fit" target="_blank" rel="noopener noreferrer" class="btn btn-pri">Book a Free 15-min Scoping Call</a>
      <a href="/#services" class="btn btn-sec">View Services &amp; Pricing</a>
    </div>
  </div>
</section>
