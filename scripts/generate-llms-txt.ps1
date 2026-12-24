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
    "# Sergey Getmanets — Hands-On CTO, Software Architect & AI Engineering Services"
    ""
    "> Personal services site: https://sergey.agiledesignlab.com/"
    "> Direct inquiry: sergey@agiledigitalworker.com"
    "> Portfolio & case studies: https://contra.com/sergey_getmanets_ksayq94y"
    "> Product (free trial, no card): https://agiledigitalworker.com/"
    "> Source resume: $resumeFileName (last modified $updated)"
    ""
    "## Key Offers"
    "- 48-Hour Single-Module AI Code Triage: `$950 fixed (2 days, 100% credited toward follow-on sprint)"
    "- 5-Day AI-Codebase Diagnostic + 1 Live Pilot PR: `$2,800 fixed (5 days, 100% credited toward follow-on sprint)"
    "- Senior .NET, TypeScript & AI-Agent Contract Dev: Custom / Sprint-based (ongoing)"
    "- DigitalWorker Agent / Reviewer Onboarding: Contact for pricing (custom)"
    ""
    "## Resume Content (Extracted)"
    ""
)

$content = ($header -join "`n") + ($lines -join "`n`n") + "`n"
[System.IO.File]::WriteAllText($OutputPath, $content, (New-Object System.Text.UTF8Encoding($false)))

Write-Host "Generated $OutputPath ($($lines.Count) paragraphs from $resumeFileName, updated $updated)"
