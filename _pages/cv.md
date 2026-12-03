---
layout: default
title: "Curriculum Vitae"
permalink: /cv/
description: "Verified academic and professional Curriculum Vitae of Cecep Mustafa, S.H., LL.M., Ph.D."
---
<div class="container page-wrap">
  <header class="page-header">
    <p class="eyebrow" data-en="Curriculum Vitae" data-id="Daftar Riwayat Hidup">Curriculum Vitae</p>
    <h1>Cecep Mustafa, S.H., LL.M., Ph.D.</h1>
    <p class="lead">{{ site.data.authors.headline }} · {{ site.data.authors.location }}</p>
    <p style="margin-top:0.75rem;">
      <button type="button" class="btn-outline" onclick="window.print()">Print / Save as PDF</button>
    </p>
  </header>

  <section>
    <h2>Professional Profile</h2>
    <p>{{ site.data.authors.bio_short }}</p>
  </section>

  <section>
    <h2>Education (Verified)</h2>
    <div class="table-wrap">
      <table>
        <thead>
          <tr><th>Degree / Field</th><th>Institution</th><th>Period</th><th>Source</th></tr>
        </thead>
        <tbody>
          <tr>
            <td><strong>Ph.D.</strong> in Applied Social Science</td>
            <td>University of Stirling, United Kingdom</td>
            <td>2014–2019</td>
            <td><a href="https://orcid.org/0000-0003-0037-497X" target="_blank" rel="noopener noreferrer">ORCID</a></td>
          </tr>
          <tr>
            <td><strong>LL.M.</strong> (Master of Laws)</td>
            <td>Verified degree title (institution details pending confirmation)</td>
            <td>Verified</td>
            <td><a href="https://ebook.bsdk.mahkamahagung.go.id/index.php/product/06-disparitas-pemidanaan-terkait-tindak-pidana-kesusilaan-yang-diatur-di-dalam-kuhp-dan-di-luar-kuhp/" target="_blank" rel="noopener noreferrer">BSDK MA-RI</a></td>
          </tr>
          <tr>
            <td><strong>S.H.</strong> (Sarjana Hukum)</td>
            <td>Verified degree title (institution details pending confirmation)</td>
            <td>Verified</td>
            <td><a href="https://ebook.bsdk.mahkamahagung.go.id/index.php/product/06-disparitas-pemidanaan-terkait-tindak-pidana-kesusilaan-yang-diatur-di-dalam-kuhp-dan-di-luar-kuhp/" target="_blank" rel="noopener noreferrer">BSDK MA-RI</a></td>
          </tr>
        </tbody>
      </table>
    </div>
  </section>

  <section>
    <h2>Employment &amp; Institutional Experience</h2>
    <div class="table-wrap">
      <table>
        <thead>
          <tr><th>Role</th><th>Institution</th><th>Period</th></tr>
        </thead>
        <tbody>
          <tr>
            <td><strong>Hakim Yustisial &amp; Judicial Policy Analyst</strong></td>
            <td>Pusat Strategi Kebijakan (Pustrajak), BSDK Mahkamah Agung Republik Indonesia</td>
            <td>2018–present</td>
          </tr>
          <tr>
            <td><strong>Postgraduate Lecturer</strong></td>
            <td>Universitas Ibnu Chaldun Jakarta</td>
            <td>Ongoing</td>
          </tr>
          <tr>
            <td><strong>Lecturer Affiliation</strong></td>
            <td>University of Stirling, United Kingdom</td>
            <td>2023–present (ORCID)</td>
          </tr>
          <tr>
            <td><strong>Academic Affiliation</strong></td>
            <td>University of Sharjah</td>
            <td>Verified (ORCID)</td>
          </tr>
        </tbody>
      </table>
    </div>
  </section>

  <section>
    <h2>Research Interests</h2>
    <ul>
      <li>Judicial Policy, Sentencing Discretion &amp; Institutional Reform</li>
      <li>Access to Justice, Legal Aid &amp; Industrial Relations / UMKM Justice</li>
      <li>Judicial Governance, Caseload Statistics &amp; Open Data</li>
      <li>Regulatory Impact Assessment (Ex-Post RIA) &amp; Electronic Mediation</li>
      <li>Neuro-Symbolic Legal AI, Knowledge Graphs &amp; Structured RAG</li>
    </ul>
  </section>

  <section>
    <h2>Selected Publications</h2>
    <ul>
      <li>Mustafa, C. (2025). A Cross-Jurisdictional Exploration of Inadvertent Negligence in Legal Theory and Practice. <em>Jurnal Hukum dan Peradilan</em>, 14(1), 131–160. DOI: <code>10.25216/jhp.14.1.2025.131-160</code></li>
      <li>Suhariyanto, B., &amp; Mustafa, C. (2022). Analysis and Evaluation of Legal Aid in the Indonesian Court. <em>Jurnal Hukum dan Peradilan</em>, 11(2), 176–194. DOI: <code>10.25216/jhp.11.2.2022.176-194</code></li>
      <li>Mustafa, C. (2021). The view of judicial activism and public legitimacy. <em>Crime, Law and Social Change</em>. DOI: <code>10.1007/s10611-021-09955-0</code></li>
      <li>Mustafa, C., Malloch, M., &amp; Smith, N. H. (2020). Judicial perspectives on the sentencing of minor drug offenders in Indonesia: discretionary practice and compassionate approaches. <em>Crime, Law and Social Change</em>. DOI: <code>10.1007/s10611-020-09896-0</code></li>
    </ul>
    <p><a href="{{ '/publications/' | relative_url }}">View full verified publication list →</a></p>
  </section>

  <section>
    <h2>Technical Competencies</h2>
    <ul>
      <li><strong>Data &amp; Research:</strong> Qualitative socio-legal methodology, regulatory impact assessment, reproducible open-data pipelines (Python, UTF-8 CSV, JSONL, SQLite, PostgreSQL).</li>
      <li><strong>Legal AI &amp; Knowledge Engineering:</strong> Neuro-symbolic statutory graphs (Neo4j), vector retrieval (Qdrant), local LLM inference (Ollama), automated test suites (pytest).</li>
      <li><strong>Publishing &amp; Knowledge Systems:</strong> GitHub Pages, Jekyll, MediaWiki (Miraheze), Kaggle Open Datasets, LaTeX / Markdown documentation.</li>
    </ul>
  </section>

  <section>
    <h2>External Academic Profiles</h2>
    <div class="profile-links">
      {% for p in site.data.social.profiles %}
        <a class="pill-link" href="{{ p.url }}" target="_blank" rel="noopener noreferrer">{{ p.name }}: {{ p.label }} ↗</a>
      {% endfor %}
    </div>
  </section>

  <div class="notice">
    A standalone downloadable PDF CV can be added to <code>assets/files/cv-cecep-mustafa.pdf</code> once the owner approves the final CV content.
  </div>
</div>
