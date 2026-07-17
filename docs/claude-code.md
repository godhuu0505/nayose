# Claude Code

Anthropic 公式の **エージェント型コーディング CLI**。ターミナル上でコードベースを読み、変更し、テストを実行し、Git 操作までこなします。VS Code / JetBrains 拡張、デスクトップアプリ、Web（claude.ai/code）でも動作します。

nayose では、後述の [cc-sdd](cc-sdd.md) と [grill-me](grill-me.md) を「載せる土台」がこの Claude Code です。

- 公式ドキュメント: https://docs.claude.com/en/docs/claude-code
- リポジトリ: https://github.com/anthropics/claude-code

## インストール

```bash
npm install -g @anthropic-ai/claude-code
```

初回は `claude` で起動し、画面の指示に沿って認証（Claude アカウント / API キー）します。

```bash
cd /path/to/nayose
claude          # 対話セッションを開始
```

## 基本操作

| やりたいこと | 方法 |
| --- | --- |
| 対話を始める | `claude` |
| 1回だけ実行して終わる | `claude -p "READMEを要約して"` |
| セッションを再開 | `claude --continue` / `claude --resume` |
| スラッシュコマンド一覧 | セッション内で `/help` |
| モデル切替 | `/model` |
| 権限モード確認 | `/permissions` |
| プロジェクト初期化 | `/init`（CLAUDE.md を生成） |

## CLAUDE.md（プロジェクトメモリ）

リポジトリ直下の `CLAUDE.md` は、セッション開始時に自動で読み込まれる「エージェントへの常設指示書」です。コーディング規約・アーキテクチャ・やってほしくないこと等を書いておくと、毎回説明しなくて済みます。

- グローバル: `~/.claude/CLAUDE.md`（全プロジェクト共通）
- プロジェクト: `<repo>/CLAUDE.md`（このリポジトリ専用）

nayose のプロジェクトメモリは [../CLAUDE.md](../CLAUDE.md) にあります。

## スキルとスラッシュコマンド

Claude Code は **Agent Skills**（`.claude/skills/<name>/SKILL.md`）と **スラッシュコマンド**（`.claude/commands/<name>.md`）で機能を拡張できます。

- スキル: タスクに応じて自動で読み込まれる手順書。`/skill-name` でも明示的に呼べる。
- コマンド: `/name` で起動する定型プロンプト。

このリポジトリで使う [cc-sdd](cc-sdd.md)（`/kiro-*`）と [grill-me](grill-me.md)（`/grill-me`）は、いずれもこの仕組みの上に載ります。

## MCP（外部ツール連携）

Model Context Protocol サーバーを繋ぐと、GitHub・DB・デザインツール等を Claude Code から直接操作できます。

```bash
claude mcp add <name> -- <command>
claude mcp list
```

## 権限とセーフティ

Claude Code はファイル編集やコマンド実行の前に確認を求めます（権限モードで挙動を調整可能）。破壊的・不可逆な操作や外部公開を伴う操作は、明示的な許可があるまで実行しません。CI や自動化で使う場合は、許可コマンドを `.claude/settings.json` にあらかじめ列挙しておくと確認回数を減らせます。

## nayose での使いどころ

1. `claude` を起動する。
2. まだ要件が曖昧なら [grill-me](grill-me.md) で `/grill-me` して意図を固める。
3. 固まったら [cc-sdd](cc-sdd.md) の `/kiro-spec-*` で仕様に落とす。
4. `/kiro-impl` または通常の依頼でタスク単位に実装させ、レビューして進める。

詳細な連携手順は [workflow.md](workflow.md) を参照。
