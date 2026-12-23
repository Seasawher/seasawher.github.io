# Seasawher のプロフィール

[GitHub プロフィール](https://github.com/Seasawher/Seasawher) の内容を Lean と Verso で静的なページにしています。

## ローカルで確認する

プロジェクトのルートで次のコマンドを順に実行します。

````sh
lake exe generate-site
lake exe verso-serve
````

Verso の内蔵サーバーが表示する URL（通常は <http://127.0.0.1:8000/>）を開きます。
[verso-serve.toml](verso-serve.toml) で配信先を生成済みの `_site/` に設定しています。

編集後は別のターミナルで `lake exe generate-site` を再実行し、ブラウザーを再読み込みします。
サーバーを停止するには Ctrl+C を押します。

## 編集するファイル

- [Profile.lean](Profile.lean) に Verso の `#doc (Page)` で本文を書きます。
- [Main.lean](Main.lean) で HTML テンプレートとサイトの構成を定義します。
- [assets/](assets/) に発表資料の PDF と [スタイルシート](assets/profile.css) を置きます。
