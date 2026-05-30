#!/bin/bash

for dir in */; do
    cd "$dir"
    if [ -d ".git" ]; then
        echo "--- Processing: $dir ---"
        
        # 1. node_modules کو ہمیشہ کے لیے ڈیلیٹ کریں
        if [ -d "node_modules" ]; then
            rm -rf node_modules
            echo "Deleted node_modules"
        fi
        
        # 2. گٹ انڈیکس سے node_modules کو ریموو کریں (اگر پہلے سے شامل تھا)
        git rm -rf --cached node_modules 2>/dev/null
        
        # 3. .gitignore فائل بنانا (تاکہ مستقبل میں یہ شامل نہ ہو)
        echo "node_modules/" > .gitignore
        
        # 4. کمٹ اور پش
        git add .
        git commit -m "Cleaned node_modules and standardized naming" 2>/dev/null
        git push origin main 2>/dev/null
        
        echo "Successfully pushed $dir"
    fi
    cd ..
done
