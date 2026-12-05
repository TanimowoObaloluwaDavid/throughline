(() => {
  const phone = document.getElementById("phone");
  const screens = [...document.querySelectorAll(".screen")];
  const screenNav = document.getElementById("screen-nav");
  const navButtons = [...screenNav.querySelectorAll("[data-go]")];
  const stageTitle = document.getElementById("stage-title");
  const themeSwitch = document.getElementById("theme-switch");
  const themeLabel = document.getElementById("theme-label");
  const resetFlow = document.getElementById("reset-flow");
  const toast = document.getElementById("toast");

  const screenNames = {
    welcome: "Welcome",
    plan: "Plan",
    map: "Map & search",
    alerts: "Alerts",
    options: "Route options",
    detail: "Route detail",
    nav: "Active navigation",
    arrival: "Arrival",
    place: "Place detail",
    report: "Report barrier",
    plus: "Throughline Plus",
    you: "You",
  };

  const bottomDockScreens = new Set(["plan", "map", "alerts", "you"]);
  let currentScreen = "welcome";
  let history = ["welcome"];
  let reportStep = 1;
  let toastTimer;

  function showScreen(name, options = {}) {
    if (!screenNames[name]) return;
    const { push = true, replace = false } = options;

    if (name === currentScreen && !replace) return;

    screens.forEach((screen) => {
      const active = screen.dataset.screen === name;
      screen.classList.toggle("is-active", active);
      screen.setAttribute("aria-hidden", String(!active));
      screen.inert = !active;
      if (active) {
        const scroller = screen.querySelector(".screen-scroll, .detail-scroll, .report-body");
        if (scroller) scroller.scrollTop = 0;
      }
    });

    currentScreen = name;
    phone.dataset.screen = name;
    stageTitle.textContent = screenNames[name];

    navButtons.forEach((button) => {
      const active = button.dataset.go === name;
      button.classList.toggle("is-current", active);
      if (active) button.setAttribute("aria-current", "page");
      else button.removeAttribute("aria-current");
    });

    if (name === "report" && !options.keepReportState) resetReport();
    if (name === "arrival") resetArrival();

    if (push && !replace) {
      if (history[history.length - 1] !== name) history.push(name);
    }
    if (replace) history = [name];

    if (bottomDockScreens.has(name)) {
      // The dock is per-screen; this keeps the current item semantically correct.
      document.querySelectorAll(`.screen[data-screen="${name}"] .dock-item`).forEach((item) => {
        const active = item.dataset.go === name;
        item.classList.toggle("is-active", active);
        if (active) item.setAttribute("aria-current", "page");
        else item.removeAttribute("aria-current");
      });
    }
  }

  function goBack() {
    if (history.length > 1) {
      history.pop();
      showScreen(history[history.length - 1], { push: false });
      return;
    }
    showScreen("plan", { push: false });
  }

  function showToast(message) {
    clearTimeout(toastTimer);
    toast.textContent = message;
    toast.classList.add("is-visible");
    toastTimer = setTimeout(() => toast.classList.remove("is-visible"), 2200);
  }

  function resetReport() {
    reportStep = 1;
    document.querySelectorAll("[data-report-step]").forEach((section) => {
      section.hidden = Number(section.dataset.reportStep) !== 1;
    });
    const foot = document.querySelector("[data-report-foot]");
    if (foot) foot.hidden = false;
    const next = document.querySelector("[data-report-next]");
    if (next) {
      next.innerHTML = 'Continue <svg class="icon" aria-hidden="true"><use href="#i-chevron"/></svg>';
    }
    const counter = document.querySelector(".report-head .mono-label");
    if (counter) counter.textContent = "01 / 03";
    updateReportProgress();
  }

  function updateReportProgress() {
    document.querySelectorAll(".report-progress span").forEach((bar, index) => {
      bar.classList.toggle("is-done", index < reportStep);
    });
  }

  function resetArrival() {
    document.querySelectorAll(".verify-choice").forEach((button) => button.classList.remove("is-selected"));
  }

  function handleReportNext() {
    if (reportStep === 1) {
      reportStep = 2;
      document.querySelectorAll("[data-report-step]").forEach((section) => {
        section.hidden = Number(section.dataset.reportStep) !== 2;
      });
      const counter = document.querySelector(".report-head .mono-label");
      if (counter) counter.textContent = "02 / 03";
      const next = document.querySelector("[data-report-next]");
      if (next) {
        next.innerHTML = 'Submit report <svg class="icon" aria-hidden="true"><use href="#i-check"/></svg>';
      }
      updateReportProgress();
      const body = document.querySelector('[data-report-step="2"]');
      if (body) body.scrollTop = 0;
      return;
    }

    if (reportStep === 2) {
      reportStep = 3;
      document.querySelectorAll("[data-report-step]").forEach((section) => {
        section.hidden = Number(section.dataset.reportStep) !== 3;
      });
      const foot = document.querySelector("[data-report-foot]");
      if (foot) foot.hidden = true;
      const counter = document.querySelector(".report-head .mono-label");
      if (counter) counter.textContent = "03 / 03";
      updateReportProgress();
    }
  }

  function setTheme(theme) {
    const dark = theme === "dark";
    document.body.dataset.theme = dark ? "dark" : "light";
    themeSwitch.setAttribute("aria-pressed", String(dark));
    themeLabel.textContent = dark ? "Light mode" : "Dark mode";
    try {
      localStorage.setItem("throughline-theme", theme);
    } catch (error) {
      // Local files can block storage; the theme still works for this session.
    }
  }

  // Theme
  let savedTheme = "light";
  try {
    savedTheme = localStorage.getItem("throughline-theme") || "light";
  } catch (error) {
    savedTheme = "light";
  }
  const themeParam = new URLSearchParams(location.search).get("theme");
  if (themeParam === "dark" || themeParam === "light") savedTheme = themeParam;
  setTheme(savedTheme);

  themeSwitch.addEventListener("click", () => {
    setTheme(document.body.dataset.theme === "dark" ? "light" : "dark");
  });

  resetFlow.addEventListener("click", () => {
    history = ["welcome"];
    showScreen("welcome", { push: false });
    resetReport();
    showToast("Prototype flow reset");
  });

  // Global click behaviour
  document.addEventListener("click", (event) => {
    const goTarget = event.target.closest("[data-go]");
    if (goTarget) {
      const target = goTarget.dataset.go;
      if (screenNames[target]) {
        if (event.metaKey || event.ctrlKey) return;
        event.preventDefault();
        showScreen(target);
      }
    }

    const backTarget = event.target.closest("[data-back]");
    if (backTarget) {
      event.preventDefault();
      goBack();
      return;
    }

    const toastTarget = event.target.closest("[data-toast]");
    if (toastTarget) {
      showToast(toastTarget.dataset.toast);
    }

    const reportNext = event.target.closest("[data-report-next]");
    if (reportNext) {
      handleReportNext();
    }

    const reportReset = event.target.closest("[data-report-reset]");
    if (reportReset) {
      resetReport();
      showToast("Ready for another report");
    }

    const toggle = event.target.closest("[data-toggle]");
    if (toggle) {
      const next = toggle.getAttribute("aria-pressed") !== "true";
      toggle.setAttribute("aria-pressed", String(next));
      if (toggle.classList.contains("toggle")) {
        showToast(next ? "Route saved for offline use" : "Route removed from saved");
      }
    }

    const verify = event.target.closest("[data-verify]");
    if (verify) {
      document.querySelectorAll(".verify-choice").forEach((button) => button.classList.remove("is-selected"));
      verify.classList.add("is-selected");
      if (verify.dataset.verify === "no") {
        showToast("Tell us what changed");
        setTimeout(() => showScreen("report"), 380);
      } else {
        showToast(verify.dataset.verify === "mostly" ? "Thanks — noted as mostly step-free" : "Thanks — route verification recorded");
      }
    }

    const billing = event.target.closest("[data-billing]");
    if (billing) {
      document.querySelectorAll("[data-billing]").forEach((button) => {
        button.classList.toggle("is-selected", button === billing);
      });
      const annual = billing.dataset.billing === "annual";
      const price = document.getElementById("plus-price");
      const period = document.getElementById("plus-period");
      const note = document.getElementById("plus-note");
      if (annual) {
        price.textContent = "£29.99";
        period.textContent = "per year";
        note.textContent = "That’s £2.50 a month. Cancel anytime.";
      } else {
        price.textContent = "£3.99";
        period.textContent = "per month";
        note.textContent = "Billed monthly. Cancel anytime.";
      }
    }

    const barrier = event.target.closest("[data-barrier]");
    if (barrier) {
      document.querySelectorAll("[data-barrier]").forEach((button) => {
        button.classList.toggle("is-selected", button === barrier);
      });
    }

    const severity = event.target.closest(".severity");
    if (severity) {
      document.querySelectorAll(".severity").forEach((button) => {
        button.classList.toggle("is-selected", button === severity);
      });
    }

    const filterChip = event.target.closest(".filter-chip");
    if (filterChip && !filterChip.closest(".chip-wrap")) {
      const parent = filterChip.parentElement;
      if (parent && parent.classList.contains("chip-scroll")) {
        [...parent.querySelectorAll(".filter-chip")].forEach((chip) => {
          chip.classList.toggle("is-selected", chip === filterChip);
        });
      }
    }

    const segmented = event.target.closest(".segmented [role='tab']");
    if (segmented) {
      const parent = segmented.closest(".segmented");
      [...parent.querySelectorAll("[role='tab']")].forEach((tab) => {
        const selected = tab === segmented;
        tab.classList.toggle("is-selected", selected);
        tab.setAttribute("aria-selected", String(selected));
      });
    }

    const routeChoice = event.target.closest(".route-choice");
    if (routeChoice) {
      document.querySelectorAll(".route-choice").forEach((choice) => choice.classList.remove("is-selected"));
      routeChoice.classList.add("is-selected");
    }
  });

  document.addEventListener("keydown", (event) => {
    const routeChoice = event.target.closest(".route-choice");
    if (routeChoice && (event.key === "Enter" || event.key === " ")) {
      event.preventDefault();
      document.querySelectorAll(".route-choice").forEach((choice) => choice.classList.remove("is-selected"));
      routeChoice.classList.add("is-selected");
    }
    if (event.key === "Escape" && currentScreen !== "welcome") {
      goBack();
    }
  });

  // Start on the welcome screen, or a valid hash target.
  const initial = location.hash.replace("#", "");
  const start = screenNames[initial] ? initial : "welcome";
  history = [start];
  screens.forEach((screen) => {
    screen.setAttribute("aria-hidden", String(screen.dataset.screen !== start));
    screen.inert = screen.dataset.screen !== start;
  });
  const initialScreen = screens.find((screen) => screen.dataset.screen === start);
  if (initialScreen) initialScreen.classList.add("is-active");
  phone.dataset.screen = start;
  currentScreen = start;
  stageTitle.textContent = screenNames[start];
  navButtons.forEach((button) => {
    const active = button.dataset.go === start;
    button.classList.toggle("is-current", active);
    if (active) button.setAttribute("aria-current", "page");
  });
  resetReport();
  resetArrival();

  // Keep the URL useful for sharing a specific screen.
  window.addEventListener("hashchange", () => {
    const next = location.hash.replace("#", "");
    if (screenNames[next] && next !== currentScreen) showScreen(next);
  });

  const originalShowScreen = showScreen;
  showScreen = function (name, options = {}) {
    originalShowScreen(name, options);
    if (name && screenNames[name]) {
      try {
        window.history.replaceState(null, "", `#${name}`);
      } catch (error) {
        location.hash = name;
      }
    }
  };

  // Wire the initial hash without duplicating the entry in history.
  if (start !== "welcome") {
    try {
      window.history.replaceState(null, "", `#${start}`);
    } catch (error) {
      // ignore
    }
  }
})();
