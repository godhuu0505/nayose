# ADR（設計判断記録）一覧

なぜその選択をしたか、捨てた選択肢は何かを残す。実装中に判断が必要になったら、口頭で決めず
ADR に起こしてから進める（[AGENTS.md](../../AGENTS.md) のルール）。

**書式**: `NNNN-kebab-case-title.md`。先頭に「ステータス / 日付 / 関連」を置き、
`## コンテキスト` → `## 決定` → `## 帰結` の順で書く。

| # | タイトル | ステータス | 日付 |
|---|---|---|---|
| [0001](0001-development-harness.md) | 開発ハーネス（CI/CD・Lint・テスト・セキュリティ検査）の導入 | Accepted（CodeQL の部分は 0002 が置き換え） | 2026-07-18 |
| [0002](0002-codeql-default-setup.md) | CodeQL を Default setup に寄せ、advanced ワークフローを廃止する | Superseded by 0003（他の評価は有効） | 2026-07-18 |
| [0003](0003-codeql-advanced-hardened.md) | CodeQL は advanced setup を採用し、ワークフローを堅牢化する | Accepted | 2026-07-18 |

> 恒久的な仕様は[技術設計書](../vendorguard-design.md)へ、判断の記録は ADR へ。
> 両者が食い違ったら技術設計書を一次情報とし、ADR は「なぜそうなったか」の履歴として読む。
