# Google Cloud Setup

This repository contains setup instructions and scripts for configuring Google Cloud SDK on Windows.

## Prerequisites

- Python 3.14.2 (installed at `C:\Users\patrick.herrington\AppData\Local\Programs\Python\Python314\python.exe`)

## Installation Steps

### 1. Download Google Cloud SDK

The Google Cloud SDK installer has been downloaded to:
```
%USERPROFILE%\Downloads\google-cloud-sdk-installer.exe
```

### 2. Run the Installer

1. Launch `google-cloud-sdk-installer.exe`
2. Click "Install" to proceed with default installation
3. Optional: Check "Install bundled Python" (you already have Python installed)
4. Recommended: Check "Run 'gcloud init'"

### 3. Initialize gcloud

After installation, the installer will automatically run `gcloud init`:

1. **Login**: Authenticate with your Google account via browser
2. **Select Project**: Choose an existing GCP project or create a new one
3. **Default region/zone**: Set your preferred default region (optional)

## Verification

After installation, verify the setup using the automated script:

```powershell
.\verify-setup.ps1
```

Or manually check:

```bash
gcloud --version
bq version
```

The verification script will check:
- gcloud installation and version
- BigQuery CLI (bq) installation
- Authentication status
- Current project configuration
- Default region/zone settings

## Common Commands

```bash
# Login to Google Cloud
gcloud auth login

# Set default project
gcloud config set project YOUR_PROJECT_ID

# List available projects
gcloud projects list

# BigQuery - list datasets
bq ls

# BigQuery - run a query
bq query --use_legacy_sql=false 'SELECT * FROM dataset.table LIMIT 10'
```

## Resources

- [Google Cloud SDK Documentation](https://cloud.google.com/sdk/docs)
- [BigQuery Documentation](https://cloud.google.com/bigquery/docs)
