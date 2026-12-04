<div align="center">

# ⚡ INIXA Code

### **Free Zero-Auth AI Coding Agent for Your Terminal**
*58+ Built-in AI Models · No API Key · No Login · Auto IP Rotation · Full File & Shell Harness*

[![Release](https://img.shields.io/github/v/release/keerthan4531-a11y/inixa-inixa-code-releases?style=for-the-badge&color=38bdf8)](https://github.com/keerthan4531-a11y/inixa-inixa-code-releases/releases)
[![Stars](https://img.shields.io/github/stars/keerthan4531-a11y/inixa-inixa-code-releases?style=for-the-badge&color=a855f7)](https://github.com/keerthan4531-a11y/inixa-inixa-code-releases/stargazers)
[![Platform](https://img.shields.io/badge/Platform-Windows%20x64-0ea5e9?style=for-the-badge)](https://github.com/keerthan4531-a11y/inixa-inixa-code-releases/releases/latest)
[![Price](https://img.shields.io/badge/Price-%240.00%20Forever-22c55e?style=for-the-badge)](#)

<br />

**Stop paying \$20/month or hitting 50-message free caps just to code with AI in your terminal.**  
INIXA Code ships as a single standalone binary with **Read, Write, Edit, Glob, Grep, and Bash** tools built in — zero sign-ups, zero API keys.

</div>

---

## 🚀 1-Line Install (Windows PowerShell)

```powershell
iwr -useb https://raw.githubusercontent.com/keerthan4531-a11y/inixa-inixa-code-releases/main/install.ps1 | iex
```

**Install to a custom drive (e.g., `E:\inixa\bin`):**

```powershell
$env:INIXA_INSTALL_DIR = "E:\inixa\bin"; iwr -useb https://raw.githubusercontent.com/keerthan4531-a11y/inixa-inixa-code-releases/main/install.ps1 | iex
```

Open a **new terminal** in any project folder and run:

```powershell
inixa
```

Or run a one-shot autonomous task from CLI:

```powershell
inixa run --auto -m inixa/gpt-6 "Build a Vite + React landing page and run npm run build"
```

---

## ⚔️ Why INIXA Code?

| Feature | Paid Coding CLIs | Free Limited CLIs | **INIXA Code** |
| :--- | :---: | :---: | :---: |
| **API Key / Account Required** | Yes | Usually Yes | **No (Zero-Auth)** |
| **Monthly Cost** | \$20–\$200/mo | Free w/ strict cap | **\$0.00 Forever** |
| **Built-in Models** | 1–3 | 1–2 low-tier | **58+ Cloud Models** |
| **Auto Proxy IP Rotation** | No | No | **Built-in (`429` / rate-limit failover)** |
| **Full Agent Harness** | Yes | Partial | **Read, Write, Edit, Glob, Grep, Bash** |
| **Standalone Binary** | Node/Python req. | Varies | **Single `.exe` (No runtime needed)** |

---

## 🧠 Verified Coding-Agent Models

INIXA Code includes **INIXA Free Cloud** (`inixa/*`) and **Kilo Free Gateway** (`kilo/*`) out of the box:

- **`inixa/gpt-6`** — Native OpenAI `tools` support, fast multi-step React/Vite scaffolding & build self-healing
- **`inixa/claude-haiku-5-5`** — Reliable multi-file editing, refactoring, and shell execution
- **`inixa/gemini-2.5-flash`** — 1M context window, fast HTML/JS/CSS & code generation
- **`inixa/amazon-ergo-1.0`** — Reasoning model with bespoke UI generation & auto-nudge tool adapter
- **`kilo/kilo-auto/free`** — Anonymous Kilo Gateway with automatic proxy IP rotation on `401`/`402`/`429`

List all available models locally:

```powershell
inixa --pure models inixa
```

---

## 🛠️ Architecture Highlights

- **Universal Tool-Call Adapter:** Translates native OpenAI `tools`, `<tool_call>` JSON, `<invoke>` XML, and Ergo `<|open|>call_...` delimiters into real workspace tool executions (`Read`, `Write`, `Edit`, `Glob`, `Grep`, `Bash`).
- **Auto Proxy IP Rotation:** Automatically rotates through live open-source proxy pools when upstream endpoints return `429` or anonymous rate limits.
- **Smart Prompt Compaction:** Keeps `# Tool Calling Protocol` and latest tool results intact while compacting long histories to avoid upstream character caps.

---

## ⭐ Support the Project

If INIXA Code saves you time or money, **drop a ⭐ Star** on this repo — it helps other developers discover it!
