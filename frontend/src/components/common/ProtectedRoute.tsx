import type { PropsWithChildren } from 'react';
import { Navigate, useLocation } from 'react-router-dom';
import { useAuth } from '../../hooks/useAuth';

export function ProtectedRoute({ children }: PropsWithChildren) {
  const location = useLocation();
  const { isAuthenticated, user } = useAuth();

  if (!isAuthenticated) {
    return <Navigate to="/login" replace state={{ from: location }} />;
  }

  if (location.pathname.startsWith('/customer') && user?.role !== 'farmer') {
    return <Navigate to="/dashboard" replace />;
  }

  if (location.pathname === '/dashboard' && user?.role === 'farmer') {
    return <Navigate to="/customer/dashboard" replace />;
  }

  return <>{children}</>;
}
