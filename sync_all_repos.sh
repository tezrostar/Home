#!/bin/bash

# تمام ریپوز کی لسٹ (اپنے فولڈرز کے ناموں کے مطابق)
REPOS=("home" "bank" "shopping" "shipment" "tezro-admin-panel" "tezro-guardian-core" "Agriculture" "education" "food" "hospitality" "legal")

echo "🚀 تمام ریپوز کو گٹ ہب 'main' پر پش کیا جا رہا ہے..."

for REPO in "${REPOS[@]}"; do
    if [ -d "$REPO" ]; then
        echo "📂 ورکنگ آن: $REPO"
        cd "$REPO"
        
        # گٹ کو انیشیٹ کریں اگر نہیں ہے
        if [ ! -d ".git" ]; then
            git init
        fi
        
        # ریموٹ سیٹ کریں (یہاں آپ کا گٹ ہب یوزر نیم خودکار آئے گا)
        git remote remove origin 2>/dev/null
        git remote add origin git@github.com:TezroSuper/tezro-$REPO.git
        
        # فائلز شامل کریں اور پش کریں
        git add .
        git commit -m "Auto-sync from Termux Master Script" 2>/dev/null
        git branch -M main
        
        echo "📤 پشنگ $REPO to origin main..."
        git push -u origin main --force
        
        cd ..
    else
        echo "❌ فولڈر نہیں ملا: $REPO"
    fi
done

echo "🎉 تمام ریپوز کامیابی سے سنک ہو گئیں!"
