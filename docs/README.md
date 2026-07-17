# ドキュメント一覧

nayose の開発ドキュメントです。まず [workflow.md](workflow.md) を読み、必要に応じて各ツールの詳細へ進んでください。

| ドキュメント | 内容 |
| --- | --- |
| [workflow.md](workflow.md) | **まずここ。** 3ツールを組み合わせた開発ワークフロー |
| [grill-me.md](grill-me.md) | 要件を尋問で炙り出す Agent Skill |
| [cc-sdd.md](cc-sdd.md) | スペック駆動開発ハーネス（要件→設計→タスク） |
| [claude-code.md](claude-code.md) | 土台となる AI コーディングエージェント |
| [../CLAUDE.md](../CLAUDE.md) | Claude Code 向けプロジェクトメモリ |

## 全体像

```
grill-me（何を）→ cc-sdd（どう作る仕様）→ Claude Code（実装）
```

各段でヒトがレビューして承認し、次へ進みます。詳細は [workflow.md](workflow.md) を参照。
