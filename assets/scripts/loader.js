class Loader {
    static cover = 200;
    static limit = 6000;

    constructor(element) {
        this.element = element;
        this.opening = true;
        element.classList.add("ready");
        if (document.readyState === "complete") this.open();
        else addEventListener("load", () => this.open());
        setTimeout(() => this.open(), Loader.limit);
        addEventListener("pageshow", event => event.persisted && this.hide());
    }

    open() {
        if (this.opening) this.hide();
    }

    show() {
        this.opening = false;
        document.querySelector(".menu:popover-open")?.hidePopover();
        this.element.classList.remove("done");
        return new Promise(resolve => setTimeout(resolve, Loader.cover));
    }

    hide() {
        this.opening = false;
        this.element.classList.add("done");
    }
}
