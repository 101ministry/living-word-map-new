# Copy teaching PDFs from data/ to public/downloads/ and generate downloads-pdfs.js
$ErrorActionPreference = 'Stop'
$Root = Split-Path $PSScriptRoot -Parent
$Data = Join-Path $Root 'data'
$OutDir = Join-Path $Root 'public\downloads'
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$items = @(
  @{
    src = 'Spirit of Love - The Married Version.pdf'
    file = 'spirit-of-love-the-married-version.pdf'
    title = 'Spirit of Love - The Married Version'
    summary = 'Topic 666 in a marriage: the spirit of love as a spirit spouse already in both bloodlines, the arguments that follow preference, and the union God designed.'
    made = '2026-12-11'
  },
  @{
    src = 'Response Ability.pdf'
    file = 'response-ability.pdf'
    title = 'Response Ability'
    summary = 'IF and THEN on salvation lived from the inside out, records in the Court of Heaven, the Ekklesia, destiny spoken with the nine voices, and the personality that speaks against God''s design.'
    made = '2026-12-04'
  },
  @{
    src = 'Love-Apathy-Bitterness.pdf'
    file = 'love-apathy-bitterness.pdf'
    title = 'Love >> Apathy >> Bitterness'
    summary = '1 Corinthians 13 set in three equal columns: love, the apathy that stands in for it, and the bitterness that replaces it. Each column reads from top to bottom.'
    made = '2026-11-23'
  },
  @{
    src = 'Authority - a Governmental Presentation.pdf'
    file = 'authority-a-governmental-presentation.pdf'
    title = 'Governmental Authority'
    summary = 'Six places where setting Jesus as the foundation gives priestly government over other powers, with the prophecy, the parable, and the epistle for each, written for a child, a teenager, and an adult.'
    made = '2026-11-18'
  },
  @{
    src = 'Why I do not Fear God the way the AntiChrist spirit does.pdf'
    file = 'why-i-do-not-fear-god-the-way-the-antichrist-spirit-does.pdf'
    title = 'Fear the LORD'
    summary = 'Yirah, the fear of the LORD, set beside every fear topic and every antichrist topic, in English and Spanish, for a child, a teenager, and an adult.'
    made = '2026-11-05'
  },
  @{
    src = 'How-to-Defeat-a-Spiritual-Gibeonite-In-My-Home.pdf'
    file = 'how-to-defeat-a-spiritual-gibeonite-in-my-home.pdf'
    title = 'Defeat Gibeonite'
    summary = 'The Gibeonite pattern set beside marriage, the armor of God, the fruit of the Spirit, and 1 Corinthians 13, written for a child, a teenager, and an adult.'
    made = '2026-11-03'
  },
  @{
    src = 'am-i-acceptable-with-my-unchanged-crown.pdf'
    file = 'am-i-acceptable-with-my-unchanged-crown.pdf'
    title = 'Am I Acceptable with My Unchanged Crown?'
    summary = 'Teen-plain take on Day 14: what the crown verses would sound like if sin mattered more, and why that crown still is not okay for heaven.'
    made = '2026-10-14'
  },
  @{
    src = 'Are We Protecting the Gods of Bible.pdf'
    file = 'are-we-protecting-the-gods-of-the-bible.pdf'
    title = 'Are We Protecting the Gods of Bible?'
    summary = 'Named gods of Scripture, the cult acts still sheltered as culture, and the fraternal temple blessing that hides shrine sex.'
    made = '2026-10-01'
  },
  @{
    src = '10 Principles.pdf'
    file = '10-principles.pdf'
    title = '10 Principles'
    summary = 'Walk toward Jesus instead of sinking in common-sense logic: principalities, forgiveness, secret life, and Holy Spirit only.'
    made = '2026-09-04'
  },
  @{
    src = 'A Grumpy 2 Corinthians 9.pdf'
    file = 'grumpy-2-corinthians-9.pdf'
    title = 'A Grumpy 2 Corinthians 9'
    summary = '2 Corinthians 9 on cheerful giving through the grumpy heart and the refuser.'
  },
  @{
    src = 'CARM-PART6-STUDY.pdf'
    file = 'carm-part6-study.pdf'
    title = 'CARM Part 6 Study'
    summary = 'Religions, discipleship costs, and biblical response from CARM articles.'
  },
  @{
    src = 'Cancelling Dreams.pdf'
    file = 'cancelling-dreams.pdf'
    title = 'Cancelling Dreams'
    summary = 'Cancel witchcraft agreements from a dream; if sexual, cancel altar and spirit-spouse covenants, assign angels, and tell someone so shame cannot hide it.'
    made = '2026-09-16'
  },
  @{
    src = '3 Ways to Copy Jesus Flawlessly.pdf'
    file = '3-ways-to-copy-jesus-flawlessly.pdf'
    title = '3 Ways to Copy Jesus Flawlessly'
    summary = 'Acceptable, good, and perfect will of God: seek/knock/ask, the cross, and tongues.'
    made = '2026-09-01'
  },
  @{
    src = 'Christianity Without Christ.pdf'
    file = 'christianity-without-christ.pdf'
    title = 'Christianity Without Christ'
    summary = 'Faith without accountability, community, or Jesus at the forefront: OT lined up with NT.'
  },
  @{
    src = 'DEPORTATION-BIBLICAL-STUDY.pdf'
    file = 'deportation-biblical-study.pdf'
    title = 'Is Deportation Biblical?'
    summary = 'Scripture and church history on sojourners, nations, and deportation today.'
  },
  @{
    src = 'DEPORTATION-STATUTES-COMPARATIVE-STUDY.pdf'
    file = 'deportation-statutes-comparative-study.pdf'
    title = 'Deportation Statutes (30 Countries)'
    summary = 'Part 4 extension: modern statutes compared to biblical law.'
  },
  @{
    src = 'FIRE-PRAYERS-ED-CITRONELLI.pdf'
    file = 'fire-prayers-ed-citronelli.pdf'
    title = 'Fire Prayers (Ed Citronelli)'
    summary = 'Territorial warfare prayer: breakthrough, binding, and closing declarations.'
  },
  @{
    src = 'FORGIVENESS-VS-ABUSE.pdf'
    file = 'forgiveness-vs-abuse.pdf'
    title = 'Forgiveness vs Abuse'
    summary = 'When bitterness and trauma-as-lordship block the Fruit of the Spirit.'
  },
  @{
    src = 'Gates Prayer.pdf'
    file = 'gates-prayer.pdf'
    title = 'Gates Prayer'
    summary = 'Repentance over eye, ear, nose, mouth, and touch gates; soul ties burned out.'
  },
  @{
    src = 'How to Confront Another''s Ungodly Actions.pdf'
    file = 'how-to-confront-ungodly-actions.pdf'
    title = 'How to Confront Ungodly Actions'
    summary = 'Matthew 18 steps: private correction before public accusation.'
  },
  @{
    src = 'How Did Jesus Know About Hell.pdf'
    file = 'how-did-jesus-know-about-hell.pdf'
    title = 'How Did Jesus Know About Hell?'
    summary = 'What Scripture records about hell, and Repentance101''s stance that Jesus went there: three days, 259,200 seconds, and love for the Father afterward.'
    made = '2026-09-23'
    notBefore = '2026-09-23T01:00:00-04:00'
  },
  @{
    src = 'How the Prayers Connect BSB Day Series.pdf'
    file = 'how-the-prayers-connect-bsb-day-series.pdf'
    title = 'How the Prayers Connect (BSB Day Series)'
    summary = 'Spoken prayer headings, then each Bible book, with connecting verses written out in the Berean Standard Bible. Days 1-82: downloads/prayer-connect/'
    made = '2026-09-21'
  },
  @{
    src = 'Humility-Gods-Definition.pdf'
    file = 'humility-gods-definition.pdf'
    title = 'Humility - God''s Definition'
    summary = 'What humility looks like in Scripture, Old Testament and New.'
  },
  @{
    src = 'ISRAEL-NATIONS-KILLED-REFERENCES.pdf'
    file = 'israel-nations-killed-references.pdf'
    title = 'Israel: Nations & Cities Killed'
    summary = 'Chronological scripture chart: judgment references, no commentary.'
  },
  @{
    src = 'Matthew 6.33 Protocol.pdf'
    file = 'matthew-633-protocol.pdf'
    title = 'Matthew 6:33 Protocol'
    summary = 'Greek order, 2 Timothy 1:7, and Living Word Map walk-out vs compromise.'
  },
  @{
    src = 'Rebellion + Desertion = Curses.pdf'
    file = 'rebellion-desertion-curses.pdf'
    title = 'Rebellion + Desertion = Curses (Part 1)'
    summary = 'Deuteronomy 28:15-68: disease and affliction terms (Hebrew to English).'
  },
  @{
    src = 'Rebellion-Desertion-Curses-Part2.pdf'
    file = 'rebellion-desertion-curses-part2.pdf'
    title = 'Rebellion + Desertion = Curses (Part 2)'
    summary = 'Modern diseases, disorders, and cancers matching the Hebrew descriptions.'
  },
  @{
    src = 'Soul Ties Prayer - update 9-14-2026.pdf'
    file = 'soul-ties-prayer.pdf'
    title = 'Courts of Heaven Petition for Renouncing and Breaking Evil Soul-ties from Soul Hunters (especially expert ones!)'
    summary = 'Courts of Heaven petition: renouncing occult and sexual soul ties, soul hunters, monitoring spirits, and a writ of divorce unto Jesus Christ.'
    made = '2026-09-14'
  },
  @{
    src = 'Incubus-the-Jealous-and-Destructive-Tales-from-the-World-Mythology-Bible.pdf'
    file = 'incubus-jealous-destructive.pdf'
    title = 'Incubus - the Jealous & Destructive'
    summary = 'Possessive man: world, mythology with hear-clips, Bible (BSB), and teaching videos for the Topics 666 named in the study.'
    made = '2026-09-21'
  },
  @{
    src = 'Succubus-Tales-from-the-World-Mythology-Bible.pdf'
    file = 'succubus-tales-world-mythology-bible.pdf'
    title = 'Succubus - Tales from the World, from Mythology, from the Bible'
    summary = 'Forbidden-woman pattern: world, mythology with hear-clips, Bible (BSB), and teaching videos for the Topics 666 named in the study.'
    made = '2026-09-21'
  },
  @{
    src = 'Spirit Spouses - Identify, Root Out, and Divorce.pdf'
    file = 'spirit-spouses-identify-root-out-divorce.pdf'
    title = 'Spirit Spouses - Identify, Root Out, Divorce'
    summary = 'Spirit husbands/wives, soul ties, and breaking illegal covenant marriage.'
  },
  @{
    src = 'SUPERSESSIONISM-BIBLICAL-STUDY.pdf'
    file = 'supersessionism-biblical-study.pdf'
    title = 'Supersessionism vs Scripture'
    summary = 'Replace vs graft: passages on Israel and the church side by side.'
  },
  @{
    src = 'The Greek Yoke or Temple of Unbelief.pdf'
    file = 'the-greek-yoke-or-temple-of-unbelief.pdf'
    title = 'The Greek: Yoke or Temple of Unbelief'
    summary = '2 Corinthians 6:14-18 for a child, a teenager, then an adult: a mismatched yoke is one life answering the Spirit and the other answering familiar spirit suggestions.'
    made = '2026-10-13'
  },
  @{
    src = 'The-Minions-of-the-Spirit-Spouse.pdf'
    file = 'minions-of-the-spirit-spouse.pdf'
    title = 'The Minions of the Spirit Spouse'
    summary = 'Topics 442-573 counted in league with succubus (561) and incubus (503): 96 support the lure, 105 support the jailer, 69 serve both.'
    made = '2026-09-23'
  },
  @{
    src = 'The PATH of understanding.pdf'
    file = 'the-path-of-understanding.pdf'
    title = 'The PATH of understanding'
    summary = 'Event, suggestion of thoughts, judgment, and opinion: the same initial route for biblical understanding or sin-nature understanding.'
    made = '2026-09-14'
  },
  @{
    src = 'THE-POWER-OF-VIBRATING-FOR-EVIL.pdf'
    file = 'power-of-vibrating-for-evil.pdf'
    title = 'The Power of Vibrating for Evil'
    summary = 'Ephesians 6:12, word-agreement, election, and the twelve-gate zodiac covenant.'
  },
  @{
    src = 'TREACHERY-MIND-ADULTERY-NEGLECT.pdf'
    file = 'treachery-mind-adultery-neglect.pdf'
    title = 'The Treachery Mind'
    summary = 'Adultery, neglect, abandonment, robbery, cursing, and dishonoring parents.'
  },
  @{
    src = 'Understanding Life in Simplified Terms.pdf'
    file = 'understanding-life-simplified-terms.pdf'
    title = 'Understanding Life in Simplified Terms'
    summary = 'Plain-language definitions for Amojo Life emotion and attitude lists.'
  },
  @{
    src = 'What-God-Wont-Tolerate-about-BDSM.pdf'
    file = 'what-god-wont-tolerate-about-bdsm.pdf'
    title = 'What God Won''t Tolerate about BDSM'
    summary = 'Masochism, sadism, wicked imaginations; Living Word Map topic 378.'
  },
  @{
    src = 'Why is Bloodline Repentance blessed by God according to the Bible.pdf'
    file = 'why-bloodline-repentance.pdf'
    title = 'Why Bloodline Repentance Is Blessed'
    summary = 'Scripture warrant for the Core Prayer and Rounds 1-3: mercy on a line.'
    publicRoot = $true
  }
)

