# Privacy-Preserving Federated Learning for Network Intrusion Detection

[![Python 3.8+](https://img.shields.io/badge/python-3.8+-blue.svg)](https://www.python.org/downloads/)
[![Streamlit](https://img.shields.io/badge/Streamlit-1.25+-red.svg)](https://streamlit.io/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

Collaborative threat detection with federated learning, differential privacy,
and secure aggregation. This repository provides a Streamlit dashboard for
interactive demonstration and scripts to reproduce training and evaluation.

## Table of Contents
- [Overview](#-overview)
- [Key Features](#-key-features)
- [Architecture](#-architecture)
- [Performance](#-performance)
- [Installation](#-installation)
- [Usage](#-usage)
- [Dataset](#-dataset)
- [Privacy Guarantees](#-privacy-guarantees)
- [Project Structure](#-project-structure)
- [Results](#-results)
- [Contributing](#-contributing)
- [License](#-license)
- [Citation](#-citation)
- [Contact](#-contact)

## Overview

This project implements a **privacy-preserving federated learning system** for network intrusion detection. Multiple organizations (simulated as 5 clients) collaboratively train a threat detection model **without sharing their raw data**.

Key technologies:
- 🔒 Federated Learning  
- 🛡️ Differential Privacy (ε = 1.0)  
- 🤝 Secure Aggregation  
- 📊 Streamlit Dashboard

---

## Key Features

### 🔐 Privacy Preservation
- No raw data sharing  
- Differential privacy with calibrated noise  
- Secure aggregation of model updates  
- Formal privacy guarantees  

### 🤖 Federated Learning
- 5 simulated organizations (non-IID data)  
- 15 communication rounds  
- Ensemble of 20 models  
- 295% F1 improvement over local models  

### 🖥️ Interactive Dashboard
- Live threat detection  
- Real-time probability gauge  
- Feature explanations  
- Performance visualizations  
- Architecture & documentation tabs  

### 📈 Performance Metrics
- **F1 Score:** 65.3%  
- **Recall:** 99.4%  
- **Precision:** 48.7%  
- **Accuracy:** 49.6%  

---

## Installation

### Prerequisites
- Python 3.8+
- pip
- Git (optional)

### Setup

```bash
git clone https://github.com/Navneshwar/federated-learning-ids.git
cd federated-learning-ids

# Windows
python -m venv venv
venv\Scripts\activate

# Linux/Mac
python3 -m venv venv
source venv/bin/activate

pip install -r requirements.txt

---
```
### Usage

-Run the dashboard:
```bash    
streamlit run streamlit_app_final.py
```



Then open http://localhost:8501 in your browser.

Dashboard overview:
- Live Detection: interact with feature sliders and request analyses
- Performance: view metrics (F1, recall, precision) and comparisons
- Architecture: documentation and diagrams
- Documentation: dataset and privacy implementation details

## Dataset

This project uses the UNSW-NB15 dataset (ACCS). Example details:
- ~2.5M records (depending on subsampling)
- 49 features describing network flows and packet contents
- Multiple attack families (DoS, Exploits, Reconnaissance, etc.)

Refer to the original UNSW-NB15 documentation for licensing and usage.

## Privacy guarantees

- Differential privacy: configurable ε (example ε=1.0), δ (example 1e-5)
- Secure aggregation: client updates are masked; server sees only aggregates
- Threat model: honest-but-curious server, malicious clients, eavesdroppers

## Project structure
federated-learning-ids/
│
├── streamlit_app_final.py
├── train_federated.py
├── requirements.txt
├── README.md
├── LICENSE
├── .gitignore
└── unsw_federated_model.pkl


## Results (summary)

- Federated F1: ~65.3% (example run)
- Recall: ~99.4% (example run)
- Precision: ~48.7% (example run)
- Comments: Results depend on data splits, preprocessing, and DP settings.

For reproducible experiments, run 	rain_federated.py and check 
otebooks/.

## Contributing

Contributions welcome. Suggested workflow:

1. Fork the repository
2. Create a branch: git checkout -b feature/your-feature
3. Run tests / linters and add docstrings
4. Open a pull request with a clear description

Please follow PEP8 and include tests for new functionality.

## License & Citation

This repository is licensed under the MIT License — see LICENSE.

If you use this work in research, please cite:



## Contact

Navneshwar-navnesh463@gmail.com

Project: https://github.com/Navneshwar/federated-learning-ids.git

---

Acknowledgments: UNSW Canberra (UNSW-NB15), Streamlit, scikit-learn, and
all contributors.
