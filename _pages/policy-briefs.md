---
layout: default
title: "Policy Briefs"
permalink: /policy-briefs/
description: "Searchable collection of evidence-based Indonesian judicial policy briefs with verified datasets and provenance registers."
---
<div class="container page-wrap">
  <header class="page-header">
    <p class="eyebrow" data-en="Evidence-Based Policy" data-id="Kebijakan Berbasis Bukti">Evidence-Based Policy</p>
    <h1 data-en="Policy Briefs" data-id="Risalah Kebijakan">Policy Briefs</h1>
    <p class="lead">
      Reproducible judicial policy briefs from the
      <a href="https://github.com/bsdkijc-dev/judiciary-policy-briefs" target="_blank" rel="noopener noreferrer">Judiciary Policy Briefs</a>
      initiative, enforcing strict provenance verification and open-data audit trails.
    </p>
  </header>

  <div class="filter-bar">
    <div class="filter-tabs" role="group" aria-label="Filter policy briefs by status">
      <button type="button" class="filter-btn is-active" data-filter-target="brief-list" data-filter="all">All</button>
      <button type="button" class="filter-btn" data-filter-target="brief-list" data-filter="READY_FOR_RELEASE">Released</button>
      <button type="button" class="filter-btn" data-filter-target="brief-list" data-filter="PLANNED">Planned Pipeline</button>
    </div>
    <div style="display:flex; align-items:center; gap:0.6rem;">
      <input type="search" id="brief-search" class="search-input" placeholder="Search policy briefs…" aria-label="Search policy briefs">
      <span id="brief-list-count" style="font-size:0.82rem; color:var(--muted); white-space:nowrap;"></span>
    </div>
  </div>

  <div class="pub-list" id="brief-list">
    {% for b in site.data.policy_briefs %}
      <article class="pub-item brief-item" data-category="{{ b.status }}">
        <div class="pub-header">
          <span class="pub-year">{{ b.id }}</span>
          <span class="pub-cat">{{ b.publication_date }}</span>
          {% if b.status == "READY_FOR_RELEASE" %}
            <span class="badge badge-operational">{{ b.status }}</span>
          {% else %}
            <span class="badge badge-planned">{{ b.status }}</span>
          {% endif %}
        </div>
        <h2 style="margin-top:0.25rem; font-size:1.18rem;">{{ b.title }}</h2>
        <p class="card-meta" style="margin-bottom:0.8rem;"><strong>{{ b.subtitle }}</strong></p>

        <p><strong>Executive Summary:</strong> {{ b.executive_summary }}</p>
        <p><strong>Policy Problem:</strong> {{ b.policy_problem }}</p>
        <p><strong>Evidence &amp; Methodology:</strong> {{ b.evidence_methodology }}</p>
        <p><strong>Comparative Analysis:</strong> {{ b.comparative_analysis }}</p>
        <p><strong>Policy Options:</strong></p>
        <ul>
          {% for opt in b.policy_options %}
            <li>{{ opt }}</li>
          {% endfor %}
        </ul>
        <p><strong>Recommendations:</strong> {{ b.recommendations }}</p>
        <p class="card-meta"><strong>Sources:</strong> {{ b.sources }} · <strong>Verification:</strong> <code>{{ b.verification_status }}</code></p>

        <div class="pub-links">
          {% if b.external_url and b.external_url != "" %}
            <a href="{{ b.external_url }}" target="_blank" rel="noopener noreferrer">Brief Portal ↗</a>
          {% endif %}
          {% if b.repository_url and b.repository_url != "" %}
            <a href="{{ b.repository_url }}" target="_blank" rel="noopener noreferrer">GitHub Source ↗</a>
          {% endif %}
          {% if b.dataset_url and b.dataset_url != "" %}
            <a href="{{ b.dataset_url }}" target="_blank" rel="noopener noreferrer">Dataset (CSV) ↗</a>
          {% endif %}
        </div>
      </article>
    {% endfor %}
  </div>
</div>
