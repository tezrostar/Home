import { renderSecurityDashboard } from './components/home.js';

const loadSecurityApp = () => {
    const root = document.getElementById('app-root');
    if (!root) return;

    root.innerHTML = `
        <header class="w-full bg-slate-950 border-b border-gray-800 p-3 flex items-center justify-between sticky top-0 z-40 flex-row-reverse">
            <div class="flex items-center gap-1.5 flex-row-reverse">
                <span class="text-[8px] font-black text-white bg-red-600 px-1.5 py-0.5 rounded uppercase tracking-wider">SHIELD</span>
                <img src="/public/logo.png" class="h-6 object-contain brightness-200" alt="Tezro">
            </div>
            <button onclick="window.location.href='http://localhost:5173'" class="p-1 text-gray-400 hover:text-white active:scale-90 transition-transform">
                <span class="material-icons text-xl block">arrow_back</span>
            </button>
        </header>
        <div class="flex-grow overflow-y-auto bg-slate-900/40">${renderSecurityDashboard()}</div>
    `;
};

document.addEventListener('DOMContentLoaded', loadSecurityApp);
