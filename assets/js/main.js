(function () {
  // Mobile menu toggle
  var navToggle = document.getElementById("nav-toggle");
  var siteNav = document.getElementById("site-nav");
  if (navToggle && siteNav) {
    navToggle.addEventListener("click", function () {
      var open = siteNav.classList.toggle("is-open");
      navToggle.setAttribute("aria-expanded", open ? "true" : "false");
    });
  }

  // Theme toggle
  var themeBtn = document.getElementById("theme-toggle");
  var savedTheme = localStorage.getItem("cm_theme");
  if (savedTheme === "dark" || (!savedTheme && window.matchMedia && window.matchMedia("(prefers-color-scheme: dark)").matches)) {
    document.documentElement.setAttribute("data-theme", "dark");
  }
  if (themeBtn) {
    themeBtn.addEventListener("click", function () {
      var isDark = document.documentElement.getAttribute("data-theme") === "dark";
      var next = isDark ? "light" : "dark";
      document.documentElement.setAttribute("data-theme", next);
      localStorage.setItem("cm_theme", next);
    });
  }

  // Bilingual EN / ID toggle
  var langBtn = document.getElementById("lang-toggle");
  var currentLang = localStorage.getItem("cm_lang") || "en";
  function applyLang(lang) {
    document.querySelectorAll("[data-en][data-id]").forEach(function (el) {
      el.textContent = lang === "id" ? el.getAttribute("data-id") : el.getAttribute("data-en");
    });
    if (langBtn) {
      langBtn.textContent = lang === "id" ? "ID" : "EN";
    }
    document.documentElement.setAttribute("lang", lang);
  }
  applyLang(currentLang);
  if (langBtn) {
    langBtn.addEventListener("click", function () {
      currentLang = currentLang === "en" ? "id" : "en";
      localStorage.setItem("cm_lang", currentLang);
      applyLang(currentLang);
    });
  }

  // Filter + search for Publications & Policy Briefs
  function setupFilterable(containerId, searchId, itemSelector) {
    var container = document.getElementById(containerId);
    if (!container) return;
    var searchEl = document.getElementById(searchId);
    var activeCat = "all";
    var items = Array.prototype.slice.call(container.querySelectorAll(itemSelector));

    function update() {
      var q = searchEl ? searchEl.value.trim().toLowerCase() : "";
      var visible = 0;
      items.forEach(function (item) {
        var cat = item.getAttribute("data-category") || "";
        var text = item.textContent.toLowerCase();
        var matchCat = activeCat === "all" || cat === activeCat;
        var matchQ = !q || text.indexOf(q) !== -1;
        var show = matchCat && matchQ;
        item.style.display = show ? "" : "none";
        if (show) visible++;
      });
      var countEl = document.getElementById(containerId + "-count");
      if (countEl) {
        countEl.textContent = visible + " shown";
      }
    }

    document.querySelectorAll("[data-filter-target='" + containerId + "']").forEach(function (btn) {
      btn.addEventListener("click", function () {
        document.querySelectorAll("[data-filter-target='" + containerId + "']").forEach(function (b) {
          b.classList.remove("is-active");
        });
        btn.classList.add("is-active");
        activeCat = btn.getAttribute("data-filter") || "all";
        update();
      });
    });

    if (searchEl) {
      searchEl.addEventListener("input", update);
    }
    update();
  }

  setupFilterable("pub-list", "pub-search", ".pub-item");
  setupFilterable("brief-list", "brief-search", ".brief-item");
})();
