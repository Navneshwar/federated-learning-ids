#!/bin/bash
echo "🚀 Starting Federated Learning IDS Demo"
echo "========================================"

# Check if model exists
if [ ! -f "unsw_federated_model.pkl" ]; then
    echo "❌ Error: Model file not found!"
    echo "Please make sure 'unsw_federated_model.pkl' is in this directory."
    exit 1
fi

# Check Python version
python_version=$(python --version 2>&1 | awk '{print $2}')
echo "✅ Python version: $python_version"

# Run the Streamlit app
echo "✅ Starting Streamlit server..."
streamlit run streamlit_app.py --server.port 8501 --server.address localhost