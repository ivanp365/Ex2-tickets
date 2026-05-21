import React, { createContext, useContext, useState } from 'react';
import { authService } from '../services/authService';

// Contexto global de autenticación
// Permite que cualquier componente sepa si el usuario está logueado
const AuthContext = createContext(null);

export const AuthProvider = ({ children }) => {
  const [user, setUser] = useState(() => {
    // Al iniciar la app, recupera el usuario guardado en localStorage
    return authService.getCurrentUser();
  });

  // Función de login: guarda token y datos del usuario
  const login = async (username, password) => {
    const response = await authService.login(username, password);

    // El backend devuelve: { success: true, message: "...", data: { token, id, username, ... } }
    // El token y los datos del usuario están dentro de response.data
    const payload = response.data;
    const token = payload.token;

    // Guarda el JWT en localStorage
    localStorage.setItem('token', token);

    // Guarda los datos del usuario
    const userData = {
      id: payload.id,
      username: payload.username,
      email: payload.email,
      nombre: payload.nombre,
      apellido: payload.apellido,
      role: payload.role,
    };
    localStorage.setItem('user', JSON.stringify(userData));
    setUser(userData);
    return response;
  };

  // Función de logout: limpia todo
  const logout = () => {
    authService.logout();
    setUser(null);
  };

  return (
    <AuthContext.Provider value={{ user, login, logout, isAuthenticated: !!user }}>
      {children}
    </AuthContext.Provider>
  );
};

// Hook personalizado para usar el contexto fácilmente
export const useAuth = () => {
  const context = useContext(AuthContext);
  if (!context) throw new Error('useAuth debe usarse dentro de AuthProvider');
  return context;
};
