# Documentation index

Development docs for nayose. Read [workflow.md](workflow.md) first, then dive into each tool's details as needed.

## Tooling — how we work

| Document | Contents |
| --- | --- |
| [workflow.md](workflow.md) | **Start here.** The development workflow combining the three tools |
| [grill-me.md](grill-me.md) | The Agent Skill that interrogates requirements out of you |
| [cc-sdd.md](cc-sdd.md) | Spec-driven development harness (requirements → design → tasks) |
| [cortex-code.md](cortex-code.md) | The foundation AI coding agent (Cortex Code / CoCo) |
| [../AGENTS.md](../AGENTS.md) | Project memory for Cortex Code |

```
grill-me (what) → cc-sdd (the how-to-build spec) → Cortex Code (implementation)
```

At each stage a human reviews and approves before moving on. See [workflow.md](workflow.md) for details.

## Product — VendorGuard (what we are building)

VendorGuard は、多言語ベンダー名寄せ + なりすまし請求検知の Snowflake ネイティブ・アプリケーション。Snowflake CoCo CLI Hackathon 2026 への提出作。**以下3点は日本語で記述。**

| ドキュメント | 内容 |
| --- | --- |
| [vendorguard-product-plan.md](vendorguard-product-plan.md) | **企画書。** 課題・市場・ペルソナ・競合・価値・ロードマップ・事業性 |
| [vendorguard-design.md](vendorguard-design.md) | **技術設計書。** データモデル(DDL)・名寄せパイプライン・自律ループ・安全設計・セキュリティ・コスト |
| [vendorguard-execution-plan.md](vendorguard-execution-plan.md) | **実行計画書。** 15日のマイルストーン・提出チェックリスト・リスク管理 |
| [adr/](adr/) | **ADR（設計判断記録）。** なぜその選択をしたか、捨てた選択肢は何か |

```
企画書(なぜ・何を) → 技術設計書(どう作る) → 実行計画書(いつ・どの順で)
```

> 設計レビューの指摘(F1〜F14)は**結論のみ**を技術設計書の本文へ統合済み。改訂DDL・安全設計原則・v2方針は技術設計書が唯一の正。
