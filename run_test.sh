#!/bin/bash

# Test suite for the landing page
# Validates file structure, HTML content, and server availability

set -e

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_ROOT"

echo "========================================="
echo "Landing Page Test Suite"
echo "========================================="
echo ""

# Test 1: Check if index.html exists
echo "[Test 1] Checking if index.html exists..."
if [ -f "index.html" ]; then
    echo "✓ index.html found"
else
    echo "✗ index.html NOT found"
    exit 1
fi

# Test 2: Check if HTML contains required sections
echo "[Test 2] Checking for required sections in HTML..."

REQUIRED_SECTIONS=("hero" "features" "cta" "footer" "Why Choose Us" "Start Your Free Trial")

for section in "${REQUIRED_SECTIONS[@]}"; do
    if grep -q "$section" index.html; then
        echo "✓ Found section: $section"
    else
        echo "✗ Missing section: $section"
        exit 1
    fi
done

# Test 3: Check for hero banner
echo "[Test 3] Checking for hero banner elements..."
if grep -q "Welcome to the Future" index.html && grep -q "class=\"hero\"" index.html; then
    echo "✓ Hero banner found"
else
    echo "✗ Hero banner incomplete"
    exit 1
fi

# Test 4: Check for feature cards
echo "[Test 4] Checking for feature cards..."
FEATURE_COUNT=$(grep -o "feature-card" index.html | wc -l)
if [ "$FEATURE_COUNT" -ge 3 ]; then
    echo "✓ Found $FEATURE_COUNT feature card(s)"
else
    echo "✗ Not enough feature cards (found $FEATURE_COUNT, need 3)"
    exit 1
fi

# Test 5: Check for CTA button
echo "[Test 5] Checking for CTA button..."
if grep -q "class=\"cta-button\"" index.html && grep -q "Start Your Free Trial" index.html; then
    echo "✓ CTA button found with correct text"
else
    echo "✗ CTA button incomplete"
    exit 1
fi

# Test 6: Check for CSS styling
echo "[Test 6] Checking for CSS styling..."
if grep -q "<style>" index.html && grep -q "background:" index.html; then
    echo "✓ CSS styling included"
else
    echo "✗ CSS styling missing"
    exit 1
fi

# Test 7: Check for JavaScript
echo "[Test 7] Checking for JavaScript..."
if grep -q "<script>" index.html && grep -q "function handleCTA" index.html; then
    echo "✓ JavaScript code included"
else
    echo "✗ JavaScript missing"
    exit 1
fi

# Test 8: Check for responsive design
echo "[Test 8] Checking for responsive design..."
if grep -q "@media" index.html && grep -q "max-width: 768px" index.html; then
    echo "✓ Responsive design (media queries) found"
else
    echo "✗ Responsive design missing"
    exit 1
fi

# Test 9: Check for accessibility features
echo "[Test 9] Checking for accessibility features..."
if grep -q "prefers-reduced-motion" index.html && grep -q "lang=\"en\"" index.html; then
    echo "✓ Accessibility features found"
else
    echo "✗ Accessibility features missing"
    exit 1
fi

# Test 10: Check for server.py
echo "[Test 10] Checking if server.py exists..."
if [ -f "server.py" ]; then
    echo "✓ server.py found"
else
    echo "✗ server.py NOT found"
    exit 1
fi

echo ""
echo "========================================="
echo "All tests passed! ✓"
echo "========================================="
echo ""
echo "To start the server, run: python3 server.py"
echo "Then visit: http://localhost:3000"
