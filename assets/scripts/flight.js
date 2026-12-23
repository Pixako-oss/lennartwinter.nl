class StarFlight {
    static fall = 10000;
    static rest = 10000;
    static guard = 1000;

    constructor(navigator) {
        this.navigator = navigator;
        this.timers = [];
        document.addEventListener("click", event => event.target.closest(".launch") ? this.start() : this.leave());
        document.addEventListener("keydown", event => event.key === "Escape" && this.leave());
        document.addEventListener("pagechange", () => this.reset());
    }

    start() {
        if (this.started) return;
        this.started = performance.now();
        document.documentElement.classList.add("falling");
        document.dispatchEvent(new Event("departure"));
        this.timers = [
            setTimeout(() => this.arrive(), StarFlight.fall),
            setTimeout(() => this.finish(), StarFlight.fall + StarFlight.rest)
        ];
    }

    arrive() {
        this.finale = document.createElement("div");
        this.finale.className = "finale";
        document.body.append(this.finale);
        document.dispatchEvent(new Event("arrival"));
    }

    leave() {
        if (this.started && performance.now() - this.started > StarFlight.guard) this.finish();
    }

    finish() {
        this.timers.forEach(clearTimeout);
        this.navigator.visit(new PageRequest(location.href), () => location.reload());
    }

    reset() {
        this.timers.forEach(clearTimeout);
        this.finale?.remove();
        this.started = undefined;
        document.documentElement.classList.remove("falling");
    }
}
