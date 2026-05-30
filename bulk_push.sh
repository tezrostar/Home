#!/bin/bash
# ہر ڈائریکٹری میں جا کر اسے GitHub پر پش کرنے کا اسکرپٹ
for dir in */; do
    if [ -d "$dir" ]; then
        cd "$dir"
        if [ ! -d ".git" ]; then
            echo "Initializing $dir..."
            git init
            git add .
            git commit -m "Initial commit for $dir"
            # یہاں آپ کو GitHub پر پہلے خالی ریپو بنانی ہوگی
            # متبادل: اگر آپ ایک ہی ریپو میں سب رکھنا چاہتے ہیں تو نیچے والا طریقہ دیکھیں
        fi
        cd ..
    fi
done
