param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("Main", "LayoutDemo", "FXMLApp", "DashboardApp")]
    [string]$App
)

$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$FxLib = Join-Path $Root "javafx-sdk-21.0.6\lib"
$Src = Join-Path $Root "src"
$Out = Join-Path $Root "out"

New-Item -ItemType Directory -Force -Path $Out | Out-Null
Copy-Item (Join-Path $Src "programmaticdemo\login.fxml") (Join-Path $Out "programmaticdemo\login.fxml") -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force -Path (Join-Path $Out "programmaticdemo") | Out-Null
Copy-Item (Join-Path $Src "programmaticdemo\login.fxml") (Join-Path $Out "programmaticdemo\login.fxml") -Force

javac --module-path $FxLib --add-modules javafx.controls,javafx.fxml `
    -d $Out (Get-ChildItem -Path (Join-Path $Src "programmaticdemo") -Filter *.java | ForEach-Object { $_.FullName })

if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

java --module-path $FxLib --add-modules javafx.controls,javafx.fxml `
    -cp $Out "programmaticdemo.$App"
