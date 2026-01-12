# Gitのインストール確認スクリプト

Write-Host "Gitのインストールを確認しています..." -ForegroundColor Green
Write-Host ""

# Gitがインストールされているか確認
try {
    $gitVersion = git --version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Gitが正常にインストールされています！" -ForegroundColor Green
        Write-Host "  バージョン: $gitVersion" -ForegroundColor Cyan
        Write-Host ""
        
        # Gitの設定確認
        Write-Host "Gitの設定を確認しています..." -ForegroundColor Yellow
        $userName = git config --global user.name 2>&1
        $userEmail = git config --global user.email 2>&1
        
        if ($userName -and $userName -notmatch "error") {
            Write-Host "  ユーザー名: $userName" -ForegroundColor Cyan
        } else {
            Write-Host "  ⚠ ユーザー名が設定されていません" -ForegroundColor Yellow
        }
        
        if ($userEmail -and $userEmail -notmatch "error") {
            Write-Host "  メールアドレス: $userEmail" -ForegroundColor Cyan
        } else {
            Write-Host "  ⚠ メールアドレスが設定されていません" -ForegroundColor Yellow
        }
        
        Write-Host ""
        Write-Host "次のステップ:" -ForegroundColor Green
        Write-Host "  1. Gitの設定（初回のみ）:" -ForegroundColor Yellow
        Write-Host "     git config --global user.name `"Your Name`"" -ForegroundColor Cyan
        Write-Host "     git config --global user.email `"your.email@example.com`"" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "  2. リポジトリのセットアップ:" -ForegroundColor Yellow
        Write-Host "     .\setup_git.ps1" -ForegroundColor Cyan
        
    } else {
        throw "Gitが見つかりません"
    }
} catch {
    Write-Host "✗ Gitがインストールされていないか、PATHに追加されていません" -ForegroundColor Red
    Write-Host ""
    Write-Host "次のステップ:" -ForegroundColor Yellow
    Write-Host "  1. Git for Windows/x64 Setup をダウンロード:" -ForegroundColor Cyan
    Write-Host "     https://git-scm.com/download/win" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  2. インストール時に「Add Git to PATH」を選択してください" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "  3. PowerShellを再起動してから、このスクリプトを再実行してください" -ForegroundColor Yellow
}
