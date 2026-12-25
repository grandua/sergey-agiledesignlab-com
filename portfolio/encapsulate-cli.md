---
layout: default
title: Encapsulate CLI — Local C# Code Smell Detector — Case Study
description: Free local .NET 10 Roslyn CLI exposing Feature Envy and Primitive Obsession in seconds — built 100% end-to-end by DigitalWorker Agent (132 unit tests).
permalink: /portfolio/encapsulate-cli/
---

<section class="hero-band">
  <div class="container">
    <p class="hero-micro" style="margin-bottom:10px"><a href="/portfolio/">← Back to Portfolio</a> · Case Study 04</p>
    <div class="eyebrow-pill">.NET 10 · Roslyn · NuGet Package · Built 100% by DigitalWorker Agent</div>
    <h1 class="hero-title">Encapsulate CLI — <em>Local C# Code Smell Detector</em></h1>
    <p class="hero-copy">Free local <code>.NET 10</code> Roslyn scanner exposing broken encapsulation (Feature Envy &amp; Primitive Obsession) in seconds — zero accounts, zero uploads, zero GitHub permissions.</p>
    <div class="hero-actions">
      <a href="https://www.nuget.org/packages/DigitalWorker.EncapsulateCLI" target="_blank" rel="noopener noreferrer" class="btn btn-pri">View on NuGet (Free)</a>
      <a href="https://agiledigitalworker.com/user-guide/#encapsulate-cli" target="_blank" rel="noopener noreferrer" class="btn btn-sec">Read CLI Guide →</a>
      <a href="https://contra.com/p/AFM2vAmM-encapsulate-cli-free-local-c-modularity-code-smell-detector" target="_blank" rel="noopener noreferrer" class="btn btn-sec">Also on Contra →</a>
    </div>
  </div>
</section>

