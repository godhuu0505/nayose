# ADR-0001: 開発ハーネス（CI/CD・Lint・テスト・セキュリティ検査）の導入

- ステータス: Accepted（**CodeQL に関する決定は [ADR-0002](0002-codeql-default-setup.md) が置き換え**)
- 日付: 2026-07-18
- 関連: [技術設計書](../vendorguard-design.md)（§6 リポジトリ構成 / §11 セキュリティ）/
  [実行計画書](../vendorguard-execution-plan.md)（§7 提出チェックリスト）/
  参考実装: [godhuu0505/sanba](https://github.com/godhuu0505/sanba)

## コンテキスト

nayose は本 ADR の時点でドキュメントのみのリポジトリで、コード・CI・`.gitignore` のいずれも
存在しなかった。一方で VendorGuard は次の制約下で 15 日・個人で作る:

- **提出物は公開 GitHub リポジトリ**で、審査員が直接読む（8/3〜8/16 の書類選考）。
- 提出チェックリスト（実行計画書 §7）に **「シークレット・認証情報がリポジトリに含まれていない
  （gitleaks 等で確認）」が足切り条件**として明記されている。
- 実装は **Python（Snowpark）** であることが README で明確である必要がある。
- 審査語彙に **production-ready** が含まれ、運用への現実感が加点対象になる。

`.gitignore` が無い状態は、`.env` や Snowflake の秘密鍵・`connections.toml` を誤コミットする
経路が開いたままであり、**足切り条件に直結する穴**だった。

同一オーナーの [sanba](https://github.com/godhuu0505/sanba)（Python / 公開 / DevOps 重視）に
実運用済みのハーネスが揃っているため、これを参照実装として取り込む。

## 決定

sanba の構成を**そのまま複製せず、VendorGuard の実行形態（Snowflake 内で動く。コンテナも
IaC も持たない）と 15 日・個人という制約に合わせて取捨選択**する。

### 採用するもの

| 領域 | 採用内容 | 採用理由 |
|---|---|---|
| シークレット防御 | `.gitignore` / `.env.example` / `.gitleaks.toml` + CI の gitleaks（作業ツリー **と git 履歴**の両方） | 提出の足切り条件に直結。最優先 |
| Python ツールチェーン | **uv** + **ruff**(lint/format) + **mypy**(型) + **pytest** | sanba で実績のある構成。Snowpark と同じ Python |
| CI | `ci.yml`（lint → format → typecheck → test）+ Markdown 相対リンク検査 | 壊れたリンクは審査員の第一印象を落とす |
| セキュリティ CI | `security.yml`（gitleaks / pip-audit）、`codeql.yml`（python） | production-ready の可視的な裏づけ |
| 依存更新 | `dependabot.yml`（uv / github-actions） | 低コストで維持できる |
| Actions の堅牢化 | **全 Action を SHA でピン留め**、`permissions` 最小権限、`concurrency` で古い実行を打ち切り | タグ差し替え攻撃の回避。sanba の作法を踏襲 |
| タスクランナー | `justfile`（setup / verify / sf / docs のグループ分け） | 「Quickstart が再現できる」という提出要件に効く |
| ドキュメント | `docs/adr/`（本 ADR を含む） | 技術設計書 §6 が既に `docs/adr/` を計画済み |
| セキュリティ方針 | `SECURITY.md` | 安全設計（証拠ゲート）を対外的に説明する場 |

**Python は 3.11 に固定する。** Snowpark 本体は 3.10〜3.13 に対応するが、**Snowpark pandas は
3.10/3.11 のみ**であり、Streamlit in Snowflake のランタイムも追随が遅い。共通集合の上端である
3.11 を選ぶ（day-1 検証で実環境のランタイム版を確認して確定する。技術設計書 §9）。

### 採用しないもの（意図的に見送る）

| 見送るもの | 理由 |
|---|---|
| Docker / docker-compose / Trivy イメージスキャン | **VendorGuard は Snowflake 内で動く**。コンテナを持たないため対象が存在しない |
| Terraform / Cloud Run デプロイ | インフラは Snowflake アカウントそのもの。IaC の対象が無い |
| npm / Next.js / Playwright 系 | UI は **Streamlit in Snowflake**。フロントエンドのビルド対象が無い |
| Four Keys / DORA 計測 | 15 日・個人の開発では計測する母数が無く、運用コストだけが残る |
| `check-no-comments`（コメント禁止ポリシー） | sanba 固有の規律。nayose には既存の規約が無く、押し付ける根拠が無い |
| OpenSSF Scorecard | 設定コストに対し、短期のハッカソン提出では得点への寄与が薄い |
| CONTRIBUTING / CODE_OF_CONDUCT / SUPPORT | 個人参加で外部コントリビュータを受け入れない前提 |

### ライセンス

**MIT を採用する**（[LICENSE](../../LICENSE)、`Copyright (c) 2026 godhuu0505`）。
公開リポジトリにライセンスが無い状態は既定で全権利留保となり、審査員が読む前提では不都合が出る。
sanba と揃えることで、同一オーナーの公開リポジトリ間で条件が一貫する。
ハッカソン規約 7.2 条（永続プロモーションライセンス）とも矛盾しない。

## 帰結

**良くなること**

- シークレット誤コミットの経路が塞がり、足切りリスクが構造的に下がる。
- `just verify` 一発で CI と同じ検証がローカルで回り、push 前に壊れを検出できる。
- 公開リポジトリに CI バッジ相当の実績（lint/型/テスト/CodeQL/gitleaks が緑）が並び、
  「production-ready」という審査語彙に対する具体的な裏づけになる。

**コストとして受け入れること**

- パイプライン各段（normalize / blocking / scoring / …）はまだ存在せず、テストはスモークのみ。
  ハーネスが先、実装が後という順序になる。各段の実装とテストは、スペック駆動開発のゲートを
  通してから追加する。
- CI が Python 3.11 に固定されるため、day-1 検証で Snowflake 側のランタイムが異なると判明した
  場合は `pyproject.toml` と各ワークフローの版を揃えて変更する必要がある。
