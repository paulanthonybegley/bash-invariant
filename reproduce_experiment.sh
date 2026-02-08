#!/bin/bash

echo "========================================"
echo "    DoE Experiment Reproduction Run     "
echo "========================================"

# Phase I: Lean 4
echo ""
echo "[Phase I] Verifying Lean 4 Model..."
if command -v lean &> /dev/null; then
    lean lean/Antigravity.lean
    if [ $? -eq 0 ]; then
        echo "✅ Lean 4 Proof Verified (Exit Code 0)"
    else
        echo "❌ Lean 4 Proof Failed"
    fi
else
    echo "⚠️  Lean 4 ('lean') not found in PATH."
fi

# Phase II: Java 17
echo ""
echo "[Phase II] executing Java 17 Implementation..."
if command -v javac &> /dev/null && command -v java &> /dev/null; then
    javac java/experiment/*.java
    if [ $? -eq 0 ]; then
        echo "✅ Compilation Successful"
        echo "   Output from GoogleState:"
        java -cp java experiment.GoogleState
    else
        echo "❌ Java Compilation Failed"
    fi
else
    echo "⚠️  Java JDK not found in PATH."
fi

# Phase III: JML
echo ""
echo "[Phase III] JML Enforcement"
echo "To verify the JML contract, ensure you have OpenJML installed and run:"
echo "  java -jar openjml.jar -rac -dirs java/experiment/GoogleState.java"
echo "  (Note: You strictly forbidden from modifying searchResults due to @assignable uiElements)"

echo ""
echo "========================================"
echo "           Experiment Complete          "
echo "========================================"
