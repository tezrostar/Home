cat <<EOF > src/App.js
import React, { useState } from 'react';
import { BrowserRouter as Router, Routes, Route, useNavigate } from 'react-router-dom';
import Header from './components/Header';
import Sidebar from './components/Sidebar';
import Footer from './components/Footer';
import Home from './components/home';
import RateCalculator from './components/RateCalculator';
import ServiceDetails from './pages/ServiceDetails';

const AppContent = () => {
  const navigate = useNavigate();
  const [showCalculator, setShowCalculator] = useState(false);

  const handleAction = (name) => {
    if (name === 'Calc' || name === 'Rates') setShowCalculator(true);
    else navigate('/service/' + name); // تمام بٹنز کو سروس پیج پر بھیجیں
  };

  return (
    <>
      <Routes>
        <Route path="/" element={<Home handleAction={handleAction} />} />
        <Route path="/service/:serviceName" element={<ServiceDetails />} />
      </Routes>
      {showCalculator && <RateCalculator onClose={() => setShowCalculator(false)} />}
    </>
  );
};

const App = () => {
  const [isSidebarOpen, setSidebarOpen] = useState(false);

  return (
    <Router>
      <div style={{ backgroundColor: '#EDF2F7', minHeight: '100vh', display: 'flex', justifyContent: 'center' }}>
        <div style={{ width: '100%', maxWidth: '450px', backgroundColor: '#F4F7FE', minHeight: '100vh', paddingBottom: '80px' }}>
          <Sidebar isOpen={isSidebarOpen} toggle={() => setSidebarOpen(false)} />
          <Header toggleSidebar={() => setSidebarOpen(true)} />
          <AppContent />
          <Footer togglePortal={() => alert('Portal')} />
        </div>
      </div>
    </Router>
  );
};
export default App;
EOF

npm start
cat <<EOF > src/components/Footer.js

export const renderFooter = (activeTab = 'home') => {

    return `

    <footer class="fixed bottom-0 left-0 right-0 max-w-md mx-auto z-40 select-none flex flex-col">

        <div class="relative bg-[#0A192F] px-1 py-1 flex items-center justify-between shadow-2xl rounded-t-2xl h-14">

            <div class="flex flex-1 justify-around items-center z-10">

                ${buildFooterTab("scan", "qr_code_2", "Scan & Pay", activeTab)}

                ${buildFooterTab("categories", "apps", "Categories", activeTab)}

                ${buildFooterTab("bookings", "receipt_long", "Orders", activeTab)}

            </div>

            <div class="relative -top-5 flex flex-col items-center justify-center shrink-0 mx-2 z-20">

                <button onclick="window.switchMainTab('home')" class="w-14 h-14 bg-white border-4 border-[#0A192F] rounded-full shadow-lg flex items-center justify-center active:scale-95 transition-all bg-gradient-to-b from-white to-gray-50">

                    <img src="logo.png" class="w-9 h-9 object-contain" alt="Home" onerror="this.src='https://via.placeholder.com/40?text=TZ'">

                </button>

            </div>

            <div class="flex flex-1 justify-around items-center z-10">

                ${buildFooterTab("wallet", "account_balance_wallet", "Wallet", activeTab)}

                ${buildFooterTab("offers", "local_offer", "Offers", activeTab)}

                ${buildFooterTab("profile", "person", "Account", activeTab)}

            </div>

        </div>

        <div class="bg-[#F4F9F5] border-t border-gray-100 py-1.5 px-2 flex items-center justify-between gap-1 text-center shadow-inner">

            <div class="flex flex-col items-center flex-1"><div class="flex items-center gap-0.5"><span class="material-icons text-[10px] text-green-700">verified</span><span class="text-[6px] font-black text-[#0A192F]">SAFE & SECURE</span></div><span class="text-[5.5px] font-medium text-gray-500">آپ کی حفاظت ہماری ترجیح</span></div>

            <div class="flex flex-col items-center flex-1"><div class="flex items-center gap-0.5"><span class="material-icons text-[10px] text-green-700">touch_app</span><span class="text-[6px] font-black text-[#0A192F]">EASY TO USE</span></div><span class="text-[5.5px] font-medium text-gray-500">آسان اور تیز استعمال</span></div>

            <div class="flex flex-col items-center flex-1"><div class="flex items-center gap-0.5"><span class="material-icons text-[10px] text-green-700">credit_card</span><span class="text-[6px] font-black text-[#0A192F]">MULTIPLE PAYMENT</span></div><span class="text-[5.5px] font-medium text-gray-500">کئی ادائیگی کے طریقے</span></div>

            <div class="flex flex-col items-center flex-1"><div class="flex items-center gap-0.5"><span class="material-icons text-[10px] text-green-700">stars</span><span class="text-[6px] font-black text-[#0A192F]">100% SATISFACTION</span></div><span class="text-[5.5px] font-medium text-gray-500">مکمل اطمینان کی ضمانت</span></div>

        </div>

    </footer>`;

};

