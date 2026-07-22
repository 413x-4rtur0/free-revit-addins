param(
    [string]$RevitYear = "2027"
)

Write-Host "=== Free Revit Add-ins Installer ===" -ForegroundColor Cyan
Write-Host "Target Revit: $RevitYear" -ForegroundColor Cyan
Write-Host ""

# 1. pyRevit
Write-Host "[1/6] pyRevit..." -ForegroundColor Yellow
if (-not (Test-Path "$env:APPDATA\Autodesk\Revit\Addins\$RevitYear\pyRevit.addin")) {
    pip install pyrevit
    pyrevit install $RevitYear
    Write-Host "  -> pyRevit installed" -ForegroundColor Green
} else {
    Write-Host "  -> pyRevit already installed" -ForegroundColor Green
}

# 2. RevitLookup
Write-Host "[2/6] RevitLookup..." -ForegroundColor Yellow
$lookupMsi = "RevitLookup-$RevitYear.0.3-SingleUser.msi"
if (-not (Test-Path "$env:APPDATA\Autodesk\Revit\Addins\$RevitYear\RevitLookup.addin")) {
    if (Test-Path ".\tools\$lookupMsi") {
        Start-Process msiexec -ArgumentList "/i", ".\tools\$lookupMsi", "/quiet", "/norestart" -Wait
        Write-Host "  -> RevitLookup installed" -ForegroundColor Green
    } else {
        Write-Host "  -> Download MSI first from GitHub releases" -ForegroundColor Red
    }
} else {
    Write-Host "  -> RevitLookup already installed" -ForegroundColor Green
}

# 3. IfcOpenShell
Write-Host "[3/6] IfcOpenShell..." -ForegroundColor Yellow
pip install ifcopenshell
Write-Host "  -> IfcOpenShell installed" -ForegroundColor Green

# 4. Speckle Python SDK
Write-Host "[4/6] Speckle Python SDK..." -ForegroundColor Yellow
pip install specklepy
Write-Host "  -> specklepy installed (Revit connector requires Speckle Manager)" -ForegroundColor Green

# 5. BIMcollab BCF Manager
Write-Host "[5/6] BIMcollab BCF Manager..." -ForegroundColor Yellow
$bcfUrl = "https://bimcollab.com/download/BCFM/WIN/RVT$RevitYear"
Write-Host "  -> Download from: $bcfUrl" -ForegroundColor Yellow
Write-Host "  -> Manual install required (free account needed)" -ForegroundColor Yellow

# 6. BIMcollab ZOOM
Write-Host "[6/6] BIMcollab ZOOM..." -ForegroundColor Yellow
$zoomUrl = "https://bimcollab.com/download/ZOOM/WIN"
Write-Host "  -> Download from: $zoomUrl" -ForegroundColor Yellow
Write-Host "  -> Manual install required" -ForegroundColor Yellow

Write-Host ""
Write-Host "=== Done! ===" -ForegroundColor Cyan
Write-Host "See docs/ folder for details on each add-in." -ForegroundColor Cyan
