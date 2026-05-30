#!/bin/bash

# تمام ماڈیولز کی فہرست
MODULES=("home" "bank" "shopping" "shipment" "tezro-admin-panel" "tezro-guardian-core" "Agriculture" "education" "food" "hospitality" "legal")

echo "🚀 تمام ماڈیولز میں انسٹالیشن شروع ہو رہی ہے..."

for MOD in "${MODULES[@]}"; do
    if [ -d "$MOD" ]; then
        echo "📂 ڈائریکٹری: $MOD"
        cd "$MOD"
        
        if [ -f "package.json" ]; then
            echo "📦 $MOD میں پیکجز انسٹال ہو رہے ہیں..."
            npm install --silent
            echo "✅ $MOD مکمل ہوا۔"
        else
            echo "⚠️ $MOD میں package.json نہیں ہے، چھوڑ رہے ہیں۔"
        fi
        cd ..
    else
        echo "❌ $MOD فولڈر نہیں ملا!"
    fi
done

echo "🎉 تمام ماڈیولز کامیابی سے کنفیگر ہو گئے ہیں!"
