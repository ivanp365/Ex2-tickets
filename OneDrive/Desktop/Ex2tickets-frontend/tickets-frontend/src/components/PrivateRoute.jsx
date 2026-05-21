import React from 'react';
import { Navigate } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';

// Componente que protege rutas privadas
// Si el usuario NO está autenticado, lo redirige al login
// Si SÍ está autenticado, renderiza el componente hijo

const PrivateRoute = ({ children }) => {
  const { isAuthenticated } = useAuth();

  if (!isAuthenticated) {
    // Redirige a /login si no hay sesión activa
    return <Navigate to="/login" replace />;
  }

  return children;
};

export default PrivateRoute;
