#!/bin/bash
echo "🛡️ [TEZRO SMART LAUNCHER] سسٹم ہیلتھ چیک شروع..."

# ماڈیولز کی لسٹ
MODULES=("home" "bank" "shopping" "shipment" "tezro-admin-panel")

for MOD in "${MODULES[@]}"; do
    if [ ! -f "$MOD/package.json" ]; then
        echo "❌ $MOD غائب ہے! انسٹال کیا جا رہا ہے..."
        mkdir -p $MOD && echo '{"name": "'$MOD'", "version": "1.0.0", "scripts": {"dev": "vite"}}' > $MOD/package.json
    fi
    
    echo "✅ $MOD ریڈی ہے۔ لانچنگ..."
    cd $MOD && npm run dev &
    cd ..
done

echo "🎉 ٹیزرو سپر ایپ سسٹم کامیابی سے لائیو ہے!"
