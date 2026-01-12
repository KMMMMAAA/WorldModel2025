#!/usr/bin/env python3
"""
Secure Submission Tool for Competition

Usage: python secure_submit.py --student student_code.py --out submission.zip

This tool loads your trained model and generates a secure submission file.
The original source code has been compiled to binary for security and performance.
"""
import sys
import os
from student_code import *

# Add current directory to Python path
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

try:
    import secure_submit as _secure_submit_module

    if __name__ == "__main__":
        _secure_submit_module.main()

except ImportError as e:
    print("❌ Failed to load secure submission module")
    print("Make sure all required files are in the same directory")
    print(f"Error: {e}")
    print("\n📋 Required files:")
    print("- secure_submit.py (this file)")
    print("- secure_submit*.so (binary module)")
    print("- test_images.npy (test dataset)")
    sys.exit(1)
except Exception as e:
    print(f"❌ Error: {e}")
    sys.exit(1)

print("✅ Wrapper script created")
