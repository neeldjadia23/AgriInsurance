import { Navigate, Route, BrowserRouter as Router, Routes } from 'react-router-dom';
import { AuthProvider } from './hooks/useAuth';

import { LoginPage } from './components/auth/LoginPage';
import { ProtectedRoute } from './components/common/ProtectedRoute';
import { Layout } from './components/common/Layout';

import { HomePage } from './components/dashboard/HomePage';
import { GISDashboard } from './components/dashboard/GISDashboard';
import { ReportMap } from './components/dashboard/ReportMap';

function App() {
  return (
    <AuthProvider>
      <Router>
        <Routes>

          {/* Public Routes */}
          <Route path="/login" element={<LoginPage />} />

          <Route
            path="/report-map"
            element={<ReportMap />}
          />

          {/* Protected Routes */}
          <Route
            path="/"
            element={
              <ProtectedRoute>
                <Layout />
              </ProtectedRoute>
            }
          >
            <Route
              index
              element={<Navigate to="/dashboard" replace />}
            />

            <Route
              path="dashboard"
              element={<HomePage />}
            />

            <Route
              path="dashboard/gis"
              element={<GISDashboard />}
            />
          </Route>

          <Route
            path="*"
            element={<Navigate to="/dashboard" replace />}
          />

        </Routes>
      </Router>
    </AuthProvider>
  );
}

export default App;