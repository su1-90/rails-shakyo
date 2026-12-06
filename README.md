# rails-shakyo

---
1. VS Codeで練習用フォルダを開く

ターミナルで次を実行します。

bash
```
code ~/rails-shakyo
```

VS Codeが rails-shakyo フォルダを開いた状態で起動します。code コマンドが使えない場合は、VS Codeのメニュー「ファイル」→「フォルダーを開く」から rails-shakyo を選んでください。

一度開いておけば、明日からはVS Codeの「最近使ったもの」から開けます。

---
2. フォルダとファイルを作る

VS Codeの左側（エクスプローラー）で、新しいファイルのアイコンをクリックし、名前の欄に次のように入力します。

```
message_send/day01_routes.rb
```

/ を含めて入力すると、message_send フォルダとその中のファイルが一度に作られます。

---
3. 写経して保存する

コードを打ち込んだら、Command + S で保存します。

---
4. コミットとpush

ターミナルで次を実行します。

bash
```
shakyo "day01 routes"
```

どのフォルダにいても、shakyo が自動で rails-shakyo に移動してから実行してくれます。最後にGitHubの rails-shakyo を開き、message_send/day01_routes.rb が表示されていれば完了です。
