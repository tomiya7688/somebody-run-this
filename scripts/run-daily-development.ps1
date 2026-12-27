param([switch]$Check)

$ErrorActionPreference = 'Stop'
$project = Split-Path -Parent $PSScriptRoot
$codex = Get-Command codex -ErrorAction Stop
$prompt = @'
プロジェクトの開発を継続する。AGENTS.md と共通運用手順を読み、開始・完了 lifecycle を実行する。git worktree list、dirty 状態、fetch 後の origin/main、GitHub Issue・open PR・CI を確認する。既存の未コミット変更を保護して main と安全に同期する。優先度と依存関係から次の単位を選び、設計・実装・整形・関連テスト・自己レビュー・指定レビューを行う。プロジェクト指定の手順に従い今回の変更を commit、push し、PR を作成または更新する。CI、レビュー、競合、必須承認を確認し、条件を満たしたら main にマージして同期を確認する。条件を満たせない場合は理由を記録する。他者の変更や秘密・私的データを含めない。結果と残件を日本語で報告する。
'@
if ($Check) {
    Write-Output "CLI=$($codex.Source) model=gpt-6-luna project=$project"
    exit 0
}
$prompt | & $codex.Source exec --model gpt-6-luna --cd $project -
exit $LASTEXITCODE
