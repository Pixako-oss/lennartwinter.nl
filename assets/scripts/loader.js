class Loader {
    static cover = 200;

    constructor(element) {
        this.element = element;
        if (document.readyState === "complete") this.hide();
        else addEventListener("load", () => this.hide());
        addEventListener("pageshow", event => event.persisted && this.hide());
    }

    show() {
        document.querySelector(".menu:popover-open")?.hidePopover();
        this.element.classList.remove("done");
        return new Promise(resolve => setTimeout(resolve, Loader.cover));
    }

    hide() {
        this.element.classList.add("done");
    }
}
