#!/usr/bin/env bash
set -euo pipefail

# Build contracts (placeholder for Hardhat build)
echo "Building contracts..."
# npx hardhat compile

echo "Building backend..."
# tsc -p backend/tsconfig.json

echo "Building frontend..."
# vite build --config vite.config.ts

echo "Build completed."
