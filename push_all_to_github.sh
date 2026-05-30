#!/bin/bash

# آپ کا آرگنائزیشن نام
ORG="TezroSuper"

echo "🚀 SSH کے ذریعے ریپوز پش کی جا رہی ہیں..."

MODULES=("home" "bank" "shopping" "shipment" "tezro-admin-panel" "tezro-guardian-core" "Agriculture" "education" "food" "hospitality" "legal")

for MOD in "${MODULES[@]}"; do
    if [ -d "$MOD" ]; then
        echo "📂 پش ہو رہا ہے: $MOD"
        cd "$MOD"
        
        # گٹ کو درست یو آر ایل کے ساتھ سیٹ کریں
        git init
        git remote remove origin 2>/dev/null
        git remote add origin git@github.com:$ORG/tezro-$MOD.git
        
        git add .
        git commit -m "Tezro Super App: Auto-Push via SSH"
        
        # مین برانچ پر فورس پش
        git push -u origin main --force
        
        cd ..
        echo "✅ $MOD پش ہو گیا!"
    fi
done

echo "🎉 تمام 11 ریپوز کامیابی سے گٹ ہب پر SSH کے ذریعے پش ہو گئی ہیں!"
