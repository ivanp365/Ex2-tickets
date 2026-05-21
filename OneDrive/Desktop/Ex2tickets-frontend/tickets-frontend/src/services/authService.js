import api from './api';

// Servicio de autenticación
// Consume el endpoint POST /api/auth/login del backend

export const authService = {

  // LOGIN: envía username y password
  // Axios devuelve: response.data = { success, message, data: { token, id, ... } }
  // Por eso en AuthContext accedemos a response.data.data.token
  login: async (username, password) => {
    const response = await api.post('/auth/login', { username, password });
    return response.data; // { success: true, message: "...", data: { token, ... } }
  },

  // LOGOUT: elimina el token del localStorage
  logout: () => {
    localStorage.removeItem('token');
    localStorage.removeItem('user');
  },

  // Verifica si el usuario está autenticado
  isAuthenticated: () => {
    return !!localStorage.getItem('token');
  },

  // Obtiene los datos del usuario guardado
  getCurrentUser: () => {
    const user = localStorage.getItem('user');
    return user ? JSON.parse(user) : null;
  },
};
