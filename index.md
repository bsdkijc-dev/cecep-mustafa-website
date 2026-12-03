---
layout: default
title: "Home"
permalink: /
---
<div class="container">
  <section class="hero" aria-label="Academic Profile">
    <div class="hero-content">
      <p class="eyebrow" data-en="Academic &amp; Professional Profile" data-id="Profil Akademik &amp; Profesional">Academic &amp; Professional Profile</p>
      <h1>CECEP MUSTAFA</h1>
      <p class="hero-headline">{{ site.data.authors.headline }}</p>
      <p class="hero-affiliation">
        {{ site.data.authors.institutional_role }} · {{ site.data.authors.institution }}<br>
        {{ site.data.authors.academic_role }} · {{ site.data.authors.location }}
      </p>
      <blockquote class="hero-statement"
        data-en="{{ site.data.authors.positioning_statement }}"
        data-id="{{ site.data.authors.positioning_statement_id }}">
        {{ site.data.authors.positioning_statement }}
      </blockquote>
      <div class="profile-links" aria-label="Verified external profiles">
        {% for p in site.data.social.profiles %}
          <a class="pill-link" href="{{ p.url }}" target="_blank" rel="noopener noreferrer">{{ p.name }} ↗</a>
        {% endfor %}
      </div>
    </div>
    <div class="hero-portrait">
      <img class="portrait-img" src="{{ '/assets/images/ijc-logo.png' | relative_url }}" alt="Indonesian Judicial College (IJC) emblem — Cecep Mustafa">
      <p class="portrait-caption">Indonesian Judicial College (IJC)</p>
    </div>
  </section>

  <section aria-labelledby="bio-heading">
    <h2 id="bio-heading" data-en="Short Biography" data-id="Biografi Singkat">Short Biography</h2>
    <p data-en="{{ site.data.authors.bio_short }}" data-id="{{ site.data.authors.bio_short_id }}">
      {{ site.data.authors.bio_short }}
    </p>
  </section>

  <section aria-labelledby="interests-heading">
    <h2 id="interests-heading" data-en="Research Themes" data-id="Tema Riset">Research Themes</h2>
    <div class="grid-2">
      <div class="card">
        <h3 class="card-title">Judicial Policy &amp; Institutional Reform</h3>
        <p class="card-meta">Court administration, caseload dynamics, and evidence-based policymaking at Mahkamah Agung RI.</p>
      </div>
      <div class="card">
        <h3 class="card-title">Access to Justice &amp; Rule of Law</h3>
        <p class="card-meta">Legal aid (Posbakum/Prodeo), UMKM, labour justice (PHI), and rural/last-mile court access.</p>
      </div>
      <div class="card">
        <h3 class="card-title">Regulatory Impact Assessment &amp; ADR</h3>
        <p class="card-meta">Ex-post RIA of Supreme Court regulations (PERMA), mediation, and comparative dispute resolution.</p>
      </div>
      <div class="card">
        <h3 class="card-title">Legal AI &amp; Judicial Knowledge Engineering</h3>
        <p class="card-meta">Neuro-symbolic statutory graphs, structured RAG, and sovereign legal memory (JPAIS &amp; IJC).</p>
      </div>
    </div>
    <p style="margin-top: 0.9rem;">
      <a class="btn-outline" href="{{ '/research/' | relative_url }}">Explore All 8 Research Themes →</a>
    </p>
  </section>

  <section aria-labelledby="innovation-heading">
    <h2 id="innovation-heading" data-en="Featured Judicial Innovation" data-id="Inovasi Peradilan Unggulan">Featured Judicial Innovation</h2>
    <div class="grid-2">
      {% assign sorted_portfolio = site.portfolio | sort: "order" %}
      {% for item in sorted_portfolio limit:4 %}
        <div class="card">
          <p style="margin-bottom: 0.4rem;">
            <span class="badge badge-{{ item.status_type }}">{{ item.status }}</span>
          </p>
          <h3 class="card-title">{{ item.title }}</h3>
          <p class="card-meta">{{ item.innovation }}</p>
          <p style="margin:0; font-size:0.84rem;">
            <a href="{{ item.repository }}" target="_blank" rel="noopener noreferrer">Repository ↗</a>
            {% if item.portal_url and item.portal_url != "" %}
              · <a href="{{ item.portal_url }}" target="_blank" rel="noopener noreferrer">Portal ↗</a>
            {% endif %}
          </p>
        </div>
      {% endfor %}
    </div>
    <p style="margin-top: 0.9rem;">
      <a class="btn-outline" href="{{ '/judicial-innovation/' | relative_url }}">View Full Innovation Portfolio →</a>
    </p>
  </section>

  <section aria-labelledby="latest-heading">
    <h2 id="latest-heading" data-en="Latest Publications &amp; Policy Briefs" data-id="Publikasi &amp; Risalah Kebijakan Terbaru">Latest Publications &amp; Policy Briefs</h2>
    <div class="pub-list">
      {% assign pb1 = site.data.policy_briefs | first %}
      {% if pb1 %}
        <div class="pub-item">
          <div class="pub-header">
            <span class="pub-year">{{ pb1.publication_date }}</span>
            <span class="pub-cat">Policy Brief · {{ pb1.id }}</span>
            <span class="badge badge-operational">{{ pb1.status }}</span>
          </div>
          <div class="pub-title">{{ pb1.title }}: {{ pb1.subtitle }}</div>
          <p class="pub-venue">{{ pb1.executive_summary }}</p>
          <div class="pub-links">
            <a href="{{ '/policy-briefs/' | relative_url }}">Read Brief Summary →</a>
            <a href="{{ pb1.external_url }}" target="_blank" rel="noopener noreferrer">Brief Portal ↗</a>
          </div>
        </div>
      {% endif %}

      {% assign sorted_pubs = site.publications | sort: "year" | reverse %}
      {% for pub in sorted_pubs limit:4 %}
        <div class="pub-item">
          <div class="pub-header">
            <span class="pub-year">{{ pub.year }}</span>
            <span class="pub-cat">{{ pub.category }}</span>
          </div>
          <div class="pub-title">{{ pub.title }}</div>
          <div class="pub-venue">{{ pub.venue }}</div>
          <div class="pub-links">
            {% if pub.external_url and pub.external_url != "" %}
              <a href="{{ pub.external_url }}" target="_blank" rel="noopener noreferrer">Publication Link ↗</a>
            {% endif %}
            {% if pub.doi and pub.doi != "" %}
              <span>DOI: <code>{{ pub.doi }}</code></span>
            {% endif %}
          </div>
        </div>
      {% endfor %}
    </div>
    <p style="margin-top: 0.9rem;">
      <a class="btn-outline" href="{{ '/publications/' | relative_url }}">Browse All Verified Publications →</a>
    </p>
  </section>
</div>
