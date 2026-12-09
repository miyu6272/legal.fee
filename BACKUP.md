# legal.fee のバックアップ

## GitHub に保存する

修正は作業ブランチで行い、確認後にコミットして GitHub に push します。重要な変更の前は、変更元コミットを日付付きの `backup/` ブランチとして GitHub に残します。Codex への作業指示は `AGENTS.md` にあります。

作成済みの変更前の復元ポイントは `backup/before-backup-setup-2026-12-09` です。

## PC の指定フォルダーに保存する

1. Windows または Mac の PC で Codex デスクトップアプリを開き、同じアカウントでサインインします。Git をインストールしておきます。Windows は Git for Windows に含まれる Git Bash を使います。
2. PC 上にリポジトリを取得します。Windows は Git Bash、Mac はターミナルを開き、次を実行します。コマンドを実行したフォルダーに `legal.fee` が作成されます。

   ```bash
   git clone --branch codex/backup-workflow https://github.com/miyu6272/legal.fee.git
   cd legal.fee
   ```

3. Codex アプリで「プロジェクトを追加」または「フォルダーを開く」操作から、この `legal.fee` フォルダーを選びます。実行先の選択が表示されたら「Local（ローカル）」を選んで新しいスレッドを開始します。Cloud のスレッドから引き継ぐ場合は、リポジトリ名と作業ブランチ名を新しいスレッドに伝えます。メニュー名はアプリのバージョンによって異なります。
4. Codex Local に「`scripts/backup.sh` を実行して、バックアップを［実際のフォルダーのパス］に保存して」と依頼するか、PC のターミナルで次を実行します。引用符の中を希望する場所に置き換えます。

   ```bash
   bash scripts/backup.sh "/希望するフォルダーのパス"
   ```

   Windows の Git Bash では `"/c/Users/ユーザー名/Documents/legal-fee-backups"`、Mac では `"/Users/ユーザー名/Documents/legal-fee-backups"` の形式を使えます。

実行するたびに指定フォルダーへ `legal-fee_日付_時刻Z_識別子.bundle` が作られます。日付と時刻は UTC です。GitHub に push 済みのブランチ・タグとその履歴を含みます。編集中のファイルを含めるには、作業ブランチにコミットして push してから実行します。非公開リポジトリなら、PC の Git で GitHub の認証を済ませます。

## 毎週自動で保存する

手動実行が成功したら、PC のスケジューラーに同じコマンドを登録できます。スクリプトと保存先には絶対パスを使います。

- **Windows**　「タスク スケジューラ」で「基本タスクの作成」を選び、「毎週」と希望時刻を設定します。「プログラムの開始」で、プログラムに Git for Windows の `bash.exe`（通常は `C:\Program Files\Git\bin\bash.exe`）を指定します。「引数の追加」には `"/c/実際の場所/legal.fee/scripts/backup.sh" "/c/実際の保存先"` を入れます。登録後に「実行」を選び、ファイルが増えることを確認します。
- **Mac**　ターミナルで `crontab -e` を開き、次の1行を追加します。この例は毎週月曜の朝9時に実行します。

  ```cron
  0 9 * * 1 /bin/bash "/実際の場所/legal.fee/scripts/backup.sh" "/実際の保存先" >> "/実際の場所/legal-fee-backup.log" 2>&1
  ```

実行時刻に PC が起動していて、GitHub と保存先にアクセスできる必要があります。バックアップは実行ごとに増え、自動削除は行いません。

## 復元を確認する

保存先にある実際の bundle のパスを指定して、新しいフォルダーに展開します。最後のコマンドでバックアップに入っていたブランチが確認できます。

```bash
git clone "/保存先/実際のファイル名.bundle" legal-fee-restored
git -C legal-fee-restored branch -a
```

復元ポイントの内容で作業する場合は、復元したフォルダー内で新しい作業ブランチを作ります。

```bash
git -C legal-fee-restored switch -c restore/legal-fee origin/backup/before-backup-setup-2026-12-09
```
