# grill-me

「作り始める前に、AI に**尋問**してもらう」ための Agent Skill。ざっくりしたアイデアを渡すと、エージェントが**執拗な面接官**となり、意図・制約・前提・却下した代替案が出そろうまで質問を浴びせてきます。

- 元ネタ（バズった originator, Matt Pocock）: https://www.aihero.dev/skills-grill-me
- 実装（Claude Code / Cursor / Codex 等に対応）: https://github.com/satya-janghu/agent-skills/tree/main/skills/grill-me

## 解決する問題

> AI コーディングで最も高くつく失敗は「バグ」ではない。**間違ったものを、うまく作ってしまう**ことだ。

2文で機能を説明 → エージェントが頷いて300行書く → diff を見て初めて「思ってたのと違う」と気づく。grill-me はこの「早すぎる着手」を潰します。多くのアシスタントは質問が少なすぎ、すぐ「もう始められます」と言いがち。grill-me はその逆を強制します。

## インストール

```bash
# satya-janghu 版（open agent-skills 形式・多エージェント対応）
npx skills@latest add satya-janghu/agent-skills/skills/grill-me

# Matt Pocock 版（グローバル導入）
npx skills add mattpocock/skills --skill=grill-me -y -g
```

手動配置する場合の置き場所:

| 対象 | パス |
| --- | --- |
| Claude Code（プロジェクト） | `<repo>/.claude/skills/grill-me/SKILL.md` |
| Claude Code（グローバル） | `~/.claude/skills/grill-me/SKILL.md` |
| Cursor | `<repo>/.cursor/skills/grill-me/SKILL.md` |

## 使い方

Claude Code のセッション内で、対象を添えて呼び出します。

```
/grill-me 名寄せの一致判定ルールを設計したい
```

自然文でも起動します：「grill me on …」「interview me about …」「pressure-test this …」。

## 進め方の特徴

- **一問一答＋推奨回答つき** — 白紙で聞かず、たたき台の推奨案を添えて反応を引き出す。
- **深掘り優先（depth-first）** — 一つの論点を掘り切ってから横に移る。
- **曖昧さ・矛盾にはツッコむ** — 「OK」で流させない。半端な答えには strawman を提示して詰める。
- **既にコードにある答えは自分で調べる** — 分かることは聞かず、コードを読んで補完。
- **隠れた分析レンズ** — 第一原理・pre-mortem・steelman・five-whys などの観点で角度を変える。
- **終了条件** — 「次の具体的アクションが取れる状態」になったら終わる。

## 出力

satya-janghu 版はセッションの結論を **`<cwd>/.grill/<slug>.md`** に記録します。含まれる項目:

- Intent（意図）
- Constraints（制約）
- Key Decisions（決定事項）
- Surfaced Assumptions（炙り出した前提）
- Open Questions（未決）
- Out-of-Scope（対象外）

この `.grill/<slug>.md` が、次段 [cc-sdd](cc-sdd.md) の `/kiro-spec-requirements` へ渡す**上質な入力**になります。

## 使うときの心得

- **設計を丸投げしない。** grill-me は考えを引き出す道具であって、代わりに考えてくれる魔法ではない。
- 質問に「OK」で即答せず、**自分の頭で判断してから**答える。議論をどこへ進めるかはヒトが主導する。
- 派生スキル `/grill-with-docs` は、既存コードベースに実装計画を合わせ込む用途に向く（コード寄りの場面で推奨）。

## nayose での使いどころ

名寄せは「どこまでを同一人物とみなすか」の判断基準がすべて。実装前に `/grill-me` で

- 一致 / 不一致 / 保留の境界
- 表記ゆれ（全角半角・旧字体・略称）の扱い
- 誤統合と取りこぼしのどちらを許容するか

といった論点を炙り出しておくと、後段の仕様と実装が一気に安定します。次段への繋ぎは [workflow.md](workflow.md) を参照。
