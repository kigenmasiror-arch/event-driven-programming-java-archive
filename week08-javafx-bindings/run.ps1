param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("ListenerDemo", "UnidirectionalDemo", "BidirectionalDemo", "ReactiveFormApp")]
    [string]$App
)

$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$FxLib = Join-Path $Root "..\week06-javafx\javafx-sdk-21.0.6\lib"
$Src = Join-Path $Root "src"
$Out = Join-Path $Root "out"

New-Item -ItemType Directory -Force -Path $Out | Out-Null

$files = Get-ChildItem -Path (Join-Path $Src "com\example") -Filter *.java | ForEach-Object { $_.FullName }
javac --module-path $FxLib --add-modules javafx.controls,javafx.fxml -d $Out @files
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

java --module-path $FxLib --add-modules javafx.controls,javafx.fxml -cp $Out "com.example.$App"
