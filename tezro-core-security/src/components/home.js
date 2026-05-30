export const renderSecurityDashboard = () => {
    return `
    <main class="p-4 space-y-4 select-none pb-24 text-right">
        
        <div class="bg-gradient-to-r from-red-950 to-slate-900 border border-red-900/50 p-4 rounded-xl shadow-lg relative overflow-hidden">
            <div class="absolute top-0 left-0 bg-red-600 text-white font-mono text-[7px] px-1.5 py-0.5 uppercase tracking-wider rounded-br">RUST CORE LIVE</div>
            <div class="flex items-center justify-between mt-2 flex-row-reverse">
                <div class="space-y-1">
                    <h2 class="text-xs font-black text-white">ٹیزرو رسٹ پروٹیکشن شیلڈ</h2>
                    <p class="text-[7.5px] font-bold text-red-400">Memory-Safe Firewall Layer Active</p>
                </div>
                <span class="material-icons text-3xl text-red-500 animate-pulse">gpp_good</span>
            </div>
        </div>

        <div class="space-y-2">
            <h3 class="text-[9px] font-black text-gray-500 uppercase tracking-wider px-0.5">ریپوز کا حفاظتی اسٹیٹس (Repo Status)</h3>
            <div class="grid grid-cols-2 gap-2.5">
                <div class="border border-gray-800 bg-slate-950 p-2.5 rounded-lg flex items-center justify-between gap-2">
                    <span class="w-1.5 h-1.5 bg-green-500 rounded-full"></span>
                    <div class="text-right">
                        <span class="text-[9px] font-black text-gray-300 block">Tezro Home</span>
                        <span class="text-[7px] font-mono text-gray-500">Port 5173 • SECURE</span>
                    </div>
                </div>
                <div class="border border-gray-800 bg-slate-950 p-2.5 rounded-lg flex items-center justify-between gap-2">
                    <span class="w-1.5 h-1.5 bg-green-500 rounded-full"></span>
                    <div class="text-right">
                        <span class="text-[9px] font-black text-gray-300 block">Tezro Bank</span>
                        <span class="text-[7px] font-mono text-gray-500">Port 5174 • SECURE</span>
                    </div>
                </div>
                <div class="border border-gray-800 bg-slate-950 p-2.5 rounded-lg flex items-center justify-between gap-2">
                    <span class="w-1.5 h-1.5 bg-green-500 rounded-full animate-pulse"></span>
                    <div class="text-right">
                        <span class="text-[9px] font-black text-gray-300 block">Tezro Ride</span>
                        <span class="text-[7px] font-mono text-gray-500">Port 5175 • MONITORING</span>
                    </div>
                </div>
                <div class="border border-gray-800 bg-slate-950 p-2.5 rounded-lg flex items-center justify-between gap-2">
                    <span class="w-1.5 h-1.5 bg-green-500 rounded-full"></span>
                    <div class="text-right">
                        <span class="text-[9px] font-black text-gray-300 block">Tezro Food</span>
                        <span class="text-[7px] font-mono text-gray-500">Port 8081 • SECURE</span>
                    </div>
                </div>
            </div>
        </div>

        <div class="space-y-2">
            <h3 class="text-[9px] font-black text-gray-500 uppercase tracking-wider px-0.5">حالیہ لاگز (Security Audit Logs)</h3>
            <div class="bg-slate-950 border border-gray-800 p-3 rounded-xl font-mono text-[7.5px] text-left space-y-1.5">
                <div class="text-green-400">[OK] 14:12:05 - Tezro Wallet Sync request authorized.</div>
                <div class="text-green-400">[OK] 14:14:22 - Ride Location handshake validated securely.</div>
                <div class="text-red-500 animate-pulse">[BLOCKED] 14:15:01 - Port Intrusion on 192.168.43.1 blocked by Rust Core!</div>
            </div>
        </div>

        <button onclick="alert('🔴 EMERGENCY LOCKDOWN TRIGGERED! All micro-frontends isolated in Rust layer.')" class="w-full bg-red-700 hover:bg-red-600 text-white py-3 rounded-xl font-black text-xs tracking-wider uppercase transition-all shadow-md active:scale-[0.99] flex items-center justify-center gap-1.5 mt-4">
            <span class="material-icons text-sm">gavel</span>
            فوری لاک ڈاؤن (EMERGENCY LOCKDOWN)
        </button>

    </main>
    `;
};
