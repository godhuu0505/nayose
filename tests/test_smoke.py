"""ハーネスが実際に動いていることを確認するスモークテスト。

パイプライン各段のテストは、対応する実装が仕様のゲートを通ってから追加する。
"""

import vendorguard


def test_package_imports() -> None:
    assert vendorguard.__version__


def test_version_is_semver_like() -> None:
    parts = vendorguard.__version__.split(".")
    assert len(parts) == 3
    assert all(p.isdigit() for p in parts)
