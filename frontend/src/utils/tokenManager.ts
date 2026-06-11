import type { AuthState, TokenPair } from '../types/auth.types';

const ACCESS_TOKEN_KEY = 'agrisompo.access_token';
const REFRESH_TOKEN_KEY = 'agrisompo.refresh_token';

export function saveTokens(tokens: TokenPair) {
  localStorage.setItem(ACCESS_TOKEN_KEY, tokens.access_token);
  localStorage.setItem(REFRESH_TOKEN_KEY, tokens.refresh_token);
}

export function getAccessToken() {
  return localStorage.getItem(ACCESS_TOKEN_KEY);
}

export function getRefreshToken() {
  return localStorage.getItem(REFRESH_TOKEN_KEY);
}

export function clearTokens() {
  localStorage.removeItem(ACCESS_TOKEN_KEY);
  localStorage.removeItem(REFRESH_TOKEN_KEY);
}

export function getAuthState(): AuthState {
  const accessToken = getAccessToken();
  const refreshToken = getRefreshToken();

  return {
    accessToken,
    refreshToken,
    isAuthenticated: Boolean(accessToken && !isTokenExpired(accessToken)),
  };
}

export function isTokenExpired(token: string) {
  try {
    const [, payload] = token.split('.');
    if (!payload) {
      return true;
    }

    const decoded = JSON.parse(window.atob(payload.replace(/-/g, '+').replace(/_/g, '/'))) as {
      exp?: number;
    };

    if (!decoded.exp) {
      return true;
    }

    return decoded.exp * 1000 <= Date.now();
  } catch {
    return true;
  }
}
