# hd-gif

An agent skill that makes high-quality GIFs from video with [gifski](https://gif.ski), sized for posting on X: up to 1920×1080 at 30 fps, at the best settings that fit X's 15 MB limit.

<img src="https://github.com/user-attachments/assets/7dd81c65-4096-4d84-8a2a-004707b7f65d" width="682" alt="An iPad screen recording of an app's sidebar and pages, as a GIF made by make-gif">

- [`SKILL.md`](SKILL.md) is what the agent reads: when to use the skill, how to run it, and the measurements behind its choices.
- [`scripts/make-gif`](scripts/make-gif) does the work and runs without an agent too: `scripts/make-gif recording.mov` writes `recording.gif`, and `--help` lists every option.
- [`benchmark/run`](benchmark/run) reproduces the measurements in `SKILL.md`, and [`evals/`](evals) holds test cases in the layout `claude plugin eval` reads.

## Install

make-gif needs ffmpeg, gifski and `ssimulacra2` from JPEG XL. It is tested on macOS, and converting HDR video needs macOS's VideoToolbox.

```sh
brew install ffmpeg gifski jpeg-xl
git clone https://github.com/ide/hd-gif.git ~/.claude/skills/hd-gif
```

That folder is where Claude Code finds personal skills; other agents read `SKILL.md` from their own skills folder.
