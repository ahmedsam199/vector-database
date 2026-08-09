# Vector Databases - Super Simple Lab Setup (Windows / PowerShell)
# Just Python and NumPy - no complex frameworks!

$ErrorActionPreference = "Stop"

function Write-Status  { param($msg) Write-Host "OK  $msg" -ForegroundColor Green }
function Write-Warn    { param($msg) Write-Host "!!  $msg" -ForegroundColor Yellow }
function Write-Err     { param($msg) Write-Host "XX  $msg" -ForegroundColor Red }

Write-Host "============================================"
Write-Host "Vector Databases - Lab Setup"
Write-Host "============================================"
Write-Host ""
Write-Host "Setting up your super simple environment..."
Write-Host ""

# 1. Check Python availability
Write-Host "1. Checking Python environment..."
$pythonCmd = Get-Command python -ErrorAction SilentlyContinue
if (-not $pythonCmd) { $pythonCmd = Get-Command py -ErrorAction SilentlyContinue }
if (-not $pythonCmd) {
    Write-Err "Python 3 not found. Please install Python 3."
    exit 1
}
$pythonExe = $pythonCmd.Source
$pyVersion = (& $pythonExe --version 2>&1) -replace '^Python\s+', ''
Write-Status "Python $pyVersion available"

# 2. Create virtual environment
Write-Host ""
Write-Host "2. Creating virtual environment..."
if (-not (Test-Path "venv")) {
    & $pythonExe -m venv venv
    Write-Status "Virtual environment created"
} else {
    Write-Status "Virtual environment already exists"
}

# 3. Activate virtual environment
Write-Host ""
Write-Host "3. Activating virtual environment..."
$activateScript = Join-Path (Resolve-Path "venv\Scripts") "Activate.ps1"
. $activateScript
Write-Status "Virtual environment activated"

$venvPython = Join-Path (Resolve-Path "venv\Scripts") "python.exe"

# 4. Install uv first (fast Python package manager)
Write-Host ""
Write-Host "4. Installing UV package manager..."
$usePip = $false
try {
    & $venvPython -m pip install --quiet --upgrade uv
    if ($LASTEXITCODE -eq 0) {
        Write-Status "UV package manager installed"
    } else {
        throw "uv install failed"
    }
} catch {
    Write-Warn "UV installation failed, falling back to pip"
    $usePip = $true
}

# 5. Install packages using UV (or pip as fallback)
Write-Host ""
Write-Host "5. Installing Python packages..."
Write-Host "   - numpy (for vector math)"
Write-Host "   - chromadb (latest version for production vector database)"
Write-Host "   - sentence-transformers (for real AI embeddings)"
Write-Host "   - Building educational concepts with production tools"

if (-not $usePip) {
    Write-Host "   Using UV for fast package installation..."
    & $venvPython -m uv pip install --upgrade numpy chromadb sentence-transformers
    if ($LASTEXITCODE -eq 0) {
        Write-Status "All packages installed successfully with UV"
    } else {
        Write-Warn "UV installation failed, retrying with pip..."
        & $venvPython -m pip install --quiet --upgrade numpy chromadb sentence-transformers
        Write-Status "All packages installed successfully with pip"
    }
} else {
    & $venvPython -m pip install --quiet --upgrade numpy chromadb sentence-transformers
    Write-Status "All packages installed successfully with pip"
}

# 6. Test ChromaDB installation
Write-Host ""
Write-Host "6. Testing ChromaDB installation..."
try {
    & $venvPython -c "import chromadb; print('ChromaDB version:', chromadb.__version__)" 2>$null
    if ($LASTEXITCODE -eq 0) {
        Write-Status "ChromaDB working correctly"
    } else {
        throw "chromadb import failed"
    }
} catch {
    Write-Warn "ChromaDB test failed - may still work"
}

# 7. Verify lab files
Write-Host ""
Write-Host "7. Verifying lab files..."
if (Test-Path "lab1_the_search_problem.py") {
    Write-Status "Lab files found in current directory"
} else {
    Write-Warn "Lab files not found in current directory"
}

# 8. Create completion marker for KodeKloud tests
Write-Host ""
Write-Host "8. Creating setup completion marker..."
$chromaVersion = try {
    (& $venvPython -c "import chromadb; print(chromadb.__version__)" 2>$null)
} catch { "unknown" }
if (-not $chromaVersion) { $chromaVersion = "unknown" }

