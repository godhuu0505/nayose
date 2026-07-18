# VendorGuard task runner — ローカル作業の単一入口。
# Install: `uv tool install rust-just`（または brew / cargo / mise）
# https://github.com/casey/just
#
# レシピはグループごとに分類している。`just --list` でグループ別に並ぶ。
#   setup  … 環境構築（依存インストール・.env 生成）
#   verify … 検証（lint / typecheck / test / secret scan）
#   sf     … Snowflake 操作（CoCo CLI・SQL 適用）
#   docs   … ドキュメント（ADR 索引・リンク検査）
set shell := ["bash", "-cu"]

env_file := ".env"

# List available recipes
default:
    @just --list

# ───────────────────────────── 環境構築 (setup) ─────────────────────────────

# 初回ローカル環境構築: .env を用意し依存をインストールする（冪等）
[group('setup')]
setup: _env
    uv python install 3.11
    uv sync --all-extras --dev
    @echo ">> セットアップ完了。'just verify' で検証、'just sf' で CoCo を起動。"

# .env が無ければ .env.example から作成する（既存の秘密情報は上書きしない）
_env:
    @if [ -f {{env_file}} ]; then echo ">> {{env_file}} は用意済み (上書きしません)"; else cp .env.example {{env_file}} && echo ">> {{env_file}} を .env.example から作成しました。Snowflake の接続情報を設定してください"; fi

# ───────────────────────────── 検証 (verify) ─────────────────────────────

# CI と同じ検証を一括実行（push 前にこれを通す）
[group('verify')]
verify: lint typecheck test secrets
    @echo ">> すべての検証を通過しました。"

# Lint（ruff）
[group('verify')]
lint:
    uv run ruff check .
    uv run ruff format --check .

# 自動修正（lint の指摘とフォーマットを可能な範囲で直す）
[group('verify')]
fix:
    uv run ruff check --fix .
    uv run ruff format .

# 型検査（mypy）
[group('verify')]
typecheck:
    uv run mypy src

# テスト（pytest）
[group('verify')]
test:
    uv run pytest

# シークレット混入検査（提出チェックリスト §7 の必須項目）
[group('verify')]
secrets:
    @command -v gitleaks >/dev/null 2>&1 || { echo "gitleaks 未インストール: brew install gitleaks"; exit 1; }
    gitleaks detect --no-git --source . --config .gitleaks.toml --redact --verbose

# ───────────────────────────── Snowflake (sf) ─────────────────────────────

# CoCo CLI を起動（初回は Snowflake 接続ウィザード）
[group('sf')]
sf:
    cortex

# CoCo の接続状態を確認
[group('sf')]
sf-status:
    cortex --version
    @echo ">> セッション内で /status を実行して接続先を確認してください。"

# DDL を適用（sql/ 配下を番号順に実行）
[group('sf')]
sf-apply:
    @for f in sql/*.sql; do echo ">> applying $f"; snow sql -f "$f"; done

# ───────────────────────────── ドキュメント (docs) ─────────────────────────

# Markdown の相対リンク切れを検査（CI と同じ検査）
[group('docs')]
docs-check:
    @set -euo pipefail; \
    fail=0; \
    while IFS= read -r -d '' md; do \
      dir=$(dirname "$md"); \
      for link in $(grep -oE '\]\([^)#][^)]*\)' "$md" 2>/dev/null | sed -E 's/^\]\(//; s/\)$//; s/#.*$//' | grep -vE '^(https?:|mailto:)' || true); do \
        [ -z "$link" ] && continue; \
        if [ ! -e "$dir/$link" ]; then echo "BROKEN: $md -> $link"; fail=1; fi; \
      done; \
    done < <(find . -name '*.md' -not -path './.git/*' -print0); \
    if [ "$fail" -ne 0 ]; then exit 1; fi; \
    echo ">> すべての相対リンクが解決できました。"
