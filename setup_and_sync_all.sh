#!/bin/bash

# یہاں اپنے تمام فولڈرز کے نام لکھیں
REPOS=("bank" "home" "shopping" "shipment" "tezro-admin-panel" "tezro-guardian-core" "Agriculture" "education" "food" "hospitality" "legal")

echo "🚀 ماسٹر سنک شروع ہو رہا ہے..."

for REPO in "${REPOS[@]}"; do
    if [ -d "$REPO" ]; then
        echo "📂 پروسیسنگ: $REPO"
        cd "$REPO"
        
        # 1. اگر گٹ انیشیٹ نہیں ہے تو کریں
        [ ! -d ".git" ] && git init
        
        # 2. گٹ ہب پر ریپو بنائیں (اگر نہیں بنی تو)
        # یہ کمانڈ 'gh' کے ذریعے ریپو خود بنائے گی
        gh repo create TezroSuper/$REPO --public --confirm 2>/dev/null
        
        # 3. ریموٹ لنک کریں (SSH والا پاتھ)
        git remote remove origin 2>/dev/null
        git remote add origin git@github.com:TezroSuper/$REPO.git
        
        # 4. فائلز شامل کریں اور پش کریں
        git add .
        git commit -m "Initial sync from Termux Master" 2>/dev/null
        git branch -M main
        
        echo "📤 $REPO پش ہو رہا ہے..."
        git push -u origin main --force
        
        cd ..
    else
        echo "❌ فولڈر نہیں ملا: $REPO"
    fi
done

echo "🎉 تمام ریپوز کامیابی سے گٹ ہب پر لائیو ہو گئی ہیں!"
