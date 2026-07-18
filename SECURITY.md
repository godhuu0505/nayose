# セキュリティポリシー — VendorGuard / nayose

VendorGuard は請求書・ベンダーマスタという**金銭に直結するデータ**を扱い、
かつ**攻撃者が作成した文書（請求書）を入力に取る**性質上、セキュリティを最優先で扱います。

## 脆弱性の報告

**脆弱性は公開 Issue に書かないでください。** 次のいずれかで非公開に報告してください。

- GitHub の **[Security Advisories](https://github.com/godhuu0505/nayose/security/advisories/new)**（推奨。"Report a vulnerability"）
- それが使えない場合は、[@godhuu0505](https://github.com/godhuu0505)（GitHub プロフィールより）へ直接連絡。

報告には、再現手順・影響範囲・想定される深刻度を含めてください。

## このプロジェクトのセキュリティ対策

### CI による自動検査

- **gitleaks**: シークレット混入検査（作業ツリー + git 履歴）。[`.github/workflows/security.yml`](.github/workflows/security.yml)
- **pip-audit**: 依存パッケージの既知脆弱性検査。同上
- **CodeQL**: 静的解析（advanced setup）。**`python` に加え `actions`（ワークフロー自身）も解析対象**。
  [`.github/workflows/codeql.yml`](.github/workflows/codeql.yml) → [ADR-0003](docs/adr/0003-codeql-advanced-hardened.md)
- **Dependabot**: 依存と GitHub Actions の週次更新。[`.github/dependabot.yml`](.github/dependabot.yml)
- GitHub Actions は**すべて SHA でピン留め**（タグ差し替え攻撃の回避）、`permissions` は最小権限。

### シークレット管理

- 接続情報は `~/.snowflake/connections.toml`（CoCo/Snowflake CLI 共有）に置き、リポジトリには置かない。
- `.env` は [`.gitignore`](.gitignore) 済み。配布用テンプレートは [`.env.example`](.env.example)（全て空値/プレースホルダ）。
- Slack Webhook URL は Snowflake の **SECRET オブジェクト**に格納し、**ログに出力しない**。

### アプリケーションの安全設計

詳細は[技術設計書](docs/vendorguard-design.md) §0.1・§11 を参照。要点:

- **証拠ゲート型クリア**: 支払通過（pass）は決定的証拠（法人番号一致 かつ 口座一致）がある時のみ。
  LLM は「疑いを上げる」ことはできるが「晴らす」ことはできない。
  → **請求書経由のプロンプトインジェクション（OWASP LLM01）を構造的に無害化**する。
- **決定と作用の分離**: LLM 出力は提案に留め、hold/merge は決定的ポリシー層が決める。
- **最小権限**: `ACCOUNTADMIN` はセットアップのみ。実行は `VENDORGUARD_APP` ロール。
- **機密データ保護**: `bank_account` 等に動的データマスキング、Object Tagging で機密列にタグ。
- **egress 制限**: Network Rule を Slack ホストのみに限定（confused deputy 回避）。
- **可逆性**: マージは物理削除せず unmerge 可能。全操作に証跡。

## 対象外

- マルチテナント分離（将来 Row Access Policy で対応予定）。
- 本リポジトリはハッカソン提出用の実装であり、本番運用の保証はありません。
