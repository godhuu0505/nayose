# cc-sdd

**Spec-Driven Development（スペック駆動開発）** を Claude Code などのエージェントに持ち込む、最小構成のハーネス（npm パッケージ）。承認済みの仕様を「長時間まわる自律実装」に変えることを目指しています。Kiro 互換の仕様フォーマットを採用します。

- リポジトリ（本家）: https://github.com/gotalab/cc-sdd
- npm: https://www.npmjs.com/package/cc-sdd

> ⚠️ cc-sdd はコミュニティ製ツールで、複数のフォークが存在します。本ドキュメントは本家 `gotalab/cc-sdd`（v3 系, Agent Skills 方式）を基準にしています。導入前に最新の README を確認してください。

## なぜ使うのか

「ざっくり指示 → いきなり実装」だと、AI は自信満々に**間違ったもの**を作り込みます。cc-sdd は実装の前に

```
要件（何を）→ 設計（どう）→ タスク（手順）
```

を**ドキュメントとして残し**、各段でヒトのレビューを挟むことで、この事故を防ぎます。仕様ファイルが「唯一の正」になり、エージェントが迷子になりません。

## インストール

このリポジトリのルートで実行します（日本語で生成する例）。

```bash
# Claude Code 向け・日本語
npx cc-sdd@latest --lang ja

# 他エージェント例
npx cc-sdd@latest --codex-skills --lang ja
npx cc-sdd@latest --cursor-skills --lang zh-TW
```

対応エージェント（v3 時点）: Claude Code / Codex（安定）、Cursor / GitHub Copilot / Windsurf / OpenCode / Gemini CLI / Antigravity（beta）。対応言語は日本語・英語・中国語ほか多数。

## 生成されるもの（ファイル構成）

```
.kiro/
├── specs/       … 機能ごとの仕様（requirements / design / tasks）
├── steering/    … プロジェクトの常設ガイダンス（後述）
└── settings/
    ├── templates/  … ドキュメントの雛形
    └── rules/      … 生成ルール
.claude/skills/  … Claude Code 用スキル（/kiro-* コマンド）
```

## スラッシュコマンド（スキル）

| コマンド | 役割 |
| --- | --- |
| `/kiro-discovery` | 新規作業の入口。ざっくり要望を受け、brief / roadmap に整理 |
| `/kiro-spec-init` | 新しい仕様の器を作る |
| `/kiro-spec-requirements` | **EARS 形式**の要件（受け入れ基準つき）を生成 |
| `/kiro-spec-design` | アーキテクチャ・Mermaid 図・ファイル構成計画 |
| `/kiro-spec-tasks` | 実装タスクへ分解（依存・境界の注記つき） |
| `/kiro-impl` | 承認済みタスクを自律実装（TDD: RED→GREEN、タスク毎にレビュー） |
| `/kiro-steering` | steering（プロジェクトメモリ）の作成・更新 |
| `/kiro-validate-gap` | 仕様の抜け漏れ検証 |

> コマンド名はバージョンで変わります（旧: `/kiro:spec-init` のようなコロン区切り）。導入後は `/help` で実際に入ったコマンドを確認してください。

## 標準ワークフロー

```
/kiro-discovery      アイデアを brief に整理
      │  ← ヒトが確認・承認
/kiro-spec-requirements   EARS で「何を」
      │  ← ヒトが確認・承認
/kiro-spec-design         「どう作る」を設計
      │  ← ヒトが確認・承認
/kiro-spec-tasks          手順に分解
      │  ← ヒトが確認・承認
/kiro-impl                タスク単位で実装
```

各段の **承認ゲート**が肝です。前段が固まる前に次へ進めないことで、手戻りを防ぎます。

## EARS 形式とは

要件を曖昧さなく書くための記法。「〜のとき、システムは〜しなければならない」の型に落とします。

```
WHEN 入力レコードに正規化前の氏名が含まれるとき、
THE SYSTEM SHALL 全角/半角・旧字体を正規化してから照合キーを生成する。
```

nayose のような**名寄せロジック**は判定条件が命なので、EARS で受け入れ基準を先に固めると効果が大きい領域です。

## steering（プロジェクトメモリ）

`.kiro/steering/` に置く常設ガイダンス。プロジェクトの範囲・技術スタック・命名規約などを書いておくと、セッションをまたいでも文脈を再説明せずに済みます。Claude Code の [CLAUDE.md](../CLAUDE.md) と役割が近く、併用します。

## nayose での使いどころ

grill-me で意図を固めた後、その結論を入力に `/kiro-spec-requirements` 以降へ流し込むのが基本形です。連携は [workflow.md](workflow.md) を参照。
