# Free Revit Add-ins Collection

A curated collection of **free** add-ins, tools, and extensions for Autodesk Revit — covering BIM workflows from productivity to coordination.

## Table of Contents

| # | Add-in | Category | Description | Status |
|---|--------|----------|-------------|--------|
| 1 | [pyRevit](https://github.com/eirannej/pyRevit) | Productivity | Python script library & UI framework | ✅ Installed |
| 2 | [RevitLookup](https://github.com/lookup-foundation/RevitLookup) | Debugging | Element inspector & API explorer | ✅ Installed |
| 3 | [IfcOpenShell](https://ifcopenshell.org) | IFC | Python library for IFC processing | ✅ Installed |
| 4 | [Speckle](https://speckle.systems) | Collaboration | Open BIM data platform & Python SDK | ✅ SDK installed |
| 5 | [Revit API Samples](https://github.com/ara3d/revit-sample-browser) | Development | SDK samples collection | ✅ Cloned |
| 6 | [BIMcollab BCF Manager](https://www.bimcollab.com) | Coordination | Free BCF issue management | ⬇️ Downloaded |
| 7 | [BIMcollab ZOOM](https://www.bimcollab.com) | Viewing | Free IFC viewer & clash detection | ⬇️ Downloaded |
| 8 | [DiRootsOne](https://diroots.com/revit-plugins/dirootsone/) | Productivity | SheetGen, ParaManager & more | 📋 Manual |
| 9 | [COINS Auto Section Box](https://apps.autodesk.com/RVT/en/Detail/Index?id=appstore.exchange.autodesk.com:coinsauto-sectionbox:en) | Viewing | Section box from selection | 📋 Manual |
| 10 | [Solibri Model Checker](https://www.solibri.com) | Validation | Free model checking | 📋 Planned |

## Installation Guides

Each add-in has its own guide in the [`docs/`](docs/) folder.

## Quick Start

```powershell
git clone https://github.com/413x-4rtur0/free-revit-addins.git
cd free-revit-addins
.\scripts\install-all.ps1
```

## What's Installed

| Add-in | Install Method |
|--------|---------------|
| **pyRevit** | `.addin` file in Revit 2027 Addins folder |
| **RevitLookup** | MSI installer (v2027.0.3) |
| **IfcOpenShell** | `pip install ifcopenshell` (v0.8.5) |
| **Speckle Python SDK** | `pip install specklepy` |
| **Revit API Samples** | `git clone` to `tools/RevitAPISamples` |

### Manual Install Required (downloads in `tools/`)

| Add-in | File |
|--------|------|
| **BIMcollab BCF Manager** | `tools/BCFManager_RVT2027.exe` |
| **BIMcollab ZOOM** | `tools/BIMcollabZOOM_Setup.exe` |
| **DiRootsOne** | Download from Autodesk Marketplace |
| **COINS Auto Section Box** | Download from Autodesk App Store |
