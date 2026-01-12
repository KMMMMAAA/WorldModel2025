# Gitリポジトリの初期化とGitHubへの接続スクリプト

Write-Host "Gitリポジトリを初期化しています..." -ForegroundColor Green

# Gitがインストールされているか確認
try {
    $gitVersion = git --version
    Write-Host "Gitが見つかりました: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "エラー: Gitがインストールされていないか、PATHに追加されていません。" -ForegroundColor Red
    Write-Host "Git for Windowsをインストールしてください: https://git-scm.com/download/win" -ForegroundColor Yellow
    exit 1
}

# リポジトリの初期化
Write-Host "`nリポジトリを初期化しています..." -ForegroundColor Green
git init

# すべてのファイルをステージング
Write-Host "`nファイルをステージングしています..." -ForegroundColor Green
git add .

# 初回コミット
Write-Host "`n初回コミットを作成しています..." -ForegroundColor Green
git commit -m "Initial commit: WorldModel2025 Competition 2"

# ブランチ名をmainに設定
Write-Host "`nブランチをmainに設定しています..." -ForegroundColor Green
git branch -M main

# リモートリポジトリを追加
Write-Host "`nリモートリポジトリを追加しています..." -ForegroundColor Green
git remote add origin https://github.com/KMMMMAAA/WorldModel2025.git

# リモートの確認
Write-Host "`nリモートリポジトリの設定を確認しています..." -ForegroundColor Green
git remote -v

Write-Host "`n準備が完了しました！" -ForegroundColor Green
Write-Host "以下のコマンドでGitHubにプッシュできます:" -ForegroundColor Yellow
Write-Host "  git push -u origin main" -ForegroundColor Cyan
