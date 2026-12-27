# 🤖 RestoApp Assistant

**RestoApp Assistant** (powered by OpenHarness) is the built-in streaming AI data assistant in RestoApp 2.5. It lets administrators and authorized staff ask questions about live restaurant data — orders, menu items, promotions, settings, and MCP tools — in natural language without writing SQL or navigating multiple tables.

Path: **Sidebar → Tools → RestoApp Assistant** (`/admin/openharness-agent`) or the **AI assistant** icon in the top header bar.

---

## 💬 Chat interface & controls

<figure markdown="1">
  <div class="annotated-screenshot" data-annotation-config="../screenshots/ai_assistant_overview.en.annotate.yml" markdown="1">
![RestoApp Assistant](screenshots/ai_assistant_overview.png){ loading=lazy }
  </div>
  <figcaption>Figure 1: RestoApp Assistant with an example connection — message composer, model and budget panels, and suggested prompts.</figcaption>
</figure>

- **Starter queries** — click a suggestion chip (such as *Summarize today's orders*, *Show the 5 most recent orders*, or *What MCP tools are available?*) to run common operational checks immediately.
- **Composer & attachments** — ask free-form questions, type `/` for commands, or click **`+`** to attach supported files for analysis. While a response streams, you can inspect tool calls and reasoning steps or click **Stop generating**.
- **New chat** — clears the current conversation thread and resets session context.

---

## 🧠 Model, context window & budget limits

Two collapsible drawers sit directly below the message composer:

| Panel | What it shows & controls |
|-------|--------------------------|
| **Model & context** | Active LLM name, **model switcher** (with relative spend multiplier such as `×1` or `×0.3` and context capacity), turn counter, visual **context usage bar**, and the **Compact** button to summarize older turns and free context tokens. |
| **Limits** | Share of the **daily budget** (`24h`) and **short burst window** (e.g. `4h`) consumed in relative percentages (`%`), plus a live countdown until the next automatic quota reset (*Resets in 3h*). |

---

## 🔌 Connection & permissions

- **Automatic gateway registration** — if no explicit `OPENHARNESS_API_KEY` is set, the assistant automatically registers with the RestoApp LLM broker once `PROJECT_NAME` is configured. Because the broker issues at most one key per hour per instance, a freshly deployed server may briefly display *Waiting for the next registration slot* and retry automatically.
- **Access control** — access to RestoApp Assistant is governed by the **`RestoApp Assistant`** (`ai-assistant-openharness`) permission token under **AI assistant** in [System → Groups](users-and-groups.md). Furthermore, the agent operates strictly within the data and tools permitted to your account.
