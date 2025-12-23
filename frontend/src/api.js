// src/api.js
import axios from 'axios';
import API_BASE_URL from "./ApiConfig.js";

const api = axios.create({
  baseURL: `${API_BASE_URL}/api`,  // ✅ note the /api here
});

export const setAuthToken = (token) => {
  if (token) {
    api.defaults.headers.common['Authorization'] = `Bearer ${token}`;
  } else {
    delete api.defaults.headers.common['Authorization'];
  }
};

export default api;
