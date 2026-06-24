import { Navigate, Route, Routes } from 'react-router-dom';
import { HomePage } from './HomePage';
import { GISDashboard } from './GISDashboard';
import { ReportMap } from './ReportMap';

export function DashboardRoutes() {
  return (
    <Routes>
      <Route path="/dashboard" element={<HomePage />} />

      <Route path="/dashboard/gis" element={<GISDashboard />} />

      <Route
        path="/report-map/:fieldID"
        element={<ReportMap />}
      />

      <Route
        path="*"
        element={<Navigate to="/dashboard" replace />}
      />
    </Routes>
  );
}