# SauceDemo – End-to-End UI Automation Framework

A production-ready **Robot Framework** + **SeleniumLibrary** automation framework for [SauceDemo](https://www.saucedemo.com/), using the **Page Object Model (POM)** and data-driven tests with CSV.

---

## 📁 Folder Structure

```
project/
├── data/                    # CSV test data
│   ├── login_data.csv
│   └── checkout_data.csv
├── libraries/                # Custom Python libraries
│   └── csv_reader.py
├── reports/                  # Test output (log.html, report.html, screenshots)
├── resources/
│   ├── keywords/             # Reusable & page-specific keywords
│   │   ├── common_keywords.robot
│   │   ├── login_keywords.robot
│   │   ├── products_keywords.robot
│   │   ├── cart_keywords.robot
│   │   ├── checkout_keywords.robot
│   │   ├── logout_keywords.robot
│   │   └── data_driven_keywords.robot
│   ├── locators/
│   │   └── locators.robot
│   ├── variables.robot
│   └── resource.robot        # Main resource (imports all)
├── tests/                    # Test suites
│   ├── login_tests.robot
│   ├── product_tests.robot
│   ├── cart_tests.robot
│   ├── checkout_tests.robot
│   ├── logout_tests.robot
│   └── e2e_full_flow.robot
├── requirements.txt
├── run_tests.bat             # Windows runner
├── run_tests.sh              # Linux/Mac runner
└── README.md
```

---

## 🛠 Setup

### 1. Python

- Python **3.8+** recommended.

### 2. Virtual environment (recommended)

```bash
python -m venv venv
# Windows
venv\Scripts\activate
# Linux/Mac
source venv/bin/activate
```

### 3. Install dependencies

```bash
pip install -r requirements.txt
```

### 4. Browser

- **Chrome**: install [ChromeDriver](https://chromedriver.chromium.org/) or use recent Selenium 4 (often auto-managed).
- For **headless**: use `ROBOT_HEADLESS=true` or `--variable HEADLESS:True` (see below).

---

## ▶ Execution

All commands assume you run from the **project root** (where `tests/` and `resources/` are).

### Run all tests

```bash
robot --outputdir reports --loglevel INFO tests/
```

### Run by tag

```bash
# Smoke only
robot --outputdir reports --include smoke tests/

# Login only
robot --outputdir reports --include login tests/

# E2E / checkout / cart
robot --outputdir reports --include e2e tests/
robot --outputdir reports --include checkout tests/
robot --outputdir reports --include cart tests/
```

### Run a single suite

```bash
robot --outputdir reports tests/login_tests.robot
robot --outputdir reports tests/e2e_full_flow.robot
```

### Configurable options

| Option | Env variable | CLI example |
|--------|----------------|-------------|
| Base URL | `ROBOT_BASE_URL` | `--variable BASE_URL:https://www.saucedemo.com` |
| Browser | `ROBOT_BROWSER` | `--variable BROWSER:chrome` |
| Headless | `ROBOT_HEADLESS=true` | `--variable HEADLESS:True` |

Examples:

```bash
# Headless Chrome
robot --outputdir reports --variable HEADLESS:True tests/

# Custom URL (e.g. staging)
set ROBOT_BASE_URL=https://staging.saucedemo.com
robot --outputdir reports tests/
```

### Rerun only failed tests

```bash
robot --outputdir reports tests/
robot --outputdir reports --rerunfailed reports/output.xml tests/
```

### Using the helper scripts

- **Windows**: `run_tests.bat` or `run_tests.bat smoke`
- **Linux/Mac**: `chmod +x run_tests.sh` then `./run_tests.sh` or `./run_tests.sh smoke`

Reports are written to **`reports/`** (and screenshots to `reports/screenshots/` when failures occur).

---

## 📊 Reporting & artifacts

- **report.html** – high-level results (open in browser).
- **log.html** – detailed execution log.
- **output.xml** – for CI and `--rerunfailed`.
- **Screenshots** – on failure, under `reports/screenshots/`.

Open after a run:

```bash
# Windows
start reports\report.html

# Linux/Mac
xdg-open reports/report.html
```

---

## 🧪 Test coverage

| Area | Scenarios |
|------|-----------|
| **Login** | Valid login, invalid (wrong password, locked user, blank), data-driven |
| **Products** | Product list, add to cart, remove from cart, multiple items |
| **Cart** | Verify items, count, proceed to checkout |
| **Checkout** | Fill details, complete purchase, success message, data-driven |
| **Logout** | Logout from products, logout after add to cart |
| **E2E** | Full flow: login → add to cart → checkout → logout |

---

## 📋 Tags

Use these for filtered runs:

- `smoke` – critical paths  
- `login` / `products` / `cart` / `checkout` / `logout`  
- `e2e` / `full_flow`  
- `valid` / `invalid`  
- `data_driven`

---

## 📂 Data-driven tests

- **Login**: `data/login_data.csv` (columns: username, password, expected_result, description).
- **Checkout**: `data/checkout_data.csv` (first_name, last_name, postal_code, description).

The custom library **`libraries/csv_reader.py`** provides:

- `Get Login Data From Csv` / `Get Checkout Data From Csv` (in `data_driven_keywords.robot`).
- Low-level `Read Csv As Dicts` (file path) for other CSV files.

---

## 🔧 Framework features

- **Page Object Model**: locators in `resources/locators/locators.robot`, actions in `resources/keywords/*.robot`.
- **Screenshot on failure**: taken in test teardown and stored under `reports/screenshots/`.
- **Logging**: default Robot log level; override with `--loglevel DEBUG` (or INFO).
- **Retry**: `Run Keyword With Retry` in `common_keywords.robot`; retry count via `${RETRY_COUNT}` in `variables.robot`.
- **Configurable base URL and browser**: via env or `--variable`.
- **Headless**: `--variable HEADLESS:True` or `ROBOT_HEADLESS=true`.

---

## 🚀 Parallel execution (Pabot)

Install:

```bash
pip install robotframework-pabot
```

Run tests in parallel (e.g. 4 processes):

```bash
pabot --outputdir reports --processes 4 tests/
```

Tag-based parallel run:

```bash
pabot --outputdir reports --processes 2 --include smoke tests/
```

---

## 📜 Jenkins pipeline example

Save as `Jenkinsfile` in the project root:

```groovy
pipeline {
    agent any
    tools { python 'Python3' }
    environment {
        ROBOT_BASE_URL = 'https://www.saucedemo.com'
    }
    stages {
        stage('Setup') {
            steps {
                bat 'python -m venv venv'
                bat 'venv\\Scripts\\pip install -r requirements.txt'
            }
        }
        stage('Run Tests') {
            steps {
                bat 'venv\\Scripts\\robot --outputdir reports --variable HEADLESS:True tests/'
            }
        }
    }
    post {
        always {
            publishHTML([
                reportDir: 'reports',
                reportFiles: 'report.html',
                reportName: 'Robot Report'
            ])
            archiveArtifacts artifacts: 'reports/**', allowEmptyArchive: true
        }
    }
}
```

For Linux agents, replace `bat` with `sh` and use `venv/bin/robot` and `venv/bin/pip`.

---

## 📄 License

Use and extend as needed for your organization.
