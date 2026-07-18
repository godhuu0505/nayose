# ADR-0002: CodeQL を Default setup に寄せ、advanced ワークフローを廃止する

- ステータス: **Superseded by [ADR-0003](0003-codeql-advanced-hardened.md)**（CodeQL は advanced setup を採用することになった。
  ただし本 ADR の dependabot.yml / gitleaks / pip-audit に関する評価は引き続き有効）
- 日付: 2026-07-18
- 関連: [ADR-0001](0001-development-harness.md)（本 ADR は ADR-0001 の CodeQL に関する決定を置き換える）/
  [ADR-0003](0003-codeql-advanced-hardened.md) / [SECURITY.md](../../SECURITY.md)

## コンテキスト

ADR-0001 では CodeQL を advanced setup（`.github/workflows/codeql.yml`）として導入した。
その後、リポジトリ設定側で有効化できるセキュリティ機能を一通り有効化する方針となり、
GitHub 設定と CI ワークフローの役割の重複を整理する必要が生じた。

GitHub のセキュリティ機能と CI ワークフローは、重複しているようで**役割が異なる**:

- **GitHub 設定 = 検知・通知**（事後。Dependabot alerts、Secret scanning など）
- **CI ワークフロー = ゲート**（事前。CI を落としてマージを止める）

この観点で各項目を評価した結果、CodeQL だけは**両立できない**ことが決定的だった。
GitHub の Code scanning は Default setup と Advanced setup のどちらか一方しか使えず、
**Default setup を有効にすると advanced のワークフロー実行は衝突してエラーになる**。

その他の項目の評価:

| 項目 | 判断 | 理由 |
|---|---|---|
| `dependabot.yml` | **維持（設定では代替不能）** | 設定トグルの Dependabot security updates は「脆弱性のある依存」だけを対象とする。ファイルが担う **version updates**（脆弱性と無関係な追従）は**トグルでは有効化できない** |
| gitleaks | **維持** | GitHub Secret scanning は提携プロバイダの既知トークン形式が対象。gitleaks は汎用パターン + 自前 `.gitleaks.toml` で対象が異なる。加えて提出チェックリストが名指しで「gitleaks 等で確認」と要求している |
| pip-audit | **維持** | 情報源は Dependabot alerts とほぼ同じだが、alerts が**通知どまり**なのに対し pip-audit は**CI を落とす**。ゲートとしての役割が残る |

## 決定

**CodeQL は GitHub の Code scanning default setup に一本化し、`.github/workflows/codeql.yml` を削除する。**

- 対象言語は Python のみで、クエリセットも既定で十分。advanced で制御したい要件（独自クエリ、
  複数言語、スキャン対象の絞り込み）が現時点で存在しない。
- Default setup は GitHub 側が CodeQL のバージョン追従を自動で行うため、
  ワークフローの SHA ピン留めを自分で保守する必要がなくなる。

**適用順序**: 先に `codeql.yml` を削除し、その後に設定で Default setup を有効化する。
逆順にすると、削除までの間 advanced の実行が衝突してエラーになる。

`dependabot.yml` は **現状維持**（uv / github-actions の両方を週次)。スプリント中の更新 PR は
ノイズになりうるが、Actions の SHA 鮮度を保つ価値を優先する。

## 帰結

**良くなること**

- CodeQL の保守（Action の SHA 更新、CodeQL バージョン追従）が不要になる。
- 設定と CI の責務が「検知は GitHub、ゲートは CI」で整理され、重複の説明が不要になる。

**コストとして受け入れること**

- CodeQL の設定がリポジトリのコードから見えなくなる（GitHub 設定画面が唯一の正になる）。
  そのため本 ADR と [SECURITY.md](../../SECURITY.md) に「default setup を使う」ことを明記して補う。
- 独自クエリや複数言語が必要になった時点で、advanced へ戻す判断が再度必要になる。
  その場合は Default setup を無効化してからワークフローを復活させる（順序を誤ると衝突する）。
