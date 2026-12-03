---
layout: default
title: "Judicial Innovation"
permalink: /judicial-innovation/
description: "Portfolio of judicial innovation, legal AI, knowledge graphs, and open-data observatories led by Cecep Mustafa, Ph.D."
---
<div class="container page-wrap">
  <header class="page-header">
    <p class="eyebrow" data-en="Legal Technology &amp; Open Data" data-id="Teknologi Hukum &amp; Data Terbuka">Legal Technology &amp; Open Data</p>
    <h1 data-en="Judicial Innovation Portfolio" data-id="Portofolio Inovasi Peradilan">Judicial Innovation</h1>
    <p class="lead">
      Public-interest legal AI, neuro-symbolic knowledge graphs, and reproducible judicial open-data systems.
      Each entry explicitly distinguishes <strong>Operational</strong> systems from <strong>Prototypes</strong>, <strong>Pilots</strong>, and <strong>Strategic Frameworks</strong>.
    </p>
  </header>

  <div class="pub-list">
    {% assign sorted_portfolio = site.portfolio | sort: "order" %}
    {% for item in sorted_portfolio %}
      <article class="pub-item">
        <div class="pub-header">
          <span class="pub-year">0{{ item.order }}</span>
          <span class="badge badge-{{ item.status_type }}">{{ item.status }}</span>
        </div>
        <h2 style="margin-top:0.25rem; font-size:1.18rem;">{{ item.title }}</h2>
        <p><strong>Problem Addressed:</strong> {{ item.problem }}</p>
        <p><strong>Innovation:</strong> {{ item.innovation }}</p>
        <p><strong>Methodology:</strong> {{ item.methodology }}</p>
        <p><strong>Technology:</strong> <code>{{ item.technology }}</code></p>
        <p><strong>Evidence / Output:</strong> {{ item.evidence }}</p>
        <div class="pub-links">
          {% if item.repository and item.repository != "" %}
            <a href="{{ item.repository }}" target="_blank" rel="noopener noreferrer">Public Repository ↗</a>
          {% endif %}
          {% if item.portal_url and item.portal_url != "" %}
            <a href="{{ item.portal_url }}" target="_blank" rel="noopener noreferrer">Portal / Demo ↗</a>
          {% endif %}
        </div>
      </article>
    {% endfor %}
  </div>
</div>