$manifest = New-Object System.Collections.Generic.List[object]
foreach ($item in $items) {
  if ($item.notBefore) {
    $nb = [datetimeoffset]::Parse($item.notBefore)
    if ([datetimeoffset]::Now -lt $nb) {
      Write-Host "Skipping $($item.title) until $($item.notBefore)"
      continue
    }
  }
  $srcPath = Join-Path $Data $item.src
  if (-not (Test-Path -LiteralPath $srcPath)) {
    Write-Warning "Missing source PDF: $($item.src)"
    continue
  }
  if ($item.publicRoot) {
    $destPath = Join-Path $Root "public\$($item.file)"
  } else {
    $destPath = Join-Path $OutDir $item.file
  }
  Copy-Item -LiteralPath $srcPath -Destination $destPath -Force
  $href = if ($item.publicRoot) { $item.file } else { "downloads/$($item.file)" }
  $made = if ($item.made) { $item.made } else { (Get-Item -LiteralPath $srcPath).CreationTime.ToString('yyyy-MM-dd') }
  $manifest.Add([ordered]@{
    title = $item.title
    summary = $item.summary
    href = $href
    download = $item.src
    made = $made
  })
  Write-Host "Copied $($item.title)"
}

$jsPath = Join-Path $Root 'public\downloads-pdfs.js'
$json = ($manifest | ConvertTo-Json -Depth 4)
@"
window.DOWNLOADS_PDFS = {
  title: "Teaching PDFs",
  description: "Studies and prayers from the ministry library. Tap to download.",
  items: $json
};
"@ | Set-Content -LiteralPath $jsPath -Encoding UTF8

Write-Host "Wrote $jsPath ($($manifest.Count) PDFs)"
