---
layout: default
title: "Talks and Presentations"
permalink: /talks/
description: "Verified international judicial training, seminars, knowledge-sharing series, and presentations by Cecep Mustafa, Ph.D."
---
<div class="container page-wrap">
  <header class="page-header">
    <p class="eyebrow" data-en="Outreach &amp; Exchange" data-id="Presentasi &amp; Pertukaran">Outreach &amp; Exchange</p>
    <h1 data-en="Talks &amp; Presentations" data-id="Presentasi &amp; Seminar">Talks &amp; Presentations</h1>
    <p class="lead">
      Verified international judicial training, comparative seminars, and open knowledge-sharing initiatives.
      Only independently verified activities are listed.
    </p>
  </header>

  <div class="pub-list">
    {% assign sorted_talks = site.talks | sort: "date" | reverse %}
    {% for talk in sorted_talks %}
      <article class="pub-item">
        <div class="pub-header">
          <span class="pub-year">{{ talk.date_display }}</span>
          <span class="pub-cat">{{ talk.talk_type }}</span>
        </div>
        <h2 style="margin-top:0.2rem; font-size:1.12rem;">{{ talk.title }}</h2>
        <p class="pub-venue">{{ talk.organizer }} · {{ talk.location }}</p>
        <div class="prose">{{ talk.content }}</div>
        <div class="pub-links">
          {% if talk.external_url and talk.external_url != "" %}
            <a href="{{ talk.external_url }}" target="_blank" rel="noopener noreferrer">Official Record / Portal ↗</a>
          {% endif %}
          {% if talk.repository_url and talk.repository_url != "" %}
            <a href="{{ talk.repository_url }}" target="_blank" rel="noopener noreferrer">GitHub Repository ↗</a>
          {% endif %}
        </div>
      </article>
    {% endfor %}
  </div>

  <div class="notice">
    Additional conference presentations, guest lectures, and workshop records can be added via Markdown files in <code>_talks/</code> once verified.
  </div>
</div>
