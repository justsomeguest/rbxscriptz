import { isAcceptedRequest } from "./detect.js";
import { renderScriptPage } from "./scriptpage.js";

const SITE_HOSTNAME = "rbxscriptz.pages.dev";

function buildLoader(scriptData, requestUrl) {
    const template = scriptData.loader || "loadstring(game:HttpGet(%URL%))()";
    const url = scriptData.upstreamUrl;

    return template
        .replace(/"%URL%"/g, `"${url}"`)
        .replace(/'%URL%'/g, `"${url}"`)
        .replace(/%URL%/g, `"${url}"`);
}

async function fetchSource(request, context, upstream) {
    const url = new URL(upstream);

    if (url.hostname === SITE_HOSTNAME) {
        // Our own script: served from the static assets deployed with this site.
        const assetUrl = new URL(url.pathname, request.url).toString();
        return context.env.ASSETS.fetch(assetUrl);
    }

    // Someone else's script: fetch it here so the browser sees the source too.
    return fetch(upstream, {
        headers: { "User-Agent": "RBXScriptz-Pages/1.0" },
    });
}

async function serveScript(context, scriptData) {
    const request = context.request;
    const requestUrl = new URL(request.url);
    const isViewSource = requestUrl.searchParams.get("view") === "source";

    if (isAcceptedRequest(request)) {
        // Roblox/executor (WinInet): one clear loader line pointing at the source.
        const loader = `${buildLoader(scriptData, request.url)}\n`;
        return new Response(loader, {
            status: 200,
            headers: {
                "content-type": "text/plain; charset=utf-8",
                "cache-control": "no-store",
            },
        });
    }

    // Browser: if ?view=source, serve raw source; otherwise serve the script page UI.
    if (isViewSource) {
        let upstream;
        try {
            upstream = await fetchSource(request, context, scriptData.upstreamUrl);
        } catch {
            return new Response("Unable to retrieve the source right now.\n", {
                status: 502,
                headers: { "content-type": "text/plain; charset=utf-8" },
            });
        }

        if (!upstream.ok) {
            return new Response("Unable to retrieve the source right now.\n", {
                status: 502,
                headers: { "content-type": "text/plain; charset=utf-8" },
            });
        }

        const source = await upstream.text();
        return new Response(source, {
            status: 200,
            headers: {
                "content-type": "text/plain; charset=utf-8",
                "cache-control": "public, max-age=300",
                "x-content-type-options": "nosniff",
            },
        });
    }

    // Browser: serve the script page with UI, loader, and "View Source" button.
    const html = renderScriptPage(scriptData, request.url);
    return new Response(html, {
        status: 200,
        headers: {
            "content-type": "text/html; charset=utf-8",
            "cache-control": "no-store",
        },
    });
}

export { serveScript };