function buildFooterTab(id, icon, label, activeTab) {

    const isActive = id === activeTab;

    const colorClass = isActive ? "text-green-400" : "text-white/80";

    return `<button onclick="window.switchMainTab('${id}')" class="flex flex-col items-center justify-center w-11 h-11 active:scale-90 transition-transform ${colorClass}"><span class="material-icons text-base block">${icon}</span><span class="text-[7px] font-black tracking-tighter mt-0.5 whitespace-nowrap">${label}</span></button>`;

}

EOF

cat <<EOF > src/components/Footer.js



export const renderFooter = (activeTab = 'home') => {

    return `

    <footer class="fixed bottom-0 left-0 right-0 max-w-md mx-auto z-40 select-none flex flex-col">

        <div class="relative bg-[#0A192F] px-1 py-1 flex items-center justify-between shadow-2xl rounded-t-2xl h-14">

            <div class="flex flex-1 justify-around items-center z-10">

                ${buildFooterTab("scan", "qr_code_2", "Scan & Pay", activeTab)}

                ${buildFooterTab("categories", "apps", "Categories", activeTab)}

                ${buildFooterTab("bookings", "receipt_long", "Orders", activeTab)}

            </div>

            <div class="relative -top-5 flex flex-col items-center justify-center shrink-0 mx-2 z-20">

                <button onclick="window.switchMainTab('home')" class="w-14 h-14 bg-white border-4 border-[#0A192F] rounded-full shadow-lg flex items-center justify-center active:scale-95 transition-all bg-gradient-to-b from-white to-gray-50">

                    <img src="logo.png" class="w-9 h-9 object-contain" alt="Home" onerror="this.src='https://via.placeholder.com/40?text=TZ'">

                </button>

            </div>

            <div class="flex flex-1 justify-around items-center z-10">

                ${buildFooterTab("wallet", "account_balance_wallet", "Wallet", activeTab)}

                ${buildFooterTab("offers", "local_offer", "Offers", activeTab)}

                ${buildFooterTab("profile", "person", "Account", activeTab)}

            </div>

        </div>

        <div class="bg-[#F4F9F5] border-t border-gray-100 py-1.5 px-2 flex items-center justify-between gap-1 text-center shadow-inner">

            <div class="flex flex-col items-center flex-1"><div class="flex items-center gap-0.5"><span class="material-icons text-[10px] text-green-700">verified</span><span class="text-[6px] font-black text-[#0A192F]">SAFE & SECURE</span></div><span class="text-[5.5px] font-medium text-gray-500">آپ کی حفاظت ہماری ترجیح</span></div>

            <div class="flex flex-col items-center flex-1"><div class="flex items-center gap-0.5"><span class="material-icons text-[10px] text-green-700">touch_app</span><span class="text-[6px] font-black text-[#0A192F]">EASY TO USE</span></div><span class="text-[5.5px] font-medium text-gray-500">آسان اور تیز استعمال</span></div>

            <div class="flex flex-col items-center flex-1"><div class="flex items-center gap-0.5"><span class="material-icons text-[10px] text-green-700">credit_card</span><span class="text-[6px] font-black text-[#0A192F]">MULTIPLE PAYMENT</span></div><span class="text-[5.5px] font-medium text-gray-500">کئی ادائیگی کے طریقے</span></div>

            <div class="flex flex-col items-center flex-1"><div class="flex items-center gap-0.5"><span class="material-icons text-[10px] text-green-700">stars</span><span class="text-[6px] font-black text-[#0A192F]">100% SATISFACTION</span></div><span class="text-[5.5px] font-medium text-gray-500">مکمل اطمینان کی ضمانت</span></div>

        </div>

    </footer>`;

};

