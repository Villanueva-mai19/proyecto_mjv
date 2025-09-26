import axios from "axios";

const api = axios.create({
  baseURL:"http://localhost:3000", // Backend NestJS
  headers: {
    "Content-Type": "application/json",
  },
  withCredentials: false,
});

export default api;
