<#
.SYNOPSIS
    Generates llms.txt for https://sergey.agiledesignlab.com from the chosen .docx resume.
.DESCRIPTION
    Zero-dependency PowerShell script that extracts text from word/document.xml inside
    the source .docx resume and combines it with site-level summary metadata into llms.txt.
.PARAMETER ResumePath
    Path to the source .docx resume. Defaults to "G:\My Drive\Career\Sergey G lead CV.docx".
.PARAMETER OutputPath
    Path to write llms.txt. Defaults to repo root llms.txt.
#>
param(
    [string]$ResumePath = "G:\My Drive\Career\Sergey G lead CV.docx",
    [string]$OutputPath = (Join-Path (Split-Path $PSScriptRoot -Parent) "llms.txt")
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $ResumePath)) {
    throw "Resume file not found: $ResumePath"
}

Add-Type -AssemblyName System.IO.Compression.FileSystem

$zip = $null
try {
    $zip = [System.IO.Compression.ZipFile]::OpenRead($ResumePath)
    $entry = $zip.GetEntry("word/document.xml")
    if (-not $entry) {
        throw "Invalid .docx archive (missing word/document.xml): $ResumePath"
    }
    $reader = New-Object System.IO.StreamReader($entry.Open())
    $xmlText = $reader.ReadToEnd()
    $reader.Close()
}
finally {
    if ($zip) { $zip.Dispose() }
}

[xml]$xml = $xmlText
$ns = New-Object System.Xml.XmlNamespaceManager($xml.NameTable)
$ns.AddNamespace("w", "http://schemas.openxmlformats.org/wordprocessingml/2006/main")

$paragraphs = $xml.SelectNodes("//w:p", $ns)
$lines = New-Object System.Collections.Generic.List[string]

foreach ($para in $paragraphs) {
    $text = ($para.SelectNodes(".//w:t", $ns) | ForEach-Object { $_.InnerText }) -join ""
    $text = ($text -replace "\s+", " ").Trim()
    if (-not $text) { continue }

    $pStyle = $para.SelectSingleNode("./w:pPr/w:pStyle/@w:val", $ns)
    $styleVal = if ($pStyle) { $pStyle.Value } else { "" }

    if ($styleVal -match "^Heading1") {
        $lines.Add("## $text")
    }
    elseif ($styleVal -match "^Heading2") {
        $lines.Add("### $text")
    }
    elseif ($styleVal -match "^Heading3") {
        $lines.Add("#### $text")
    }
    else {
        $isList = $null -ne $para.SelectSingleNode("./w:pPr/w:numPr", $ns)
        if ($isList) {
            $lines.Add("- $text")
        }
        else {
            $lines.Add($text)
        }
    }
}

$updated = (Get-Item -LiteralPath $ResumePath).LastWriteTime.ToString("yyyy-MM-dd")
$resumeFileName = Split-Path $ResumePath -Leaf

$header = @(
    "# Sergey Getmanets — Fractional CTO, Software Architect & AI Engineer"
    ""
    "> Personal services site: https://sergey.agiledesignlab.com/"
    "> Direct inquiry: sergey@agiledigitalworker.com"
    "> Lead CTO Resume (Google Drive): https://docs.google.com/document/d/1lkg2_oCPXAiXRqyGn4Sa0guxWJUexwZo/edit?usp=sharing"
    "> Portfolio & Case Studies: https://sergey.agiledesignlab.com/portfolio/"
    "> Contra Profile (mirror): https://contra.com/sergey_getmanets_ksayq94y"
    "> Product (free trial, no card): https://agiledigitalworker.com/"
    "> Source resume: $resumeFileName (last modified $updated)"
    ""
    "## Portfolio Case Studies"
    "- Commercial Underwriting Platform (~51K LOC, ~2,300+ tests): https://sergey.agiledesignlab.com/portfolio/commercial-underwriting-platform/"
    "- DigitalWorker Agent — Ticket to Clean, Tested PR (4-6x faster): https://sergey.agiledesignlab.com/portfolio/digitalworker-agent/"
    "- DigitalWorker Reviewer — Zero-Write AI PR Architecture Audit: https://sergey.agiledesignlab.com/portfolio/digitalworker-reviewer/"
    "- Encapsulate CLI — Free Local C# Modularity Code Smell Detector: https://sergey.agiledesignlab.com/portfolio/encapsulate-cli/"
    "- Trello MCP Server for AI Agents (12 Typed JSON-RPC Tools): https://sergey.agiledesignlab.com/portfolio/trello-mcp-server/"
    "- SSAS Entity Framework Provider — LINQ for SSAS (US Patent #9,355,143): https://sergey.agiledesignlab.com/portfolio/ssas-entity-framework-provider/"
    "- Hands-On CTO & Architect — 0-to-1 Builds, Legacy Rescues & AI Services: https://sergey.agiledesignlab.com/portfolio/cto-and-architect-services/"
    ""
    "## Key Offers"
    "- 15-min Diagnostic Fit Call: Free (Fridays 1-7 PM ET) — https://cal.com/sergey-getmanets-c4kq8o/15min-fit"
    "- 30-min Technical Advisory Call (Any Topic): `$150 fixed (100% credited) — https://cal.com/sergey-getmanets-c4kq8o/30min-advisory"
    "- 60-min Architecture & AI Strategy Deep-Dive: `$250 fixed (100% credited) — https://cal.com/sergey-getmanets-c4kq8o/60min-strategy"
    "- 48-Hour Single-Module AI Code & Architecture Triage: `$950 fixed (2 days; 100% credited within 60 days, portable report & SOW, scoped Actionability Refund Guarantee)"
    "- 5-Day AI-Codebase & Architecture Diagnostic + 1 Live Pilot PR: `$2,800 fixed (5 days; 100% credited within 60 days, portable report & SOW, scoped Actionability Refund Guarantee)"
    "- 0-to-1 Production Builds & Line-of-Business .NET + TypeScript Solutions (including architectural spikes, new-tech MVPs & blueprints): Custom / Sprint-based"
    "- AI Integration & Agent Readiness Audit / Sprint (MCP servers, LLM/VLM, RAG, LLM evals, hybrid cost optimization): Custom / Sprint-based (1-2 weeks)"
    "- Legacy Rescue, Architecture Advisory & Fractional CTO / Team Coaching (Strangler Fig modernization, vibe-code rescue, database schema refactoring): Custom / Sprint-based"
    "- Agile & Semi-Agile Software Process Organization (Kanban, eXtreme Programming / XP, Scrum — low-ceremony delivery flow, XP Agile engineering practices, CI/CD & quality gates): Custom / Sprint-based"
    "- DigitalWorker Agent / Reviewer Onboarding: Contact for pricing (self-serve free trial at https://agiledigitalworker.com/)"
    ""
    "## Resume Content (Extracted)"
    ""
)

$content = ($header -join "`n") + ($lines -join "`n`n") + "`n"
[System.IO.File]::WriteAllText($OutputPath, $content, (New-Object System.Text.UTF8Encoding($false)))

Write-Host "Generated $OutputPath ($($lines.Count) paragraphs from $resumeFileName, updated $updated)"
