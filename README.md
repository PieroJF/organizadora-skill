# 🧭 organizadora

**One Claude Code session runs the fleet; the owner talks to it alone.**

A [Claude Code](https://claude.com/claude-code) skill for the *organizer* session (*organizadora*): the session that
coordinates other sessions (workers) on one project. It hands each unit of work to a worker with a self-contained
brief, keeps the approvals, the log and the channel with the project owner, hands its role over to a successor unit
by unit, and never closes or consumes a session that still has something running. It names itself
`ORGANIZADORA <phase> V<n> <PROJECT>` (for example `ORGANIZADORA P2 V7 ACME`), and the name stays put while it works.

The repository includes the **closed-title** mod, which gives Claude the `rename` tool the skill uses for that name.

> The skill and its manual are written in **Spanish**.

## What's in the box

```
skills/organizadora/
  SKILL.md                  what to read and when (loaded by Claude Code)
  MANUAL-ORGANIZADORA.md    the manual: principles, rules, known traps, templates, Linux recipes (~100 KB)
mod/closed-title/           the mod: rename tool, close tool and /closed command, with its tests
.claude-plugin/             marketplace with two plugins: organizadora (the skill) and closed-title (the mod)
install.sh                  installs the skill as /organizadora and the mod
```

**The manual** is the working standard of an organizer session, distilled from organizer sessions on three real
projects between October and December 2026: a go-live, dozens of deploys and dozens of organizer handovers. Its
cases are kept as examples under neutral labels (App, Web, Infra). The owner's orders are quoted literally, with
their date. The manual stands alone: nothing in it needs those projects.

- §1 how to read it, precedence, what it assumes of your environment and a glossary
- §2 ten principles
- §3 rules: role and limits, the owner channel and how to ask, delegation, messaging between sessions, start-up and
  handover, closing sessions and consuming handoffs, scheduled work, shared resources, production, context
  thresholds, the log and decisions, third parties
- §4 traps (error → rule)
- §5 templates (project sheet, log header, worker rules, brief, question to the owner, production OK, handover
  messages, the line to open a new session, a hand-written handoff)
- §6 a filled project sheet, §7 how the manual is maintained
- Appendix A recipes for Claude Code on Linux, Appendix B optional tools

The manual is long on purpose. `SKILL.md` makes Claude read it in four ranges with `sed`, never with a file reader that
could cut or summarise it, and reach for the rest only when a rule points there.

**The fixed name.** A session cannot type `/rename`. The `rename` tool (`mcp__closed-title__rename`) runs the
built-in `/rename` with an exact name once Claude's reply ends.
- **It stays:** it is a `/rename` like one you type, so a title hook that yields to `/rename` stops retitling the
  session.
- **At close:** a closing watcher that tags the current title turns it into `[closed] ORGANIZADORA …`.
- **What is refused:** a blank name, a name with `[closed]` or one over 80 characters is refused, never cut. The tool
  never closes the session.
- **Without the mod:** the skill gives you the exact `/rename` line to paste.

## Install

Requires Claude Code with mods (plugins with a hooks module; tested on 2.1.353). Appendix A's recipes assume Linux.

**Script** (the skill becomes `/organizadora`, the mod is installed from this clone):

```bash
git clone https://github.com/PieroJF/organizadora-skill
cd organizadora-skill
./install.sh                      # CLAUDE_CONFIG_DIR=<profile> ./install.sh for another profile
```

It skips whatever is already in place, including a closed-title you already load. The mod is read from the clone,
so keep the clone where it is.

**Plugins** (from GitHub, no clone to keep; the skill is then `/organizadora:organizadora`):

```
/plugin marketplace add PieroJF/organizadora-skill
/plugin install organizadora@organizadora-skill
/plugin install closed-title@organizadora-skill
```

Sessions that were already open get the `rename` tool after a restart.

## Use

Tell a session it is the organizer of a project («eres la organizadora de <proyecto>»), or that it takes over from
the current one. It reads the manual, names itself, fills in the project sheet (§5.1), and from then on:
- workers get one unit each, by reference, with a brief;
- the owner gets one question at a time, with options and a recommendation;
- a successor takes the role over one unit at a time, with a read-back of each.

The project sheet holds everything that differs between projects: what needs the owner, standing approvals, windows,
ports, slots, context thresholds, how pushes work. Each empty field has a stated default.

## Not included

The manual names a few tools its source projects had: a handoff skill with a closing watcher (B2), a ledger of
deferred long runs (B1), a measured context meter and a launcher for an external coding engine (B3). They are private
tooling and are not part of this repository. For each one, §1.3 of the manual says what to do without it: a
hand-written handoff, a table in the log, asking the owner for the context figure.

## Versions

- Manual: v1.0 of 3 Dec 2026, public edition of 21 Dec 2026. It is the edition its source organizers use, without
  the rules of one project and with the production values of its examples generalised.
- Mod: a copy of [closed-title](https://github.com/PieroJF/closed-title) 0.4.0 (commit `929da63`), without its own
  marketplace manifest. Fixes and new versions land there first.

## License

[MIT](LICENSE)
