# Google Cloud SDK Verification Script
# This script verifies that Google Cloud SDK is properly installed and configured

Write-Host "=== Google Cloud SDK Verification ===" -ForegroundColor Cyan
Write-Host ""

# Check if gcloud is installed
Write-Host "Checking gcloud installation..." -ForegroundColor Yellow
try {
    $gcloudVersion = gcloud --version 2>&1
    Write-Host "✓ gcloud is installed" -ForegroundColor Green
    Write-Host $gcloudVersion
} catch {
    Write-Host "✗ gcloud is not installed or not in PATH" -ForegroundColor Red
    Write-Host "Please install Google Cloud SDK first" -ForegroundColor Red
    exit 1
}

Write-Host ""

# Check if bq is installed
Write-Host "Checking BigQuery CLI..." -ForegroundColor Yellow
try {
    $bqVersion = bq version 2>&1
    Write-Host "✓ BigQuery CLI (bq) is installed" -ForegroundColor Green
    Write-Host $bqVersion
} catch {
    Write-Host "✗ BigQuery CLI (bq) is not installed" -ForegroundColor Red
}

Write-Host ""

# Check authentication status
Write-Host "Checking authentication status..." -ForegroundColor Yellow
try {
    $authList = gcloud auth list --format="value(account)" 2>&1
    if ($authList) {
        Write-Host "✓ Authenticated accounts:" -ForegroundColor Green
        Write-Host $authList
    } else {
        Write-Host "⚠ No authenticated accounts found" -ForegroundColor Yellow
        Write-Host "Run 'gcloud auth login' to authenticate" -ForegroundColor Yellow
    }
} catch {
    Write-Host "✗ Failed to check authentication status" -ForegroundColor Red
}

Write-Host ""

# Check current project
Write-Host "Checking current project..." -ForegroundColor Yellow
try {
    $currentProject = gcloud config get-value project 2>&1
    if ($currentProject -and $currentProject -ne "(unset)") {
        Write-Host "✓ Current project: $currentProject" -ForegroundColor Green
    } else {
        Write-Host "⚠ No project is set" -ForegroundColor Yellow
        Write-Host "Run 'gcloud config set project PROJECT_ID' to set a project" -ForegroundColor Yellow
    }
} catch {
    Write-Host "✗ Failed to check current project" -ForegroundColor Red
}

Write-Host ""

# Check default region/zone
Write-Host "Checking default region and zone..." -ForegroundColor Yellow
try {
    $region = gcloud config get-value compute/region 2>&1
    $zone = gcloud config get-value compute/zone 2>&1

    if ($region -and $region -ne "(unset)") {
        Write-Host "✓ Default region: $region" -ForegroundColor Green
    } else {
        Write-Host "⚠ No default region set" -ForegroundColor Yellow
    }

    if ($zone -and $zone -ne "(unset)") {
        Write-Host "✓ Default zone: $zone" -ForegroundColor Green
    } else {
        Write-Host "⚠ No default zone set" -ForegroundColor Yellow
    }
} catch {
    Write-Host "✗ Failed to check default region/zone" -ForegroundColor Red
}

Write-Host ""
Write-Host "=== Verification Complete ===" -ForegroundColor Cyan
