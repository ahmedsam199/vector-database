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
