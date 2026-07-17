# nayose 開発ワークフロー（grill-me → cc-sdd → Claude Code）

3つのツールを1本のパイプラインとしてつなぐ、このリポジトリの標準的な進め方です。

```
┌─────────────┐   ┌─────────────┐   ┌──────────────┐
│  grill-me   │   │   cc-sdd    │   │  Claude Code │
│  意図を確定  │──▶│  仕様に構造化 │──▶│  実装・検証   │
│ .grill/*.md │   │ .kiro/specs │   │   コード     │
└─────────────┘   └─────────────┘   └──────────────┘
      WHAT?            HOW (spec)          BUILD
```

- **grill-me** = 何を作るのか（意図・制約）を人から引き出す
- **cc-sdd** = それを EARS 要件・設計・タスクへ落とす
- **Claude Code** = 承認済みタスクを実装し、検証する

各ツールの詳細は [grill-me.md](grill-me.md) / [cc-sdd.md](cc-sdd.md) / [claude-code.md](claude-code.md) を参照。

## セットアップ（初回のみ）

```bash
npm install -g @anthropic-ai/claude-code            # Claude Code
npx cc-sdd@latest --lang ja                          # cc-sdd（.kiro/ を生成）
npx skills@latest add satya-janghu/agent-skills/skills/grill-me   # grill-me
```

## ステップ・バイ・ステップ

### 0. Claude Code を起動

```bash
cd nayose
claude
```

### 1. grill-me — 意図を炙り出す

```
/grill-me 取引先マスタの名寄せ機能を作りたい
```

一問一答で詰めていき、結論が `.grill/<slug>.md`（Intent / Constraints / Key Decisions / Open Questions …）に残る。

**ゲート:** `.grill/<slug>.md` を自分で読み、方向性に納得できたら次へ。

### 2. cc-sdd — 仕様に構造化する

`.grill/<slug>.md` の内容を入力にして、要件から順に生成する。

```
/kiro-spec-init 取引先名寄せ
/kiro-spec-requirements    # grill-me の結論を貼る／参照させる → EARS 要件
/kiro-spec-design          # アーキテクチャ・ファイル構成計画
/kiro-spec-tasks           # 実装タスクへ分解
```

**ゲート（各段）:** `.kiro/specs/<name>/requirements.md` → `design.md` → `tasks.md` を人がレビューして承認してから次段へ。ここを飛ばさないことが事故防止の要。

### 3. Claude Code — 実装する

```
/kiro-impl        # タスク単位で自律実装（TDD, タスク毎にレビュー）
```

もしくは通常の依頼で「tasks.md の #1 を実装して」とタスクを1つずつ進める。**タスクごとにレビュー**し、diff を確認してからコミットする。

### 4. 検証してコミット

- テスト・型チェックを実行し、実際に動かして確認する。
- 変更が仕様（`requirements.md` の受け入れ基準）を満たすか照合する。
- 問題なければコミット。ズレていれば `tasks.md` / `design.md` に戻る。

## いつ、どこまでやるか（軽重の付け方）

| 変更の規模 | 進め方 |
| --- | --- |
| 1〜数ファイルの小修正・typo | ワークフロー不要。Claude Code に直接依頼 |
| 判断基準や仕様が絡む機能追加 | grill-me → cc-sdd → 実装のフルコース |
| 影響が読めない・論点が多い | まず grill-me を厚めに。設計を人が主導 |

> 目安として「4ファイル以上に触れる変更」や「一貫した終状態を持つリファクタ」は仕様を書く価値がある、とされます。

## つまずきやすいポイント

- **ゲートを飛ばさない。** 要件が曖昧なまま `/kiro-impl` すると、速く間違える。
- **grill-me に丸投げしない。** 設計の骨格は人が握り、質問には考えてから答える。
- **仕様を唯一の正に。** 実装中に判断が必要になったら、口頭でなく `design.md` / `requirements.md` を更新してから進める。
- **コマンド名はバージョン依存。** `/help` で実際に入っているコマンドを確認する。

## 関連ドキュメント

- [grill-me.md](grill-me.md)
- [cc-sdd.md](cc-sdd.md)
- [claude-code.md](claude-code.md)
- [../CLAUDE.md](../CLAUDE.md)
