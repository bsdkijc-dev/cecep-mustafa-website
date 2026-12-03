---
layout: default
title: "Publications"
permalink: /publications/
description: "Verified journal articles, books, book chapters, and working papers by Cecep Mustafa, Ph.D., indexed in ORCID and Google Scholar."
---
<div class="container page-wrap">
  <header class="page-header">
    <p class="eyebrow" data-en="Scholarly Output" data-id="Karya Ilmiah">Scholarly Output</p>
    <h1 data-en="Publications" data-id="Publikasi">Publications</h1>
    <p class="lead">
      Peer-reviewed journal articles, books, book chapters, and working papers verified against
      <a href="https://orcid.org/0000-0003-0037-497X" target="_blank" rel="noopener noreferrer">ORCID (0000-0003-0037-497X)</a>
      and <a href="https://scholar.google.com/citations?user=XN1a3B8AAAAJ&hl=en" target="_blank" rel="noopener noreferrer">Google Scholar</a>.
      For empirical judicial policy briefs, see <a href="{{ '/policy-briefs/' | relative_url }}">Policy Briefs</a>.
    </p>
  </header>

  <div class="filter-bar">
    <div class="filter-tabs" role="group" aria-label="Filter publications by category">
      <button type="button" class="filter-btn is-active" data-filter-target="pub-list" data-filter="all">All</button>
      <button type="button" class="filter-btn" data-filter-target="pub-list" data-filter="Journal Articles">Journal Articles</button>
      <button type="button" class="filter-btn" data-filter-target="pub-list" data-filter="Books and Book Chapters">Books &amp; Chapters</button>
      <button type="button" class="filter-btn" data-filter-target="pub-list" data-filter="Working Papers">Working Papers</button>
    </div>
    <div style="display:flex; align-items:center; gap:0.6rem;">
      <input type="search" id="pub-search" class="search-input" placeholder="Search title, venue, or keyword…" aria-label="Search publications">
      <span id="pub-list-count" style="font-size:0.82rem; color:var(--muted); white-space:nowrap;"></span>
    </div>
  </div>

  <div class="pub-list" id="pub-list">
    {% assign sorted_pubs = site.publications | sort: "year" | reverse %}
    {% for pub in sorted_pubs %}
      <article class="pub-item" data-category="{{ pub.category }}">
        <div class="pub-header">
          <span class="pub-year">{{ pub.year }}</span>
          <span class="pub-cat">{{ pub.category }}</span>
          {% if pub.keywords %}
            {% for kw in pub.keywords %}
              <span class="pub-cat">{{ kw }}</span>
            {% endfor %}
          {% endif %}
        </div>
        <h2 class="pub-title" style="margin-top:0; font-size:1.08rem;">{{ pub.title }}</h2>
        <p class="pub-venue">{{ pub.authors }} · <em>{{ pub.venue }}</em></p>
        <div class="pub-links">
          {% if pub.external_url and pub.external_url != "" %}
            <a href="{{ pub.external_url }}" target="_blank" rel="noopener noreferrer">View Publication / Record ↗</a>
          {% endif %}
          {% if pub.doi and pub.doi != "" %}
            <span>DOI: <code>{{ pub.doi }}</code></span>
          {% endif %}
        </div>
      </article>
    {% endfor %}
  </div>
</div>
