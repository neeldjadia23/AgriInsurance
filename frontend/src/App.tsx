import { Navigate, Route, BrowserRouter as Router, Routes } from 'react-router-dom';
import { AuthProvider } from './hooks/useAuth';
import { LoginPage } from './components/auth/LoginPage';
import { ProtectedRoute } from './components/common/ProtectedRoute';
import { Layout } from './components/common/Layout';
import { HomePage } from './components/dashboard/HomePage';
import { GISDashboard } from './components/dashboard/GISDashboard';
import CustomerDashboard from "./pages/customer/CustomerDashboard";
import PoliciesPage from "./pages/customer/PoliciesPage";
import ClaimsPage from "./pages/customer/ClaimsPage";
import ClaimDetailsPage from "./pages/customer/ClaimDetailsPage";
import CreateClaimPage from "./pages/customer/CreateClaimPage";
import NotificationPage from "./pages/customer/NotificationPage";
import ProfilePage from "./pages/customer/ProfilePage";
import CustomerLayout from "./components/customer/CustomerLayout";
import ReportsPage from "./pages/customer/ReportsPage";
import PolicyDetailsPage from "./pages/customer/PolicyDetailsPage";
function App() {
  return (
    <AuthProvider>
      <Router>
        <Routes>
          <Route path="/login" element={<LoginPage />} />
          <Route
            path="/"
            element={
              <ProtectedRoute>
                <Layout />
              </ProtectedRoute>
            }
          >
            <Route index element={<Navigate to="/dashboard" replace />} />
            <Route path="dashboard" element={<HomePage />} />
            <Route path="dashboard/gis" element={<GISDashboard />} />
            {/* <Route
              path="customer"
              element={<CustomerLayout />}
            ></Route>
            <Route
              path="customer/dashboard"
              element={<CustomerDashboard />}
            />
            <Route path="customer/policies" element={<PoliciesPage />} />
            <Route
              path="customer/claims"
              element={<ClaimsPage />}
            />
            <Route
              path="customer/profile"
              element={<ProfilePage />}
            />
            <Route
              path="customer/claims/:id"
              element={<ClaimDetailsPage />}
            />
            <Route
              path="customer/claims/new"
              element={<CreateClaimPage />}
            />
            <Route
              path="customer/notifications"
              element={<NotificationPage />}
            /> */}
            <Route
              path="customer"
              element={<CustomerLayout />}
            >

              <Route
                path="dashboard"
                element={<CustomerDashboard />}
              />

              <Route
                path="policies"
                element={<PoliciesPage />}
              />

              <Route
                path="claims"
                element={<ClaimsPage />}
              />

              <Route
                path="claims/new"
                element={<CreateClaimPage />}
              />

              <Route
                path="claims/:id"
                element={<ClaimDetailsPage />}
              />

              <Route
        path="reports"
        element={<ReportsPage />}
    />
<Route
    path="policies/:id"
    element={<PolicyDetailsPage />}
/>
              <Route
                path="notifications"
                element={<NotificationPage />}
              />

              <Route
                path="profile"
                element={<ProfilePage />}
              />

            </Route>
          </Route>
          <Route path="*" element={<Navigate to="/dashboard" replace />} />
        </Routes>
      </Router>
    </AuthProvider>
  );
}

export default App;
