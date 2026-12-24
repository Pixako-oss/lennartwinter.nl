class Soundtrack {
    constructor(loop, { volume = 0.5, introduction, effect } = {}) {
        this.loop = loop;
        this.volume = volume;
        this.introduction = introduction;
        this.effect = effect;
    }

    static login(effect) {
        return new Soundtrack("login-loop.ogg", { introduction: "login-start.ogg", effect });
    }

    static choose({ pathname, search }) {
        const [, section, page] = pathname.split("/");
        switch (section) {
            case "":
                return new Soundtrack("ambience-7.ogg", { volume: 0.8 });
            case "projects":
                return new Soundtrack("ambience-1.ogg");
            case "blog":
                return new Soundtrack(page ? "ambience-2.ogg" : "ambience-1.ogg");
            case "account":
            case "admin":
                return new Soundtrack("status.ogg");
            case "contact":
                return Soundtrack.login(search.includes("sent=") ? "accept.wav" : "prompt.wav");
            case "login":
                return Soundtrack.login("prompt.wav");
            case "auth":
                return Soundtrack.login("deny.wav");
            default:
                return new Soundtrack("ambience-5.ogg");
        }
    }
}

class SoundPlayer {
    static effectLimit = 3000;
    static fade = 0.3;
    static departure = 8;
    static finale = "finale.ogg";
    static translation = "accept.wav";
    static gestures = ["click", "keydown", "touchend"];

    constructor(button) {
        this.button = button;
        this.enabled = SoundPlayer.read("sound") !== "off";
        this.playing = [];
        this.language = document.documentElement.lang;
        this.select();
        this.show();
        button.addEventListener("click", () => this.toggle());
        document.addEventListener("pagechange", () => this.change());
        document.addEventListener("departure", () => this.depart());
        document.addEventListener("arrival", () => this.arrive());
        if (this.enabled) this.prepare();
    }

    static read(key) {
        try {
            return localStorage.getItem(key);
        } catch {
            return null;
        }
    }

    static write(key, value) {
        try {
            localStorage.setItem(key, value);
        } catch {}
    }

    select() {
        this.soundtrack = Soundtrack.choose(location);
        this.selected = performance.now();
    }

    change() {
        const { loop } = this.soundtrack;
        this.select();
        this.translate();
        if (!this.context) return;
        const running = this.context.state === "running";
        if (loop !== this.soundtrack.loop) this.started = undefined;
        else if (running) this.playEffect().catch(() => {});
        if (!running && !this.started) this.stop();
        this.start();
    }

    translate() {
        const { lang } = document.documentElement;
        if (lang !== this.language) this.soundtrack.effect = SoundPlayer.translation;
        this.language = lang;
    }

    show() {
        this.button.setAttribute("aria-pressed", this.enabled);
    }

    toggle() {
        this.enabled = !this.enabled;
        SoundPlayer.write("sound", this.enabled ? "on" : "off");
        this.show();
        if (!this.context) return this.prepare();
        if (this.enabled) this.context.resume();
        else this.context.suspend();
    }

    prepare() {
        this.context = new AudioContext();
        this.context.addEventListener("statechange", () => this.start());
        SoundPlayer.gestures.forEach(name => addEventListener(name, () => this.wake()));
        this.wake();
        this.start();
    }

    wake() {
        if (this.enabled && this.context.state !== "running") this.context.resume().catch(() => {});
    }

    async load(name) {
        const response = await fetch(`/audio/${name}?v=${this.button.dataset.version}`);
        if (!response.ok) throw new Error(`The sound ${name} could not be loaded.`);
        return this.context.decodeAudioData(await response.arrayBuffer());
    }

    async start() {
        if (this.started || !this.soundtrack.loop || this.context.state !== "running") return;
        const started = this.started = Symbol(this.soundtrack.loop);
        this.playEffect().catch(() => {});
        try {
            await this.playMusic(started);
        } catch {
            if (this.started === started) this.started = undefined;
        }
    }

    depart() {
        this.soundtrack = new Soundtrack();
        if (!this.context) return;
        this.stop(SoundPlayer.departure);
        if (this.enabled) this.load(SoundPlayer.finale).catch(() => {});
    }

    arrive() {
        this.soundtrack = new Soundtrack(SoundPlayer.finale);
        this.started = undefined;
        if (this.context) this.start();
    }

    stop(fade = SoundPlayer.fade) {
        const now = this.context.currentTime;
        const end = this.context.state === "running" ? now + fade : now;
        for (const { source, output } of this.playing) {
            const { value } = output.gain;
            output.gain.cancelScheduledValues(now);
            output.gain.setValueAtTime(value, now);
            output.gain.linearRampToValueAtTime(0, end);
            source.stop(end);
        }
    }

    async playMusic(started) {
        const { loop, introduction, volume } = this.soundtrack;
        const names = introduction ? [introduction, loop] : [loop];
        const buffers = await Promise.all(names.map(name => this.load(name)));
        if (this.started !== started) return;
        this.stop();
        this.playing = [];
        const music = buffers.pop();
        let time = this.context.currentTime;
        for (const buffer of buffers) {
            this.playing.push(this.schedule(buffer, volume, time));
            time += buffer.duration;
        }
        this.playing.push(this.schedule(music, volume, time, true));
    }

    async playEffect() {
        if (!this.soundtrack.effect || performance.now() - this.selected > SoundPlayer.effectLimit) return;
        const failed = document.querySelector(".problem");
        this.schedule(await this.load(failed ? "deny.wav" : this.soundtrack.effect), 1, this.context.currentTime);
    }

    schedule(buffer, volume, time, loop = false) {
        const source = new AudioBufferSourceNode(this.context, { buffer, loop });
        const output = new GainNode(this.context, { gain: volume });
        source.connect(output).connect(this.context.destination);
        source.start(time);
        return { source, output };
    }
}

new SoundPlayer(document.querySelector(".sound"));
