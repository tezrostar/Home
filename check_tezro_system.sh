#!/bin/bash

# تمام ریپوز کی فہرست
REPOS=("home" "bank" "shipment" "Agriculture" "education" "food" "hospitality" "legal" "tezro-admin-panel" "tezro-guardian-core")

echo "======================================================"
echo "⚡ ٹیزرو سپر ایپ سسٹم ہیلتھ چیک (System Health Check)"
echo "======================================================"

for REPO in "${REPOS[@]}"; do
    if [ -d "$REPO" ]; then
        # فائلز کی موجودگی چیک کرنا
        FILE_COUNT=$(find "$REPO" -maxdepth 2 -type f | wc -l)
        # اگر رننگ پورٹ پروسیس چیک کرنا ہو (ضرورت کے مطابق)
        echo -e "📂 ریپو: [ $REPO ] \t | حالت: [✅ موجود] | فائلز: [ $FILE_COUNT ]"
    else
        echo -e "📂 ریپو: [ $REPO ] \t | حالت: [❌ غیر موجود]"
    fi
done

echo "======================================================"
echo "🛡️ گارڈین سیکیورٹی انجن: اسٹیٹس چیک کیا جا رہا ہے..."
if [ -f "tezro-guardian-core/src/main.js" ]; then
    echo "✅ گارڈین سیکیورٹی انجن: ریڈی (فائلز تصدیق شدہ)"
else
    echo "❌ گارڈین سیکیورٹی انجن: گمشدہ!"
fi

echo "======================================================"
echo "🚀 تمام سسٹم یونٹس کامیابی سے اسکین کر لیے گئے ہیں۔"
