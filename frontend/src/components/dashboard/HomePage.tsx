import './dashboard.css';
import { DashboardStats } from './DashboardStats';
import { DashboardCharts } from './DashboardCharts';
import { PolicyTable } from './PolicyTable';

const NAV_TABS = ['Dashboard', 'Policies', 'Reports', 'Verification', 'AgriNet Update'];

const SIDEBAR_ITEMS = [
  { icon: '📄', label: 'Policies', active: true },
  { icon: '🌾', label: 'Production', active: false },
  { icon: '📐', label: 'Acreage', active: false },
  { icon: '⚠️', label: 'Claims', active: false },
  { icon: '🌧️', label: 'Rainfall\nIndex', active: false },
  { icon: '🐄', label: 'Livestock', active: false },
  { icon: '📁', label: 'Digital\nDocs', active: false },
];

export function HomePage() {
  return (
    <div className="agri-shell">
      {/* ── Top Bar ── */}
      <div className="agri-topbar agri-animate-topbar">
        <div className="agri-logo">
          Agri<span>Net</span>
          <sup>TEST</sup>
        </div>

        <nav className="agri-nav-tabs">
          {NAV_TABS.map((tab) => (
            <button
              key={tab}
              className={`agri-nav-tab${tab === 'Dashboard' ? ' active' : ''}`}
            >
              {tab}
            </button>
          ))}
        </nav>

        <div className="agri-topbar-right">
          <select className="agri-year-select">
            <option>2026</option>
            <option>2025</option>
            <option>2024</option>
          </select>
          <div className="agri-search-box">
            <span style={{ color: '#94a3b8', fontSize: 12 }}>🔍</span>
            <input placeholder="Search Insured or Policy" />
          </div>
          <button className="agri-icon-btn" title="User profile">👤</button>
          <button className="agri-icon-btn" title="App menu">⊞</button>
        </div>
      </div>

      {/* ── Body ── */}
      <div className="agri-body">
        {/* ── Sidebar ── */}
        <aside className="agri-sidebar">
          {SIDEBAR_ITEMS.map((item) => (
            <button
              key={item.label}
              className={`agri-sidebar-item${item.active ? ' active' : ''}`}
            >
              <span className="agri-sidebar-icon">{item.icon}</span>
              <span style={{ whiteSpace: 'pre-line' }}>{item.label}</span>
            </button>
          ))}
        </aside>

        {/* ── Main Content ── */}
        <main className="agri-content">
          <div className="agri-section-title">Policy Overview</div>
          <DashboardStats />
          <DashboardCharts />
          <PolicyTable />
        </main>
      </div>
    </div>
  );
}