function buildFooterTab(id, icon, label, activeTab) {

    const isActive = id === activeTab;

    const colorClass = isActive ? "text-green-400" : "text-white/80";

    return `<button onclick="window.switchMainTab('${id}')" class="flex flex-col items-center justify-center w-11 h-11 active:scale-90 transition-transform ${colorClass}"><span class="material-icons text-base block">${icon}</span><span class="text-[7px] font-black tracking-tighter mt-0.5 whitespace-nowrap">${label}</span></button>`;

}



EOF

ls
cd shopping
# امیجز کو تلاش کریں اور ایک ایک کر کے پوچھیں
find . -type f \( -name "*.JPG" -o -name "*.jpg" -o -name "*.JPG" \) | while read img; do     echo "-------------------------------------";      echo "Current File: $img";      read -p "اس فائل کو کیا کریں؟ [s: Shopping, l: Legal, d: Delete, k: Keep]: " choice;           case $choice in         s) mv "$img" ./shopping/assets/ ;;         l) mv "$img" ./legal/public/Categories/ ;;         d) rm "$img" && echo "Deleted." ;;         k) echo "Skipped." ;;         *) echo "Invalid input, skipped." ;;     esac;  done
cd
# امیجز کو تلاش کریں اور ایک ایک کر کے پوچھیں
find . -type f \( -name "*.JPG" -o -name "*.jpg" -o -name "*.JPG" \) | while read img; do     echo "-------------------------------------";      echo "Current File: $img";      read -p "اس فائل کو کیا کریں؟ [s: Shopping, l: Legal, d: Delete, k: Keep]: " choice;           case $choice in         s) mv "$img" ./shopping/assets/ ;;         l) mv "$img" ./legal/public/Categories/ ;;         d) rm "$img" && echo "Deleted." ;;         k) echo "Skipped." ;;         *) echo "Invalid input, skipped." ;;     esac;  done
tree -I node_modules
ls
cd shopping
cd
# امیجز کو اسکین کریں اور خودکار فلٹرنگ کریں
find . -type f \( -name "*.png" -o -name "*.jpg" -o -name "*.JPG" \) | while read img; do     filename=$(basename "$img" | tr '[:upper:]' '[:lower:]');     
    if [[ "$filename" == *"law"* || "$filename" == *"legal"* || "$filename" == *"contract"* ]]; then         mkdir -p ./legal/public/Categories/;         mv "$img" ./legal/public/Categories/;         echo "Moved to Legal: $img"; 
    elif [[ "$filename" == *"food"* || "$filename" == *"grocery"* || "$filename" == *"cart"* || "$filename" == *"product"* ]]; then         mkdir -p ./shopping/assets/;         mv "$img" ./shopping/assets/;         echo "Moved to Shopping: $img"; 
    elif [[ "$filename" == *"ride"* || "$filename" == *"car"* || "$filename" == *"bike"* ]]; then         mkdir -p ./Ride/assets/Categories/;         mv "$img" ./Ride/assets/Categories/;         echo "Moved to Ride: $img"; 
    else         read -p "File '$img' does not match any category. Delete it? [y/n]: " del;         if [[ "$del" == "y" ]]; then             rm "$img";             echo "Deleted.";         fi;     fi; done
tree -I node_modules
#!/bin/bash
# کیٹیگریز اور ان کے متعلقہ فولڈرز کی تعریف
declare -A CATEGORIES
CATEGORIES=(     ["agri"]="Agriculture/public/Categories"     ["education"]="education/public/Categories"     ["food"]="Food/public/Categories"     ["ride"]="Ride/assets/Categories"     ["ship"]="shipment/public/Categories"     ["law"]="legal/public/Categories"     ["bank"]="bank/public/Categories"     ["shop"]="shopping/assets" )
# تمام امیجز تلاش کریں
find . -type f \( -name "*.png" -o -name "*.jpg" -o -name "*.JPG" \) | while read img; do     filename=$(basename "$img" | tr '[:upper:]' '[:lower:]');     moved=false; 
    for key in "${!CATEGORIES[@]}"; do         if [[ "$filename" == *"$key"* ]]; then             dest_dir="${CATEGORIES[$key]}";             mkdir -p "$dest_dir";             mv "$img" "$dest_dir/";             echo "✅ Moved: $filename -> $dest_dir";             moved=true;             break;         fi;     done; 
    if [ "$moved" = false ]; then         echo "❌ No category for '$filename', deleting...";         rm "$img";     fi; done
