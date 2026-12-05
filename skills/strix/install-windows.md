# Strix on this Windows PC

This machine is Windows. The official `curl | bash` installer expects a Unix shell. Prefer one of these.

## Docker

1. Install [Docker Desktop](https://www.docker.com/products/docker-desktop/) if missing.
2. Start Docker Desktop and wait until it is running.
3. Confirm: `docker info`

Without Docker, use the managed cloud at https://app.strix.ai instead of the local CLI.

## Install the CLI

**Option A - pipx (preferred)**

```powershell
pipx install strix-agent
strix --version
```

**Option B - pip user install**

```powershell
python -m pip install --user strix-agent
```

Ensure the Python Scripts folder is on PATH.

**Option C - WSL**

In Ubuntu/WSL: `curl -sSL https://strix.ai/install | bash`

## LLM env (PowerShell, current session)

```powershell
$env:STRIX_LLM = "anthropic/claude-sonnet-4-6"
$env:LLM_API_KEY = "sk-..."   # user pastes; do not write into repo files
```

Persist with User environment variables in Windows Settings if they want it every session. Config may also land in `~/.strix/cli-config.json` after first run - do not commit that file.

## First run

```powershell
cd <their-app>
strix -n -t ./ --scan-mode quick --max-budget 10
```

Results: `strix_runs/` in the working directory. Add `strix_runs/` to `.gitignore` if it is not already ignored.
