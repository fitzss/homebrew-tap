# fitzss/homebrew-tap

Official Homebrew tap for [GitBills](https://gitbills.com):

- **[`gitbills`](https://github.com/fitzss/gitbills)** (`0.3.3`) -- Offline PR security X-Ray (14 rules), anti-slop & `AGENTS.md` policy preflight, fail-before/pass-after execution proof (`gitbills prove`), local git hook installer (`gitbills hook install`), and stdio MCP server (`gitbills mcp`).
- **[`gh-bills`](https://github.com/fitzss/gh-bills)** (`0.2.3`) -- Standalone Go CLI & GitHub CLI extension (`gh bills`) for maintainer queue triage, PR X-Ray receipts, standing checks, and commit-pinned vouches.

## Install

```sh
brew install fitzss/tap/gitbills
brew install fitzss/tap/gh-bills
```

Or tap once and install by short name:

```sh
brew tap fitzss/tap
brew install gitbills gh-bills
```

## Quick verify

```sh
gitbills --version
gitbills preflight --help
gitbills hook status
gh-bills --version
```

## License

MIT
