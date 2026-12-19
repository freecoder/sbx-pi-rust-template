# sbx-pi-rust-template

A starter template for [Rust](https://rust-lang.org/) development using [Pi](https://pi.dev), securely in a [Docker sandbox](https://docs.docker.com/ai/sandboxes/get-started/) and using a Rust development base image available at [Docker Hub](https://hub.docker.com/r/freecoderhub/sbx-pi-rust).

## What's Included

- `Cargo.toml` & `src/main.rs` - Minimal hello world example.
- `.sbx/` - Docker sandbox specification (`spec.yaml`), pre-seeded home files (`files/home/.pi/agent/models.json`), and launch scripts (`run.sh` for Linux/macOS, `run.zsh` for Zsh, `run.cmd` for Windows).
- `.pi/` - Pi project-level configuration placeholder.
- `AGENTS.md` - Session startup instructions and high-level guidelines.
- `RUST.md` - Idiomatic Rust coding conventions and API design guidelines.

## Quick Start

1. Create a new repository from this template via the GitHub UI (**Use this template**) or the GitHub CLI:

```bash
gh repo create my-rust-project --template freecoder/sbx-pi-rust-template --private --clone
cd my-rust-project
```

2. Launch the sandbox:

- **Linux / macOS**:

```bash
.sbx/run.sh
```

- **Windows**:

```cmd
.sbx\run.cmd
```

The container boots `docker.io/freecoderhub/sbx-pi-rust:latest`, updates Ubuntu packages, Rust, and Pi (logging output to `/tmp/update_*.txt`), and launches `pi` inside your workspace.

---

## Customization

### 1. Changing the Sandbox Timezone (e.g., Hong Kong)

By default, `.sbx/spec.yaml` sets the container timezone to `UTC`. To match your local timezone (for example, `Asia/Hong_Kong`), update the `setup.install` step in `.sbx/spec.yaml`:

```yaml
    - description: "Update Installation"
      user: "0"
      command: |
        ( /usr/bin/apt-get update &&
          /usr/bin/apt-get upgrade -y &&
          ln -sf /usr/share/zoneinfo/Asia/Hong_Kong /etc/localtime &&
          echo "Asia/Hong_Kong" > /etc/timezone
        ) > /tmp/update_ubuntu.txt 2>&1
```

And update the persistent environment export at the bottom of `.sbx/spec.yaml`:

```yaml
        export TZ="Asia/Hong_Kong"
```

### 2. Adding a Custom Model

`.sbx/files/home/.pi/agent/models.json` ships empty (`{"providers": {}}`) so you can configure your preferred provider or local OpenAI-compatible inference endpoint. To point Pi at a local server, populate `.sbx/files/home/.pi/agent/models.json`:

```json
{
  "providers": {
    "sglang": {
      "baseUrl": "http://192.168.0.1:8000/v1",
      "api": "openai-completions",
      "apiKey": "n/a",
      "compat": {
        "supportsDeveloperRole": false,
        "supportsReasoningEffort": false
      },
      "models": [
        {
          "id": "Qwen/Qwen4-35B-A3B-FP8",
          "name": "Qwen4-35B-A3B-FP8",
          "provider": "sglang",
          "reasoning": true,
          "input": ["text", "image"],
          "contextWindow": 128000,
          "maxTokens": 65536
        }
      ]
    }
  }
}
```

Adjust `baseUrl`, the model ID, and token limits to match your local inference server.

### 3. Publishing Ports (Optional)

If you build a web service inside the sandbox and need host port forwarding, pass `--publish` to `sbx run` in `.sbx/run.sh`, `.sbx/run.zsh`, and `.sbx/run.cmd`:

```sh
sbx run \
    --name "\$sandbox_name" \
    "\$script_dir" \
    "\$working_dir"
```

## License

MIT — see `LICENSE` for details.
