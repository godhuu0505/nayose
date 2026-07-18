# ADR-0003: CodeQL は advanced setup を採用し、ワークフローを堅牢化する

- ステータス: Accepted
- 日付: 2026-07-18
- 関連: [ADR-0002](0002-codeql-default-setup.md)（本 ADR が置き換える）/
  [ADR-0001](0001-development-harness.md) / [SECURITY.md](../../SECURITY.md)

## コンテキスト

ADR-0002 では CodeQL を GitHub の **default setup** に一本化し、ワークフローを持たない方針とした。
その後、実際のリポジトリ設定では **advanced setup** が選択され、GitHub UI が生成した
`.github/workflows/codeql.yml` が main に直接コミットされた（`42bd415`）。

実態を確認した結果、advanced setup には ADR-0002 の想定になかった利点があった:

- **`actions` 言語の解析**が対象に含まれる。これは**ワークフロー自身**を CodeQL が解析し、
  権限過多・設定ミス・危険な式展開などを検出する。CI/CD をリポジトリ内で管理している本プロジェクトでは、
  これ自体が守るべき攻撃面であり、価値が高い。
- ADR-0002 が「コストとして受け入れる」としていた**「CodeQL の設定がリポジトリのコードから見えなくなる」
  という欠点が、そもそも発生しない**。設定がワークフローとして版管理され、レビュー可能になる。

一方、GitHub のテンプレートをそのまま採用すると、本プロジェクトの既存方針と食い違う点があった:

- Action が**タグ参照**（`actions/checkout@v4`、`github/codeql-action/init@v4`）。
  他の 2 ワークフローは**全て SHA 固定**であり、タグ差し替え攻撃への耐性が揃わない。
- `checkout` がテンプレート既定の `v4` で、他ワークフローの v7.0.0 系と版が揃わない。
- `swift` 用の runner 分岐と `manual` build 用のステップが含まれるが、
  解析対象は `python` / `actions` の 2 つで**いずれも `build-mode: none`** のため、到達しない死コード。
- 101 行中 44 行がテンプレートの説明コメント。

## 決定

**advanced setup を採用する**（ADR-0002 の「default setup へ一本化」を破棄）。
その上で、テンプレートを本プロジェクトの方針に合わせて堅牢化する:

1. **全 Action を SHA 固定**する。
   - `actions/checkout@9c091bb2…` （他ワークフローと同一の v7.0.0）
   - `github/codeql-action/{init,analyze}@eec0bff2…` （v4 タグが指す実 SHA）
   - 以後の更新は Dependabot（`github-actions` グループ）が担う。
2. **解析対象は `python` と `actions` の 2 つ**を維持する。
3. **死コードを削除**する（`swift` runner 分岐、`manual` build ステップ）。
4. **`concurrency`** を追加し、同一 ref の古い実行を打ち切る（`ci.yml` と同じ作法）。
5. トップレベルを `permissions: contents: read` とし、必要な昇格はジョブ側でのみ行う。

**default setup は有効化しない。** 両者は併用できず、default を有効にすると
advanced のワークフロー実行は衝突してエラーになる。

## 帰結

**良くなること**

- ワークフロー自身（`actions`）が CodeQL の解析対象になり、CI/CD の設定ミスを検出できる。
- 3 本のワークフローすべてで「SHA 固定・最小権限・concurrency」が揃い、方針が一貫する。
- CodeQL の設定がコードとして版管理され、レビューと ADR による追跡が可能になる。

**コストとして受け入れること**

- CodeQL のバージョン追従を自分で保守する必要がある（Dependabot に任せるが、PR のマージは必要）。
- default setup に戻す判断をする場合は、**先に本ワークフローを削除してから**設定を有効化する
  （逆順にすると衝突する）。
