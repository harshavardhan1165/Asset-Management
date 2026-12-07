import axios, { AxiosError } from "axios";

const BASE_URL = import.meta.env.VITE_API_URL || "http://localhost:5000/api";
const TOKEN_KEY = "assetflow_token";

export const apiClient = axios.create({
  baseURL: BASE_URL,
  headers: {
    "Content-Type": "application/json",
  },
  withCredentials: true,
  timeout: 15000,
});

// Request Interceptor: Attach Bearer token fallback for cross-origin HTTP deployments
apiClient.interceptors.request.use((config) => {
  const token = sessionStorage.getItem(TOKEN_KEY);
  if (token && config.headers) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  return config;
});

// Response Interceptor: Store/clear token and catch 401 Unauthenticated
apiClient.interceptors.response.use(
  (response) => {
    const url = response.config?.url || "";
    if (url.includes("/auth/login") || url.includes("/auth/register")) {
      const token = response.data?.data?.token;
      if (token) {
        sessionStorage.setItem(TOKEN_KEY, token);
      }
    } else if (url.includes("/auth/logout")) {
      sessionStorage.removeItem(TOKEN_KEY);
    }
    return response;
  },
  (error: AxiosError) => {
    const url = error.config?.url || "";
    if (url.includes("/auth/logout")) {
      sessionStorage.removeItem(TOKEN_KEY);
    }
    if (error.response?.status === 401) {
      if (!url.includes("/auth/login") && !url.includes("/auth/register")) {
        sessionStorage.removeItem(TOKEN_KEY);
      }
      const isAuthUrl =
        url.includes("/auth/login") ||
        url.includes("/auth/register") ||
        url.includes("/auth/me");
      if (!isAuthUrl) {
        window.dispatchEvent(new CustomEvent("assetflow:unauthorized"));
      }
    }
    return Promise.reject(error);
  }
);
