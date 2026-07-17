# nayose

名寄せ（レコードリンケージ / 名寄せ・重複統合）を扱うプロジェクトです。

このリポジトリでは、実装を書き始める前に「何を作るか」を固める **スペック駆動開発（Spec-Driven Development, SDD）** を採用します。中心となるのは次の3つのツール／手法です。

| ツール | 役割 | ひとことで言うと |
| --- | --- | --- |
| **Claude Code** | AI コーディングエージェント | 実際に読んで・書いて・直す本体 |
| **cc-sdd** | スペック駆動開発ハーネス | 要件 → 設計 → タスク → 実装を型にはめる |
| **grill-me** | 要件深掘りスキル | 作り始める前に「本当に欲しいもの」を尋問して炙り出す |

これらは競合ではなく、**1本のワークフロー**としてつながります。

```
アイデア / ざっくり要望
   │
   ▼  grill-me       … 質問攻めで意図・制約・前提を確定
   │
   ▼  cc-sdd         … requirements → design → tasks に構造化
   │
   ▼  Claude Code    … タスク単位で実装・レビュー・デバッグ
   │
   ▼  動くコード
```

> 💡 AI コーディングで一番高くつく失敗はバグではなく「間違ったものを、きれいに作り込んでしまう」こと。上流でズレを潰すのがこのワークフローの狙いです。

## ドキュメント

- [docs/workflow.md](docs/workflow.md) — 3つを組み合わせた nayose の開発ワークフロー（まずここ）
- [docs/grill-me.md](docs/grill-me.md) — grill-me：要件を尋問で炙り出すスキル
- [docs/cc-sdd.md](docs/cc-sdd.md) — cc-sdd：スペック駆動開発ハーネス
- [docs/claude-code.md](docs/claude-code.md) — Claude Code：AI コーディングエージェント
- [CLAUDE.md](CLAUDE.md) — Claude Code 向けプロジェクトメモリ（エージェントが最初に読む）

## クイックスタート

```bash
# 1. Claude Code を用意（未導入なら）
npm install -g @anthropic-ai/claude-code

# 2. スペック駆動の足回り（cc-sdd）をこのリポジトリに導入
npx cc-sdd@latest --lang ja

# 3. 要件深掘りスキル（grill-me）を導入
npx skills@latest add satya-janghu/agent-skills/skills/grill-me

# 4. Claude Code を起動
claude
```

起動後の流れは [docs/workflow.md](docs/workflow.md) を参照してください。

## ライセンス

未定（プロジェクトの方針が決まり次第記載）。
