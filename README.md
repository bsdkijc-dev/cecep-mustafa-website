# Cecep Mustafa — Academic & Professional Website

A minimalist, content-first academic portfolio built with **Jekyll** for **Dr. Cecep Mustafa, Ph.D.** (Judicial Policy Analyst, Pustrajak, BSDK Mahkamah Agung RI).

## Architecture

- `_config.yml` — Site metadata, collections (`publications`, `talks`, `portfolio`), and URL configuration.
- `_data/` — Structured YAML data (`navigation.yml`, `authors.yml`, `social.yml`, `policy_briefs.yml`).
- `_pages/` — Core pages (`publications.md`, `research.md`, `policy-briefs.md`, `talks.md`, `teaching.md`, `judicial-innovation.md`, `cv.md`).
- `_publications/` — Verified scholarly publications in Markdown (populated from ORCID `0000-0003-0037-497X`).
- `_talks/` — Verified talks, seminars, and judicial training activities.
- `_portfolio/` — Judicial innovation projects (JPAIS, IJC, Knowledge Graph, Legal AI, Open Data, Rule of Law 2045, RIA, Access to Justice).
- `.github/workflows/pages.yml` — Automated GitHub Pages build and deployment via GitHub Actions.

## Local Build & Preview

```bash
jekyll build
jekyll serve --livereload
```

## Updating Publications & Policy Briefs

### Add a Publication
Create a new Markdown file in `_publications/YYYY-short-title.md`:

```markdown
---
title: "Full Publication Title"
authors: "Cecep Mustafa"
year: "2026"
venue: "Journal or Publisher Name"
category: "Journal Articles" # Journal Articles | Books and Book Chapters | Policy Papers | Working Papers
doi: "10.xxxx/xxxxx"
external_url: "https://doi.org/10.xxxx/xxxxx"
keywords: ["Judicial Policy", "Legal AI"]
verified_source: "ORCID (0000-0003-0037-497X)"
---
Brief abstract or verification note.
```

### Add a Policy Brief
Append a new YAML entry to `_data/policy_briefs.yml` following the `PB-JUD-2026-001` schema (`id`, `title`, `subtitle`, `publication_date`, `status`, `verification_status`, `executive_summary`, `policy_problem`, `evidence_methodology`, `comparative_analysis`, `policy_options`, `recommendations`, `sources`, `external_url`, `repository_url`, `dataset_url`, `keywords`).

## Custom Domain (`cecepmustafa.my.id`) Notice

`cecepmustafa.my.id` currently resolves to Cloudflare (`172.67.157.79`, `104.21.13.196`) and `www.cecepmustafa.my.id` points to `ghs.googlehosted.com` (Google Sites — Judicial Knowledge & Education Hub). **Do not alter DNS records until explicitly authorized.**

If you later choose to point a subdomain (e.g., `academic.cecepmustafa.my.id`) or the apex domain to GitHub Pages:
1. Add a `CNAME` file containing the target hostname to the repository root.
2. Update `url` and `baseurl: ""` in `_config.yml`.
3. Configure DNS (`CNAME` to `bsdkijc-dev.github.io` for a subdomain, or GitHub Pages `A` records `185.199.108.153`–`185.199.111.153` for apex) and enable **Enforce HTTPS** in GitHub Repository Settings → Pages.
