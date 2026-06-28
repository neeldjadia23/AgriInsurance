import axios from "axios";

export const customerApi = axios.create({
  baseURL: "http://localhost:8004/api/customer",
  headers: {
    "Content-Type": "application/json",
  },
});