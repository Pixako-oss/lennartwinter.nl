class Page {
    constructor(content) {
        this.content = content;
    }

    static parse(text) {
        return new Page(new DOMParser().parseFromString(text, "text/html"));
    }

    get version() {
        return this.content.querySelector("link[rel=stylesheet]")?.getAttribute("href");
    }

    get account() {
        return [...this.content.querySelectorAll(".sound ~ .account,.sound ~ .menu")];
    }

    replace(other) {
        this.content.title = other.content.title;
        this.content.querySelector(".sky").style.animationDelay = other.content.querySelector(".sky").style.animationDelay;
        for (const selector of ["header nav", "main", "footer"]) {
            this.content.querySelector(selector).replaceWith(other.content.querySelector(selector));
        }
        const incoming = other.account;
        this.account.forEach(element => element.remove());
        this.content.querySelector("header .bar").append(...incoming);
    }
}

class PageRequest {
    constructor(address, options = {}) {
        this.address = address;
        this.options = options;
    }

    static fromForm(form, submitter) {
        const fields = new URLSearchParams(new FormData(form, submitter));
        return new PageRequest(form.action, { method: "POST", body: fields });
    }

    get sends() {
        return this.options.method === "POST";
    }

    async load(signal) {
        const response = await fetch(this.address, { ...this.options, signal });
        if (!response.headers.get("Content-Type")?.startsWith("text/html")) throw new Error("This address is not a page.");
        return { address: response.url, page: Page.parse(await response.text()) };
    }
}

class PageNavigator {
    static scrollDelay = 100;

    constructor(loader) {
        this.loader = loader;
        this.current = new Page(document);
        this.address = PageNavigator.path(location);
        history.scrollRestoration = "manual";
        addEventListener("pagehide", () => history.scrollRestoration = "auto");
        addEventListener("pageshow", () => history.scrollRestoration = "manual");
        addEventListener("scroll", () => this.rememberScroll(), { passive: true });
        addEventListener("popstate", event => this.travel(event.state));
        document.addEventListener("click", event => this.follow(event));
        document.addEventListener("submit", event => this.submit(event));
    }

    static path({ pathname, search }) {
        return pathname + search;
    }

    static isPage(address) {
        return address.origin === location.origin && !address.pathname.startsWith("/auth/");
    }

    rememberScroll() {
        clearTimeout(this.scrollTimer);
        this.scrollTimer = setTimeout(() => history.replaceState({ scroll: scrollY }, ""), PageNavigator.scrollDelay);
    }

    follow(event) {
        const link = event.target.closest("a[href]");
        if (!link || event.defaultPrevented || event.button || event.ctrlKey || event.metaKey || event.shiftKey || event.altKey) return;
        if (link.target || link.origin !== location.origin || link.hash) return;
        if (!PageNavigator.isPage(link)) return this.loader.show();
        event.preventDefault();
        this.visit(new PageRequest(link.href), () => location.assign(link.href));
    }

    submit(event) {
        const form = event.target;
        if (event.defaultPrevented || form.method !== "post" || !PageNavigator.isPage(new URL(form.action))) return;
        event.preventDefault();
        this.visit(PageRequest.fromForm(form, event.submitter), () => form.submit());
    }

    travel(state) {
        if (PageNavigator.path(location) === this.address) return;
        if (this.sending) return location.reload();
        clearTimeout(this.scrollTimer);
        this.visit(new PageRequest(location.href), () => location.reload(), state?.scroll ?? 0);
    }

    async visit(request, reload, scroll) {
        if (this.sending) return;
        this.controller?.abort();
        const { signal } = this.controller = new AbortController();
        const covered = this.loader.show();
        this.sending = request.sends;
        try {
            const { address, page } = await request.load(signal);
            await covered;
            if (signal.aborted) return;
            if (page.version !== this.current.version) return location.assign(address);
            this.show(address, page, scroll);
            this.loader.hide();
        } catch {
            if (!signal.aborted) reload();
        } finally {
            if (!signal.aborted) this.sending = false;
        }
    }

    show(address, page, scroll) {
        clearTimeout(this.scrollTimer);
        if (scroll === undefined) {
            history.replaceState({ scroll: scrollY }, "");
            if (address !== location.href) history.pushState({ scroll: 0 }, "", address);
        }
        this.address = PageNavigator.path(location);
        this.current.replace(page);
        const main = document.querySelector("main");
        main.tabIndex = -1;
        main.focus({ preventScroll: true });
        scrollTo(0, scroll ?? 0);
        document.dispatchEvent(new Event("pagechange"));
    }
}
