import axios from 'axios';
import { getAccessToken } from '../utils/tokenManager';
import type { FieldData, FieldsResponse } from '../types/field';

const gisClient = axios.create({
  baseURL: 'http://localhost:8083',
  headers: {
    'Content-Type': 'application/json',
  },
});

gisClient.interceptors.request.use((config) => {
  const token = getAccessToken();
  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  return config;
});


export const gisService = {
  getFields: () => gisClient.get<FieldsResponse>('/api/fields'),
  //getFields: () => gisClient.get<FieldData[]>('/api/fields'),
  getFieldsGeoJSON: () => gisClient.get('/api/fields/geojson'),
};