<section class="band band--blue">
  <div class="container">
    <div class="pf-kpi-strip">
      <div class="pf-kpi-tile"><div class="pf-kpi-val">100% AI</div><div class="pf-kpi-lbl">Built from 1 Issue (#27 → PR #29)</div></div>
      <div class="pf-kpi-tile"><div class="pf-kpi-val">132 tests</div><div class="pf-kpi-lbl">Green unit tests + PR #33 dogfood</div></div>
      <div class="pf-kpi-tile"><div class="pf-kpi-val">Seconds</div><div class="pf-kpi-lbl">Local Roslyn scan · zero upload</div></div>
      <div class="pf-kpi-tile"><div class="pf-kpi-val">Free</div><div class="pf-kpi-lbl">PolyForm Internal Use 1.0.0</div></div>
    </div>
  </div>
</section>

<section class="band">
  <div class="container">
    <div class="risk-cols" style="grid-template-columns: 1fr 1fr; margin-bottom: 28px;">
      <div class="risk-col">
        <div class="risk-kicker">THE BOTTLENECK</div>
        <h4>AI-Written C# Breaks Encapsulation First</h4>
        <p>AI coding speed is fake when you get spaghetti code and cleanup is needed by minute 10. Two broken-encapsulation smells show up first in AI-written C#: <em>Feature Envy</em> (methods reaching into another object's fields) and <em>Primitive Obsession</em> (passing unpacked fields around as separate arguments) — making everything depend on everything. Scans any C# folder locally in seconds: zero accounts, zero uploads, zero GitHub permissions.</p>
      </div>
      <div class="risk-col risk-col--green">
        <div class="risk-kicker">THE RESULT</div>
        <h4>Instant Local Detection &amp; Dogfooded in DigitalWorker</h4>
        <p>Built 100% by DigitalWorker Agent from one GitHub issue (Issue #27 → PR #29, 132 unit tests); dogfooding it on its own code caught a subtle self-type edge case fixed in PR #33. Since Dec 17, 2026, DigitalWorker's own agent instruction sets run Encapsulate CLI automatically on all C# changes. Install: <code>dotnet tool install -g DigitalWorker.EncapsulateCLI</code> or <code>npx skills add grandua/Digital-Worker-Demo --skill encapsulate</code>. License: Agile Design llc Source-Available License (PolyForm Internal Use 1.0.0 — free for your own code and CI; no redistribution or AI training). <a href="https://github.com/grandua/Digital-Worker-Demo" target="_blank" rel="noopener noreferrer">Repo &amp; PRs →</a></p>
      </div>
    </div>
    <div class="pf-gallery">
      <div class="pf-img-card">
        <a href="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/gha8yylvps10xulgyuh1.webp" target="_blank" rel="noopener noreferrer">
          <img src="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/gha8yylvps10xulgyuh1.webp" alt="Encapsulate CLI output scanning Microsoft HttpClient.cs" loading="lazy">
        </a>
        <div class="pf-cap"><strong>Instant Local Scan:</strong> real Encapsulate CLI output surfacing hidden OO code smells on Microsoft's <code>HttpClient.cs</code>.</div>
      </div>
      <div class="pf-img-card">
        <a href="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/lw0vqtqniangnwecemch.webp" target="_blank" rel="noopener noreferrer">
          <img src="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/lw0vqtqniangnwecemch.webp" alt="Before and after refactoring of Feature Envy HIGH TODO into Rich Domain Model" loading="lazy">
        </a>
        <div class="pf-cap"><strong>Self-Refactored During Build:</strong> Feature Envy HIGH TODO in <code>Data/CodeUnit.cs</code> pulled cleanly into <code>Domain/Receiver.EnviedFrom</code>.</div>
      </div>
      <div class="pf-img-card">
        <a href="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/buesfkc27fk07j6kqh1c.webp" target="_blank" rel="noopener noreferrer">
          <img src="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/buesfkc27fk07j6kqh1c.webp" alt="Encapsulate.Domain class diagram before refactoring" loading="lazy">
        </a>
        <div class="pf-cap"><strong>Before Refactoring:</strong> <code>Encapsulate.Domain</code> class diagram generated from C# via <code>puml-gen</code>.</div>
      </div>
      <div class="pf-img-card">
        <a href="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/k7hpizwyazdvqywencyq.webp" target="_blank" rel="noopener noreferrer">
          <img src="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/k7hpizwyazdvqywencyq.webp" alt="Delivered Rich Domain Model after PR #29 refactoring" loading="lazy">
        </a>
        <div class="pf-cap"><strong>After PR #29 Refactoring:</strong> delivered Rich Domain Model — cohesive classes holding data and behavior together.</div>
      </div>
      <div class="pf-img-card">
        <a href="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/fa0qrsu5peucjl1ccehn.webp" target="_blank" rel="noopener noreferrer">
          <img src="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/fa0qrsu5peucjl1ccehn.webp" alt="Upfront refactoring plan section 7.3 weighing polymorphism vs rejected options" loading="lazy">
        </a>
        <div class="pf-cap"><strong>Upfront Refactoring Plan (§7.3):</strong> DigitalWorker Agent weighed polymorphism vs. rejected enum, dictionary, and mock-strategy options before editing.</div>
      </div>
      <div class="pf-img-card">
        <a href="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/rontwzxvvbp4xm2enapr.webp" target="_blank" rel="noopener noreferrer">
          <img src="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/rontwzxvvbp4xm2enapr.webp" alt="Merged PR #29 delivered from single GitHub Issue #27 with 127/127 tests green" loading="lazy">
        </a>
        <div class="pf-cap"><strong>Merged PR #29 from Issue #27:</strong> delivered end-to-end with 127/127 tests green (now 132 unit tests + dogfooding PR #33).</div>
      </div>
    </div>
    <div class="pf-pager">
      <a href="/portfolio/digitalworker-reviewer/">← Prev: DigitalWorker Reviewer</a>
      <a href="/portfolio/trello-mcp-server/">Next: Trello MCP Server →</a>
    </div>
  </div>
</section>

<section class="bottom-band">
  <div class="container">
    <h2>Want to See What Encapsulate Finds in Your .NET Repo?</h2>
    <p class="sec-sub" style="margin-bottom:18px">Run it locally for free in seconds, or book a $950 48-Hour Single-Module Triage to get a prioritized refactoring plan.</p>
    <div class="hero-actions">
      <a href="https://www.nuget.org/packages/DigitalWorker.EncapsulateCLI" target="_blank" rel="noopener noreferrer" class="btn btn-pri">Install From NuGet (Free)</a>
      <a href="https://cal.com/sergey-getmanets-c4kq8o/15min-fit" target="_blank" rel="noopener noreferrer" class="btn btn-sec">Book a Free 15-min Scoping Call</a>
    </div>
  </div>
</section>
