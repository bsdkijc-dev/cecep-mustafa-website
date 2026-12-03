---
layout: default
title: "Research Manuscripts & Portfolio"
permalink: /research-portfolio/
---
<div class="container page-wrap">
  <h1>Research Manuscripts &amp; Repository Portfolio</h1>
  <p>Automatically rendered from <code>_data/publications.yml</code>. Drafts in preparation are explicitly labeled and never presented as peer-reviewed publications.</p>
  {% assign years = site.data.publications | group_by: "year" | sort: "name" | reverse %}
  {% for yr in years %}
    <h2>{{ yr.name }}</h2>
    {% for pub in yr.items %}
      <div class="pub-card">
        <div class="pub-meta">{{ pub.year }} &middot; {{ pub.type }} &middot; {{ pub.status }}</div>
        <h3>{{ pub.title }}</h3>
        <p>{{ pub.authors | join: ", " }}<br><em>Target: {{ pub.venue }}</em></p>
        <p>
          {% if pub.code_url %}<a href="{{ pub.code_url }}">Code</a>{% endif %}
          {% if pub.dataset_url %} | <a href="{{ pub.dataset_url }}">Dataset</a>{% endif %}
          {% if pub.doi %} | DOI: {{ pub.doi }}{% endif %}
        </p>
        <details><summary>Abstract</summary><p>{{ pub.abstract }}</p></details>
      </div>
    {% endfor %}
  {% endfor %}
</div>
