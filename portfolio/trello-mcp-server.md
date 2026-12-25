---
layout: default
title: Trello MCP Server for AI Agents — Case Study
description: Production .NET Model Context Protocol (MCP) server exposing 12 typed Trello board, list, and card management tools over standard JSON-RPC stdio.
permalink: /portfolio/trello-mcp-server/
---

<section class="hero-band">
  <div class="container">
    <p class="hero-micro" style="margin-bottom:10px"><a href="/portfolio/">← Back to Portfolio</a> · Case Study 05</p>
    <div class="eyebrow-pill">Model Context Protocol (MCP) · C# / .NET · JSON-RPC stdio · 12 Typed Tools</div>
    <h1 class="hero-title">Trello MCP Server <em>for AI Agents</em></h1>
    <p class="hero-copy">Production <code>.NET</code> Model Context Protocol (MCP) server giving any MCP-compatible AI coding agent 12 typed, schema-validated Trello board, list, and card tools over JSON-RPC stdio.</p>
    <div class="hero-actions">
      <a href="https://cal.com/sergey-getmanets-c4kq8o/15min-fit" target="_blank" rel="noopener noreferrer" class="btn btn-pri">Build a Custom MCP Server</a>
      <a href="https://contra.com/p/rrQF2Y6E-trello-mcp-server-for-ai-agents-to-manage-projects" target="_blank" rel="noopener noreferrer" class="btn btn-sec">Also on Contra →</a>
    </div>
  </div>
</section>

<section class="band band--blue">
  <div class="container">
    <div class="pf-kpi-strip">
      <div class="pf-kpi-tile"><div class="pf-kpi-val">12 tools</div><div class="pf-kpi-lbl">Typed board, list &amp; card ops</div></div>
      <div class="pf-kpi-tile"><div class="pf-kpi-val">JSON-RPC</div><div class="pf-kpi-lbl">Standard MCP stdio transport</div></div>
      <div class="pf-kpi-tile"><div class="pf-kpi-val">C# / .NET</div><div class="pf-kpi-lbl">Clean Server + Gateway split</div></div>
      <div class="pf-kpi-tile"><div class="pf-kpi-val">In Prod</div><div class="pf-kpi-lbl">Powers DigitalWorker Trello</div></div>
    </div>
  </div>
</section>

<section class="band">
  <div class="container">
    <div class="risk-cols" style="grid-template-columns: 1fr 1fr; margin-bottom: 28px;">
      <div class="risk-col">
        <div class="risk-kicker">THE BOTTLENECK</div>
        <h4>Ad-Hoc Agent Scripts Break Kanban Workflows</h4>
        <p>AI coding agents need a universal, schema-validated way to read, update, comment on, label, and move Kanban cards across Trello boards without brittle ad-hoc scripts or hallucinated API payloads.</p>
      </div>
      <div class="risk-col risk-col--green">
        <div class="risk-kicker">THE RESULT</div>
        <h4>Cleanly Layered, Acceptance-Tested MCP Server</h4>
        <p>Exposes 12 typed tools (<code>board/list</code>, <code>list/list</code>, <code>card/list</code>, <code>card/get</code>, <code>cards/search</code>, <code>card/create</code>, <code>card/update</code>, <code>card/archive</code>, <code>card/add-comment</code>, <code>card/add-label</code>, <code>list/get-filtered-cards</code>, <code>list/move-all-cards</code>) with a clean boundary between <code>TrelloMCP.Server</code> and <code>TrelloMcp.DataAccess</code>, backed by acceptance tests covering protocol envelopes and error handling. The same gateway library powers DigitalWorker's optional Trello board integration in production.</p>
      </div>
    </div>
    <div class="pf-gallery">
      <div class="pf-img-card">
        <video controls playsinline preload="metadata" poster="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/arosyyn9kgzouecg0n6h.webp">
          <source src="https://media.contra.com/video/upload/fl_progressive/q_auto:best,w_1000/icrhztcbbp4ope2qf62w.mp4" type="video/mp4">
        </video>
        <div class="pf-cap"><strong>Live demo:</strong> AI coding agent invoking <code>trello-mcp</code> tools (<code>card/add-comment</code>, <code>card/archive</code>) over standard JSON-RPC stdio alongside the C# MCP server.</div>
      </div>
      <div class="pf-img-card">
        <a href="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/arosyyn9kgzouecg0n6h.webp" target="_blank" rel="noopener noreferrer">
          <img src="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/arosyyn9kgzouecg0n6h.webp" alt="Standard MCP client tool-discovery modal exposing trello-mcp card operations" loading="lazy">
        </a>
        <div class="pf-cap"><strong>MCP Tool Discovery:</strong> standard MCP client tool-discovery modal exposing <code>trello-mcp</code> card operations to desktop and IDE AI agents.</div>
      </div>
      <div class="pf-img-card">
        <a href="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/k2i2j2urvqvtjolz5yzd.webp" target="_blank" rel="noopener noreferrer">
          <img src="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/k2i2j2urvqvtjolz5yzd.webp" alt="MCP server registry showing trello-mcp active with first 8 typed tools" loading="lazy">
        </a>
        <div class="pf-cap"><strong>Active MCP Registry (1–8):</strong> <code>board/list</code>, <code>list/list</code>, <code>card/list</code>, <code>card/get</code>, <code>cards/search</code>, <code>card/update</code>, <code>card/create</code>, and <code>card/archive</code>.</div>
      </div>
      <div class="pf-img-card">
        <a href="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/c81x6obhg6o0blf1yyd8.webp" target="_blank" rel="noopener noreferrer">
          <img src="https://media.contra.com/image/upload/fl_progressive/c_limit,q_auto:best,w_1200/c81x6obhg6o0blf1yyd8.webp" alt="Remaining trello-mcp tool schemas with typed parameter contracts" loading="lazy">
        </a>
        <div class="pf-cap"><strong>Remaining Tool Schemas (9–12):</strong> <code>card/add-comment</code>, <code>card/add-label</code>, <code>list/get-filtered-cards</code>, and <code>list/move-all-cards</code> with typed parameter contracts.</div>
      </div>
    </div>
    <div class="pf-pager">
      <a href="/portfolio/encapsulate-cli/">← Prev: Encapsulate CLI</a>
      <a href="/portfolio/ssas-entity-framework-provider/">Next: SSAS EF Provider (US Patent) →</a>
    </div>
  </div>
</section>

<section class="bottom-band">
  <div class="container">
    <h2>Need a Production MCP Server or AI Agent Integration?</h2>
    <p class="sec-sub" style="margin-bottom:18px">1–2 week AI Integration &amp; Agent Readiness sprints — MCP servers, RAG, LLM evals, and tested PRs.</p>
    <div class="hero-actions">
      <a href="https://cal.com/sergey-getmanets-c4kq8o/15min-fit" target="_blank" rel="noopener noreferrer" class="btn btn-pri">Book a Free 15-min Scoping Call</a>
      <a href="/#services" class="btn btn-sec">View AI Integration Services</a>
    </div>
  </div>
</section>
