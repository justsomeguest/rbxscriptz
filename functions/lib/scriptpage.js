import { shell } from "./layout.js";
import { renderMarkdown, escapeHtml } from "./markdown.js";
import { creators } from "./creators.js";
import { avatarInner, VERIFIED_ICON } from "./cards.js";

function renderScriptPage(scriptData, requestUrl) {
  const creator = creators[scriptData.creator];
  const template = scriptData.loader || 'loadstring(game:HttpGet(%URL%))()';
  const loaderCode = template
    .replace(/"%URL%"/g, `"${requestUrl}"`)
    .replace(/'%URL%'/g, `"${requestUrl}"`)
    .replace(/%URL%/g, `"${requestUrl}"`);
  const loaderEscaped = loaderCode.replace(/`/g, "\\`").replace(/\\/g, "\\\\");

  const creatorHtml = creator
    ? `<a href="/u/${creator.slug}" class="creator-link">
        <span class="avatar">${avatarInner(creator.username, creator.pfp)}</span>
        <span class="avatar-name">${escapeHtml(creator.username)}</span>
        ${VERIFIED_ICON}
      </a>`
    : `<span style="color:var(--text2);font-size:13px;">${escapeHtml(scriptData.creator)}</span>`;

  const typeClass = scriptData.type.toLowerCase() === "free"
    ? "free"
    : scriptData.type.toLowerCase() === "key system"
      ? "key"
      : "paid";
  const descHtml = renderMarkdown(scriptData.description);
  const imageHtml = scriptData.imageUrl
    ? `<div class="script-hero-img"><img src="${escapeHtml(scriptData.imageUrl)}" alt="${escapeHtml(scriptData.title)}"></div>`
    : "";

  const body = `
<div class="page-sm">
  <a class="back-link" href="/scripts">
    <svg xmlns="http://www.w3.org/2000/svg" width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M19 12H5M12 5l-7 7 7 7"/></svg>
    Scripts
  </a>

  <section class="script-hero">
    <span class="hero-badge ${typeClass}">✦ ${escapeHtml(scriptData.type)} · ${escapeHtml(scriptData.compatibility)}</span>
    <h1 class="grad">${escapeHtml(scriptData.title)}</h1>
    <div class="script-head-author">${creatorHtml}</div>
    ${imageHtml}
  </section>

  <section class="content-card">
    <div class="section-label">Description</div>
    <div class="prose">${descHtml}</div>
  </section>

  <section class="content-card">
    <div class="section-label">Loader</div>
    <div class="code-block">
      <div class="code-block-header">
        <div class="code-block-label">
          <div class="code-dots"><span></span><span></span><span></span></div>
          <span class="code-lang">lua</span>
        </div>
        <button class="copy-btn" id="loader-copy" type="button">
          <svg xmlns="http://www.w3.org/2000/svg" width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="9" y="9" width="13" height="13" rx="2"/><path d="M5 15H4a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h9a2 2 0 0 1 2 2v1"/></svg>
          Copy
        </button>
      </div>
      <div class="loader-box">${escapeHtml(loaderCode)}</div>
    </div>
  </section>

  <section class="content-card" style="margin-bottom:0;">
    <div class="section-label">Source</div>
    <div class="protected-notice">
      <div class="protected-notice-icon">
        <svg xmlns="http://www.w3.org/2000/svg" width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect><path d="M7 11V7a5 5 0 0 1 10 0v4"></path></svg>
      </div>
      <div>
        <div style="font-size:13px;font-weight:600;color:var(--text);margin-bottom:2px;">Source Protected</div>
        <div style="font-size:12.5px;color:var(--text2);">Script source is only served to executors. Use the loader above.</div>
      </div>
    </div>
    <button class="view-source-btn" id="view-source-btn" type="button">
      <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/></svg>
      View Source
    </button>
  </section>
</div>

<style>
  .script-hero {
    position: relative;
    border: 1px solid var(--border);
    border-radius: var(--radius-lg);
    background: linear-gradient(180deg, var(--bg2), #101014);
    padding: 22px;
    margin-bottom: 16px;
    overflow: hidden;
  }

  .script-hero::before {
    content: "";
    position: absolute;
    inset: 0 0 auto 0;
    height: 150px;
    background: radial-gradient(500px 150px at 50% -60px, rgba(4,115,252,0.22), transparent 75%);
    pointer-events: none;
  }

  .script-hero > * { position: relative; }

  .script-hero h1 { font-size: clamp(24px, 4.5vw, 32px); margin-bottom: 4px; }

  .script-hero .hero-badge.free  { color: var(--green);  background: rgba(74,222,128,0.07);  border-color: rgba(74,222,128,0.22); }
  .script-hero .hero-badge.paid  { color: var(--orange); background: rgba(251,146,60,0.07);  border-color: rgba(251,146,60,0.22); }
  .script-hero .hero-badge.key   { color: var(--violet); background: rgba(167,139,250,0.08); border-color: rgba(167,139,250,0.25); }

  .script-head-author { margin-top: 14px; }
  .creator-link {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 4px 12px 4px 5px;
    border: 1px solid var(--border);
    border-radius: 100px;
    background: var(--bg3);
    transition: border-color 0.12s, background 0.12s;
  }
  .creator-link:hover { border-color: var(--accent-border); background: var(--accent-dim); }

  .script-hero-img {
    margin-top: 20px;
    border-radius: var(--radius);
    overflow: hidden;
    border: 1px solid var(--border2);
    background: var(--bg4);
  }
  .script-hero-img img { width: 100%; aspect-ratio: 16 / 9; object-fit: cover; display: block; }

  .content-card {
    border: 1px solid var(--border);
    border-radius: var(--radius-lg);
    background: var(--bg2);
    padding: 18px;
    margin-bottom: 14px;
  }

  .code-block-header .copy-btn {
    color: #fff;
    background: linear-gradient(180deg, var(--accent-bright), var(--accent));
    border-color: transparent;
    box-shadow: 0 6px 16px -8px rgba(4,115,252,0.8);
  }
  .code-block-header .copy-btn:hover {
    color: #fff;
    background: linear-gradient(180deg, #4d9aff, var(--accent-bright));
    border-color: transparent;
  }
  .code-block-header .copy-btn.ok {
    color: var(--green);
    background: rgba(74,222,128,0.1);
    border-color: transparent;
    box-shadow: none;
  }

  .protected-notice {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 14px 16px;
    border: 1px solid var(--border);
    border-radius: var(--radius);
    background: var(--bg3);
    margin-bottom: 12px;
  }
  .protected-notice-icon {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 36px;
    height: 36px;
    border-radius: 50%;
    background: rgba(4,115,252,0.12);
    color: var(--accent);
    flex-shrink: 0;
  }

  .view-source-btn {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 10px 16px;
    border: 1px solid var(--border);
    border-radius: var(--radius);
    background: var(--bg3);
    color: var(--text);
    font-size: 13px;
    font-weight: 500;
    cursor: pointer;
    transition: border-color 0.12s, background 0.12s, color 0.12s;
  }
  .view-source-btn:hover {
    border-color: var(--accent-border);
    background: var(--accent-dim);
    color: var(--accent);
  }
  .view-source-btn:focus-visible {
    outline: 2px solid var(--accent);
    outline-offset: 2px;
  }
</style>

<script>
  (function() {
    const loaderBtn = document.getElementById("loader-copy");
    if (loaderBtn) {
      loaderBtn.addEventListener("click", async () => {
        try {
          await navigator.clipboard.writeText(\`${loaderEscaped}\`);
          loaderBtn.classList.add("ok");
          const prev = loaderBtn.innerHTML;
          loaderBtn.innerHTML = loaderBtn.innerHTML.replace("Copy", "Copied");
          setTimeout(() => { loaderBtn.classList.remove("ok"); loaderBtn.innerHTML = prev; }, 1500);
        } catch {}
      });
    }

    const viewSourceBtn = document.getElementById("view-source-btn");
    if (viewSourceBtn) {
      viewSourceBtn.addEventListener("click", () => {
        window.location.href = window.location.href + "?view=source";
      });
    }
  })();
</script>`;

  const meta = {
    title: scriptData.title,
    description: scriptData.description.replace(/[#*\`_]/g, "").slice(0, 160),
    image: scriptData.imageUrl
      ? (scriptData.imageUrl.startsWith("/") ? `https://rbxscriptz.pages.dev${scriptData.imageUrl}` : scriptData.imageUrl)
      : "https://rbxscriptz.pages.dev/icon.png",
    url: requestUrl.split("?")[0],
    type: "article",
    active: "scripts",
  };

  return shell(escapeHtml(scriptData.title), body, meta);
}

export { renderScriptPage };