# HomeSec — Cursor Session Management Guide
> How to never lose progress when switching Cursor accounts

---

## 🧠 The Core Idea

**Your `TODO.md` is the project's memory.** Cursor has no memory between accounts or sessions — but your files do. As long as `TODO.md` is always up to date, any Cursor session (on any account) can pick up exactly where you left off.

```
Your Code Files + TODO.md + MASTER_PROMPT.md
         = Everything Cursor needs to continue
```

---

## 📋 3 Files to Always Keep in Your Project Root

| File | Purpose | Update Frequency |
|------|---------|-----------------|
| `MASTER_PROMPT.md` | Full project spec, design rules, all screen details | Never (only change if you change your requirements) |
| `TODO.md` | Task tracker — the live "memory" of progress | After EVERY completed task |
| `SESSION_STARTER_PROMPT.md` | Template to paste into new Cursor sessions | Keep it, just fill in 3 fields each session |

Place all 3 in your **project root folder** (same level as `pubspec.yaml`).

---

## ✅ End-of-Session Routine (DO THIS EVERY TIME)

Before closing Cursor or switching accounts, do these 3 steps:

### Step 1 — Update TODO.md
Change the status of every task you completed:
```
⬜ Not Started  →  ✅ Done
🔄 In Progress  →  ✅ Done  (if finished)
⬜ Not Started  →  🔄 In Progress  (if you started but didn't finish)
```

**Example — what your TODO.md should look like mid-project:**
```markdown
| 1A.1 | app_colors.dart — full color palette          | ✅ Done        | |
| 1A.2 | app_text_styles.dart — Poppins type scale      | ✅ Done        | |
| 1A.3 | app_strings.dart — all string constants        | ✅ Done        | |
| 1A.4 | app_theme.dart — full dark ThemeData           | 🔄 In Progress | Half done |
| 1A.5 | glass_card.dart — reusable glassmorphism widget| ⬜ Not Started  | |
```

### Step 2 — Add a note if something is half-done
In the Notes column of TODO.md, write a quick note:
```markdown
| 1A.4 | app_theme.dart | 🔄 In Progress | TextTheme done, ButtonTheme missing |
```

### Step 3 — Save everything and push to GitHub
```bash
git add .
git commit -m "Session end: completed [list what you did]"
git push
```
> If you're not using Git yet, at minimum make sure all files are saved locally.

---

## 🚀 Start-of-Session Routine (New Account or New Session)

### Step 1 — Open Cursor Composer in Agent Mode
`Cmd+I` (Mac) or `Ctrl+I` (Windows) → select **Agent** mode

### Step 2 — Fill in SESSION_STARTER_PROMPT.md
Open the file and fill in the 3 fields:

```markdown
**Last completed task:** 1A.3 — app_strings.dart ✅

**Currently in progress:** 1A.4 — app_theme.dart (TextTheme done, ButtonTheme missing)

**Next task to do:** 1A.5 — glass_card.dart glassmorphism widget
```

### Step 3 — Paste into Cursor Composer and send
Copy the entire filled-in prompt → paste into Composer → press Enter.

Cursor will:
1. Read your `TODO.md` and `MASTER_PROMPT.md`
2. Scan your existing `lib/` folder
3. Tell you what it sees as done
4. Continue from exactly where you left off

---

## 🔄 Mid-Session Tip — Save Prompt Slots

Since you're on the free tier, each message costs a prompt. Use these strategies:

### Batch your requests
Instead of:
> "Create app_colors.dart" [send]
> "Now create app_text_styles.dart" [send]

Say:
> "Create these 3 files in one response: app_colors.dart, app_text_styles.dart, and app_strings.dart. Show all 3 files completely."

### Use "Continue" efficiently
When Cursor stops mid-file (hits output limit), say:
> "Continue from where you stopped. Show only the remaining code."

### Avoid re-explaining
Never re-explain the project in the middle of a session. Cursor already has the context. Just say:
> "Proceed to 1A.5 — glass_card.dart"

---

## ⚠️ Common Mistakes to Avoid

| Mistake | What Happens | Fix |
|---------|-------------|-----|
| Forgetting to update TODO.md | Next session Cursor doesn't know what's done, may rewrite files | Always update before closing |
| Pasting MASTER_PROMPT.md every time | Wastes prompt tokens, confusing | Use SESSION_STARTER_PROMPT.md instead |
| Not telling Cursor what account you're on | Doesn't matter — Cursor reads files, not accounts | ✅ No issue |
| Starting a new chat without reading existing code | Cursor rewrites already-done files | Always say "Read these files first" |
| Not using Agent mode | Cursor can't read your files in Chat mode | Always use Composer → Agent |

---

## 🗺️ Quick Status Check Command

At the start of any session, you can also paste just this short command:

```
Read TODO.md, MASTER_PROMPT.md, and scan lib/.
Tell me: what's ✅ done, what's 🔄 in progress, and what's the next ⬜ task.
Then begin the next task.
```

---

## 📊 Tracking Your Prompt Budget

Free Cursor gives ~50 fast requests per month per account. Rough estimates:

| Task Type | Prompts Used |
|-----------|-------------|
| Session start (read files + report) | ~2 prompts |
| Create one simple screen | ~2-3 prompts |
| Create one complex screen (Home, Admin) | ~3-5 prompts |
| Firebase service file | ~2-3 prompts |
| Fix a bug or error | ~1-2 prompts |
| Full session (design system setup) | ~8-12 prompts |

**Estimated prompts for full Phase 1 (UI only):** ~60-80 prompts
**Strategy:** Do 1-2 screens per account, switch, continue.

---

## 🗂️ Recommended Folder Layout

```
homesec/                        ← Flutter project root
├── pubspec.yaml
├── lib/
├── MASTER_PROMPT.md            ← ✅ Keep here
├── TODO.md                     ← ✅ Keep here (update constantly)
├── SESSION_STARTER_PROMPT.md   ← ✅ Keep here (fill in before each session)
└── ...
```

---

*HomeSec Session Guide — v1.0*
