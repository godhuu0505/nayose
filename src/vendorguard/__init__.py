"""VendorGuard — 多言語ベンダー名寄せ + なりすまし請求検知。

パイプライン各段（normalize / blocking / scoring / adjudicate / cluster / screen / eval）は
技術設計書 §2・§6 に沿って、スペック駆動開発のゲートを通してから追加する。
本モジュールは現時点ではパッケージの入口とバージョンのみを提供する。
"""

__version__ = "0.1.0"

__all__ = ["__version__"]
