// shinyWidgets gallery

(function() {

  // Minimal R syntax highlighting --------------------------------------------

  var R_TOKENS = new RegExp(
    [
      "(#[^\\n]*)",                                        // 1 comment
      "(\"(?:[^\"\\\\]|\\\\.)*\"|'(?:[^'\\\\]|\\\\.)*')",  // 2 string
      "(\\b(?:function|if|else|for|in|while|repeat|return|TRUE|FALSE|NULL|NA|Inf|NaN)\\b)", // 3 keyword
      "(\\b\\d+(?:\\.\\d+)?(?:[eE][+-]?\\d+)?L?\\b)",      // 4 number
      "([A-Za-z.][\\w.]*(?=\\s*=(?!=)))",                  // 5 argument name
      "([A-Za-z.][\\w.]*(?=\\())"                          // 6 function call
    ].join("|"),
    "g"
  );
  var CLASSES = [null, "tok-comment", "tok-string", "tok-keyword", "tok-number", "tok-arg", "tok-fun"];

  function escapeHtml(text) {
    return text
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;");
  }

  function highlightR(code) {
    var html = "";
    var last = 0;
    var match;
    R_TOKENS.lastIndex = 0;
    while ((match = R_TOKENS.exec(code)) !== null) {
      if (match[0].length === 0) {
        R_TOKENS.lastIndex++;
        continue;
      }
      html += escapeHtml(code.slice(last, match.index));
      for (var i = 1; i < CLASSES.length; i++) {
        if (match[i] !== undefined) {
          html += '<span class="' + CLASSES[i] + '">' + escapeHtml(match[0]) + "</span>";
          break;
        }
      }
      last = match.index + match[0].length;
    }
    html += escapeHtml(code.slice(last));
    return html;
  }

  function highlightAll() {
    document.querySelectorAll(".gallery-code code.language-r").forEach(function(el) {
      if (el.dataset.highlighted) return;
      el.innerHTML = highlightR(el.textContent);
      el.dataset.highlighted = "true";
    });
  }


  // Copy code ----------------------------------------------------------------

  function copyCode(button) {
    var code = button.parentElement.querySelector("code");
    if (!code || !navigator.clipboard) return;
    navigator.clipboard.writeText(code.textContent).then(function() {
      button.classList.add("btn-success");
      setTimeout(function() {
        button.classList.remove("btn-success");
      }, 1000);
    });
  }


  // Home page: navigation & search -------------------------------------------

  function goToPage(id) {
    if (window.Shiny && Shiny.setInputValue) {
      Shiny.setInputValue("gallery_goto", id, { priority: "event" });
      window.scrollTo(0, 0);
    }
  }

  function filterHome(query) {
    query = query.trim().toLowerCase();
    document.querySelectorAll(".gallery-home-section").forEach(function(section) {
      var visible = 0;
      section.querySelectorAll(".gallery-home-card").forEach(function(card) {
        var match = query === "" || card.dataset.gallerySearch.indexOf(query) > -1;
        card.classList.toggle("gallery-hidden", !match);
        if (match) visible++;
      });
      section.classList.toggle("gallery-hidden", visible === 0);
    });
  }

  document.addEventListener("click", function(event) {
    var card = event.target.closest("[data-gallery-page]");
    if (card) {
      event.preventDefault();
      goToPage(card.dataset.galleryPage);
      return;
    }
    var copy = event.target.closest(".gallery-copy");
    if (copy) {
      copyCode(copy);
    }
  });

  document.addEventListener("input", function(event) {
    if (event.target.classList.contains("gallery-search")) {
      filterHome(event.target.value);
    }
  });

  // a page selected from the server (nav_select) opens its menu in the navbar:
  // close it once the page is displayed
  document.addEventListener("shown.bs.tab", function() {
    document.querySelectorAll(".navbar .dropdown-menu.show").forEach(function(menu) {
      var dropdown = menu.closest(".dropdown");
      var toggle = dropdown && dropdown.querySelector("[data-bs-toggle='dropdown']");
      if (toggle && window.bootstrap && bootstrap.Dropdown) {
        bootstrap.Dropdown.getOrCreateInstance(toggle).hide();
      }
      menu.classList.remove("show");
      if (toggle) {
        toggle.classList.remove("show");
        toggle.setAttribute("aria-expanded", "false");
      }
    });
  });

  document.addEventListener("DOMContentLoaded", highlightAll);
  // content can also be added later (e.g. renderUI)
  if (window.jQuery) {
    jQuery(document).on("shiny:value", function() {
      setTimeout(highlightAll, 0);
    });
  }

})();