echo "🎉 تمام فائلز منظم ہو گئی ہیں اور غیر متعلقہ فائلز حذف کر دی گئی ہیں۔"
tree -I node_modules
cd home
tree -I node_modules
npm run dev
# ان تمام فولڈرز کی فہرست جن میں لوگو اور اسٹیکر ہونا چاہیے
REPOS=("Agriculture" "Ride" "education" "Food" "home" "hospitality" "legal" "services" "shipment" "shopping")
for repo in "${REPOS[@]}"; do     if [ -d "$repo" ]; then
        if [ -d "$repo/public" ]; then             touch "$repo/public/logo.png";             touch "$repo/public/header-stiker.png";             echo "✅ Created in $repo/public/";         elif [ -d "$repo/assets" ]; then             touch "$repo/assets/logo.png";             touch "$repo/assets/header-stiker.png";             echo "✅ Created in $repo/assets/";         fi;     fi; done
# 1. شپمنٹ (Shipment) ریپو کو اپ ڈیٹ کرنا
rm -rf shipment/*
rsync -av --progress home/ shipment/
# 2. رائیڈ (Ride) ریپو کو اپ ڈیٹ کرنا
rm -rf Ride/*
rsync -av --progress home/ Ride/
# 3. فوڈ (Food) ریپو کو اپ ڈیٹ کرنا
rm -rf Food/*
rsync -av --progress home/ Food/
cd
# 1. شپمنٹ (Shipment) ریپو کو اپ ڈیٹ کرنا
rm -rf shipment/*
rsync -av --progress home/ shipment/
# 2. رائیڈ (Ride) ریپو کو اپ ڈیٹ کرنا
rm -rf Ride/*
rsync -av --progress home/ Ride/
# 3. فوڈ (Food) ریپو کو اپ ڈیٹ کرنا
rm -rf Food/*
rsync -av --progress home/ Food/
cd ride
cd Ride
npm run dev
ls -l ~/package.json
cd
cp ~/home/package.json ~/Ride/
cp ~/home/package-lock.json ~/Ride/
cd Ride
ls -l ~/package.json
cat package.json
npm run dev
cd ~/Ride
npm install
npm run dev
# چیک کریں کہ فائل وہاں ہے یا نہیں
ls -l ~/Ride/index.html
# چیک کریں کہ فائل وہاں ہے یا نہیں
ls -l ~/index.html
cat index.html
tree -I node_modules
cd
rm -rf shipment/*
rsync -av --progress home/ shipment/
cd shipment
tree -I node_modules
cd
rsync -av --progress home/ shipment/
cd shipment
tree -I node_modules
cd home
cd
cd home
tree -I node_modules
cd
# 1. شپمنٹ (Shipment) ریپو کو اپ ڈیٹ کرنا
cp -r ~/home/. ~/shipment/
# 2. رائیڈ (Ride) ریپو کو اپ ڈیٹ کرنا
cp -r ~/home/. ~/Ride/
# 3. فوڈ (Food) ریپو کو اپ ڈیٹ کرنا
cp -r ~/home/. ~/Food/
cd Ride
tree -I node_modules
npm run dev
cd
ls
cd food
ls
npm run dev
cd 
cd Food
npm run dev
cd 
rm food
rm -rf ~/food/*
rm -rf ~/food/.*
rm ~/food/.*
rm ~/food
rm food
ls
rm -rf ~/food
cd food
cd Food
tree -I node_modules
cd
ls
rm -rf services/*
cp -r ~/home/. ~/services/
cd services
tree -I node_modules
cd
cd Azwaj
npm run dev
cd
ls
git add . 
git commit -m "Updated UserContext and EditProfileForm with Firebase sync"
git push origin main
cd shipmint
cd shipment
tree -I node_modules
ls
cd shopping
# امیجز کو تلاش کریں اور ایک ایک کر کے پوچھیں
find . -type f \( -name "*.JPG" -o -name "*.jpg" -o -name "*.JPG" \) | while read img; do     echo "-------------------------------------";      echo "Current File: $img";      read -p "اس فائل کو کیا کریں؟ [s: Shopping, l: Legal, d: Delete, k: Keep]: " choice;           case $choice in         s) mv "$img" ./shopping/assets/ ;;         l) mv "$img" ./legal/public/Categories/ ;;         d) rm "$img" && echo "Deleted." ;;         k) echo "Skipped." ;;         *) echo "Invalid input, skipped." ;;     esac;  done
cd
# امیجز کو تلاش کریں اور ایک ایک کر کے پوچھیں
find . -type f \( -name "*.JPG" -o -name "*.jpg" -o -name "*.JPG" \) | while read img; do     echo "-------------------------------------";      echo "Current File: $img";      read -p "اس فائل کو کیا کریں؟ [s: Shopping, l: Legal, d: Delete, k: Keep]: " choice;           case $choice in         s) mv "$img" ./shopping/assets/ ;;         l) mv "$img" ./legal/public/Categories/ ;;         d) rm "$img" && echo "Deleted." ;;         k) echo "Skipped." ;;         *) echo "Invalid input, skipped." ;;     esac;  done
tree -I node_modules
ls
cd shopping
cd
# امیجز کو اسکین کریں اور خودکار فلٹرنگ کریں
find . -type f \( -name "*.png" -o -name "*.jpg" -o -name "*.JPG" \) | while read img; do     filename=$(basename "$img" | tr '[:upper:]' '[:lower:]');     
    if [[ "$filename" == *"law"* || "$filename" == *"legal"* || "$filename" == *"contract"* ]]; then         mkdir -p ./legal/public/Categories/;         mv "$img" ./legal/public/Categories/;         echo "Moved to Legal: $img"; 
    elif [[ "$filename" == *"food"* || "$filename" == *"grocery"* || "$filename" == *"cart"* || "$filename" == *"product"* ]]; then         mkdir -p ./shopping/assets/;         mv "$img" ./shopping/assets/;         echo "Moved to Shopping: $img"; 
    elif [[ "$filename" == *"ride"* || "$filename" == *"car"* || "$filename" == *"bike"* ]]; then         mkdir -p ./Ride/assets/Categories/;         mv "$img" ./Ride/assets/Categories/;         echo "Moved to Ride: $img"; 
    else         read -p "File '$img' does not match any category. Delete it? [y/n]: " del;         if [[ "$del" == "y" ]]; then             rm "$img";             echo "Deleted.";         fi;     fi; done
tree -I node_modules
#!/bin/bash
# کیٹیگریز اور ان کے متعلقہ فولڈرز کی تعریف
declare -A CATEGORIES
CATEGORIES=(     ["agri"]="Agriculture/public/Categories"     ["education"]="education/public/Categories"     ["food"]="Food/public/Categories"     ["ride"]="Ride/assets/Categories"     ["ship"]="shipment/public/Categories"     ["law"]="legal/public/Categories"     ["bank"]="bank/public/Categories"     ["shop"]="shopping/assets" )
# تمام امیجز تلاش کریں
find . -type f \( -name "*.png" -o -name "*.jpg" -o -name "*.JPG" \) | while read img; do     filename=$(basename "$img" | tr '[:upper:]' '[:lower:]');     moved=false; 
    for key in "${!CATEGORIES[@]}"; do         if [[ "$filename" == *"$key"* ]]; then             dest_dir="${CATEGORIES[$key]}";             mkdir -p "$dest_dir";             mv "$img" "$dest_dir/";             echo "✅ Moved: $filename -> $dest_dir";             moved=true;             break;         fi;     done; 
    if [ "$moved" = false ]; then         echo "❌ No category for '$filename', deleting...";         rm "$img";     fi; done
echo "🎉 تمام فائلز منظم ہو گئی ہیں اور غیر متعلقہ فائلز حذف کر دی گئی ہیں۔"
tree -I node_modules
cd home
tree -I node_modules
npm run dev
# ان تمام فولڈرز کی فہرست جن میں لوگو اور اسٹیکر ہونا چاہیے
REPOS=("Agriculture" "Ride" "education" "Food" "home" "hospitality" "legal" "services" "shipment" "shopping")
for repo in "${REPOS[@]}"; do     if [ -d "$repo" ]; then
        if [ -d "$repo/public" ]; then             touch "$repo/public/logo.png";             touch "$repo/public/header-stiker.png";             echo "✅ Created in $repo/public/";         elif [ -d "$repo/assets" ]; then             touch "$repo/assets/logo.png";             touch "$repo/assets/header-stiker.png";             echo "✅ Created in $repo/assets/";         fi;     fi; done
# 1. شپمنٹ (Shipment) ریپو کو اپ ڈیٹ کرنا
rm -rf shipment/*
rsync -av --progress home/ shipment/
# 2. رائیڈ (Ride) ریپو کو اپ ڈیٹ کرنا
rm -rf Ride/*
rsync -av --progress home/ Ride/
# 3. فوڈ (Food) ریپو کو اپ ڈیٹ کرنا
rm -rf Food/*
rsync -av --progress home/ Food/
cd
# 1. شپمنٹ (Shipment) ریپو کو اپ ڈیٹ کرنا
rm -rf shipment/*
rsync -av --progress home/ shipment/
# 2. رائیڈ (Ride) ریپو کو اپ ڈیٹ کرنا
rm -rf Ride/*
rsync -av --progress home/ Ride/
# 3. فوڈ (Food) ریپو کو اپ ڈیٹ کرنا
rm -rf Food/*
rsync -av --progress home/ Food/
cd ride
cd Ride
npm run dev
ls -l ~/package.json
cd
cp ~/home/package.json ~/Ride/
cp ~/home/package-lock.json ~/Ride/
cd Ride
ls -l ~/package.json
cat package.json
npm run dev
cd ~/Ride
npm install
npm run dev
# چیک کریں کہ فائل وہاں ہے یا نہیں
ls -l ~/Ride/index.html
# چیک کریں کہ فائل وہاں ہے یا نہیں
ls -l ~/index.html
cat index.html
tree -I node_modules
cd
rm -rf shipment/*
rsync -av --progress home/ shipment/
cd shipment
tree -I node_modules
cd
rsync -av --progress home/ shipment/
cd shipment
tree -I node_modules
cd home
cd
cd home
tree -I node_modules
cd
# 1. شپمنٹ (Shipment) ریپو کو اپ ڈیٹ کرنا
cp -r ~/home/. ~/shipment/
# 2. رائیڈ (Ride) ریپو کو اپ ڈیٹ کرنا
cp -r ~/home/. ~/Ride/
# 3. فوڈ (Food) ریپو کو اپ ڈیٹ کرنا
cp -r ~/home/. ~/Food/
cd Ride
tree -I node_modules
npm run dev
cd
ls
cd food
ls
npm run dev
cd 
cd Food
npm run dev
cd 
rm food
rm -rf ~/food/*
rm -rf ~/food/.*
rm ~/food/.*
rm ~/food
rm food
ls
rm -rf ~/food
cd food
cd Food
tree -I node_modules
cd
ls
rm -rf services/*
cp -r ~/home/. ~/services/
cd services
tree -I node_modules
cd
cd Azwaj
npm run dev
cd
ls
git add . 
git commit -m "Updated UserContext and EditProfileForm with Firebase sync"
git push origin main
cd shipmint
cd shipment
tree -I node_modules
cat shipment/src/pages/ServiceDetails.js
cat <<EOF > ~/shipment/src/pages/ServiceDetails.js
export const ServiceDetails = (serviceName) => \`
  <div class="p-4 pt-16 space-y-4">
    <div class="bg-white p-5 rounded-2xl shadow-sm border border-gray-100 text-center">
      <h2 class="text-xl font-black text-[#0D47A1]">\${serviceName}</h2>
      <p class="text-xs text-gray-500 mt-1">Reliable & Fast Delivery Worldwide</p>
    </div>

    <div class="bg-white p-4 rounded-xl shadow-sm border border-gray-100">
      <h3 class="text-sm font-bold mb-3">Track Your Shipment</h3>
      <div class="flex gap-2">
        <input type="text" placeholder="Enter Tracking ID" class="w-full p-2 border rounded-lg text-xs outline-none focus:border-[#0D47A1]">
        <button class="bg-[#0D47A1] text-white px-4 py-2 rounded-lg text-xs font-black">Track</button>
      </div>
    </div>

    <div class="space-y-2">
      <h3 class="text-xs font-black text-gray-800">Service Features</h3>
      <ul class="text-[11px] text-gray-600 list-disc pl-4 space-y-1">
        <li>Real-time GPS Tracking</li>
        <li>Insurance Coverage Included</li>
        <li>24/7 Customer Support</li>
        <li>Customs Clearance Assistance</li>
      </ul>
    </div>

    <button onclick="window.history.back()" class="w-full py-3 bg-gray-200 text-gray-700 font-bold rounded-xl text-sm">Back to Home</button>
  </div>
\`;
EOF

# پرانی امپورٹ کو نئی لوکیشن سے بدلنا
sed -i 's|import.*from.*ServiceDetails.*|import { ServiceDetails } from "../pages/ServiceDetails.js";|g' ~/shipment/src/main.js
cat shipment/src/components/Sidebar.js
find shipment/src/components/Sidebar.jcd
cd
shipment/src/components/Sidebar.js