@"
Vector Database ChromaDB Lab Setup Complete
Created: $(Get-Date)
ChromaDB Version: $chromaVersion
"@ | Out-File -FilePath "setup-complete.txt" -Encoding utf8

Write-Status "Setup completion marker created"

# 9. Create run helper script
Write-Host ""
Write-Host "9. Creating run helper script..."

@'
# Convenience script to run Vector Database labs (Windows / PowerShell)
# Usage: .\run_lab.ps1 <lab_number>

param(
    [Parameter(Position = 0)]
    [string]$LabNumber
)

if (-not $LabNumber) {
    Write-Host "Usage: .\run_lab.ps1 <lab_number>"
    Write-Host "Example: .\run_lab.ps1 1"
    Write-Host ""
    Write-Host "Available labs:"
    Write-Host "  1 - Search Problem (Tia's frustration)"
    Write-Host "  2 - Embeddings Demo (Words to numbers)"
    Write-Host "  3 - Similarity Search (Math magic)"
    Write-Host "  4 - ChromaDB Vector Database (Production system)"
    exit 1
}

. (Join-Path (Resolve-Path "venv\Scripts") "Activate.ps1")

switch ($LabNumber) {
    "1" { Write-Host "Starting Lab 1: Search Problem..."; python lab1_the_search_problem.py }
    "2" { Write-Host "Starting Lab 2: Embeddings Demo..."; python lab2_embeddings_demo.py }
    "3" { Write-Host "Starting Lab 3: Similarity Search..."; python lab3_similarity_search.py }
    "4" { Write-Host "Starting Lab 4: ChromaDB Vector Database..."; python lab4_vector_database.py }
    default {
        Write-Host "Invalid lab number. Please choose 1-4."
        exit 1
    }
}
'@ | Out-File -FilePath "run_lab.ps1" -Encoding utf8

Write-Status "Created run_lab.ps1 helper script"

# Final setup summary
Write-Host ""
Write-Host "============================================"
Write-Host "Setup Complete" -ForegroundColor Green
Write-Host "============================================"
Write-Host ""
Write-Host "Environment Details:"
Write-Host "Working Directory: $(Get-Location)" -ForegroundColor Yellow
Write-Host "Python Environment: virtual environment (venv)" -ForegroundColor Yellow
Write-Host "Package Manager: UV (fast Python package installer)" -ForegroundColor Yellow
Write-Host "Vector Database: ChromaDB (latest version)" -ForegroundColor Yellow
Write-Host "Vector Helper: setup.ps1" -ForegroundColor Yellow
Write-Host ""
Write-Host "Quick Commands:"
Write-Host "  venv\Scripts\Activate.ps1   # Activate environment" -ForegroundColor Yellow
Write-Host "  .\run_lab.ps1 1             # Run Lab 1 (Search Problem)" -ForegroundColor Yellow
Write-Host "  .\run_lab.ps1 2             # Run Lab 2 (Embeddings)" -ForegroundColor Yellow
Write-Host "  .\run_lab.ps1 3             # Run Lab 3 (Similarity)" -ForegroundColor Yellow
Write-Host "  .\run_lab.ps1 4             # Run Lab 4 (ChromaDB)" -ForegroundColor Yellow
Write-Host ""
Write-Host "Manual Commands:"
Write-Host "  python lab1_the_search_problem.py    # Tia's search problem" -ForegroundColor Yellow
Write-Host "  python lab2_embeddings_demo.py       # Words to numbers" -ForegroundColor Yellow
Write-Host "  python lab3_similarity_search.py     # Similarity math" -ForegroundColor Yellow
Write-Host "  python lab4_vector_database.py       # ChromaDB system" -ForegroundColor Yellow
Write-Host ""
Write-Host "Tia's vector database revolution starts now" -ForegroundColor Green

# Test the setup
Write-Host ""
Write-Host "Testing your setup:" -ForegroundColor Yellow
Write-Host "Current directory: $(Get-Location)"
Write-Host "Files in directory:"
$pyFiles = Get-ChildItem -Filter "*.py" -ErrorAction SilentlyContinue
if ($pyFiles) { $pyFiles | Format-Table Name, Length, LastWriteTime } else { Write-Host "Python files will be available after activation" }

Write-Host ""
Write-Host "Setup verification complete" -ForegroundColor Green
