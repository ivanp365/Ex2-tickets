import React, { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';

// Pantalla de inicio de sesión - Punto 1 del examen
// Consume POST /api/auth/login, guarda el JWT y redirige al dashboard

const Login = () => {
  const navigate = useNavigate();
  const { login } = useAuth();

  // Estado del formulario
  const [form, setForm] = useState({ username: '', password: '' });
  const [error, setError] = useState('');
  const [loading, setLoading] = useState(false);

  // Maneja cambios en los inputs
  const handleChange = (e) => {
    setForm({ ...form, [e.target.name]: e.target.value });
    setError(''); // limpia el error al escribir
  };

  // Maneja el envío del formulario
  const handleSubmit = async (e) => {
    e.preventDefault();
    setLoading(true);
    setError('');

    try {
      // Llama al servicio de login (POST /api/auth/login)
      await login(form.username, form.password);
      // Si el login es exitoso, redirige al listado de tickets
      navigate('/tickets');
    } catch (err) {
      // Muestra mensaje de error si las credenciales son incorrectas
      setError(
        err.response?.data?.message || 'Usuario o contraseña incorrectos'
      );
    } finally {
      setLoading(false);
    }
  };

  return (
    <div style={styles.container}>
      <div style={styles.card}>
        {/* Encabezado */}
        <div style={styles.header}>
          <div style={styles.icon}>🎫</div>
          <h1 style={styles.title}>Sistema de Tickets</h1>
          <p style={styles.subtitle}>Ingresa tus credenciales para continuar</p>
        </div>

        {/* Formulario */}
        <form onSubmit={handleSubmit} style={styles.form}>
          <div style={styles.field}>
            <label style={styles.label}>Usuario</label>
            <input
              type="text"
              name="username"
              value={form.username}
              onChange={handleChange}
              placeholder="Ingresa tu usuario"
              style={styles.input}
              required
              autoFocus
            />
          </div>

          <div style={styles.field}>
            <label style={styles.label}>Contraseña</label>
            <input
              type="password"
              name="password"
              value={form.password}
              onChange={handleChange}
              placeholder="Ingresa tu contraseña"
              style={styles.input}
              required
            />
          </div>

          {/* Mensaje de error */}
          {error && <div style={styles.error}>{error}</div>}

          {/* Botón de submit */}
          <button type="submit" style={styles.button} disabled={loading}>
            {loading ? 'Ingresando...' : 'Iniciar Sesión'}
          </button>
        </form>

        {/* Credenciales de prueba */}
        <div style={styles.hint}>
          <p style={{ margin: 0, fontSize: '12px', color: '#888' }}>
            💡 Usuario de prueba: <strong>admin</strong> / <strong>admin123</strong>
          </p>
        </div>
      </div>
    </div>
  );
};

// Estilos en línea para mantener todo en un solo archivo
const styles = {
  container: {
    minHeight: '100vh',
    display: 'flex',
    alignItems: 'center',
    justifyContent: 'center',
    background: 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)',
    padding: '20px',
  },
  card: {
    background: '#fff',
    borderRadius: '16px',
    padding: '40px',
    width: '100%',
    maxWidth: '420px',
    boxShadow: '0 20px 60px rgba(0,0,0,0.2)',
  },
  header: {
    textAlign: 'center',
    marginBottom: '32px',
  },
  icon: {
    fontSize: '48px',
    marginBottom: '12px',
  },
  title: {
    margin: '0 0 8px',
    fontSize: '24px',
    fontWeight: '700',
    color: '#1a1a2e',
  },
  subtitle: {
    margin: 0,
    color: '#666',
    fontSize: '14px',
  },
  form: {
    display: 'flex',
    flexDirection: 'column',
    gap: '20px',
  },
  field: {
    display: 'flex',
    flexDirection: 'column',
    gap: '6px',
  },
  label: {
    fontSize: '14px',
    fontWeight: '600',
    color: '#333',
  },
  input: {
    padding: '12px 16px',
    border: '2px solid #e1e5e9',
    borderRadius: '8px',
    fontSize: '15px',
    outline: 'none',
    transition: 'border-color 0.2s',
  },
  error: {
    background: '#fff5f5',
    border: '1px solid #feb2b2',
    color: '#c53030',
    padding: '10px 14px',
    borderRadius: '8px',
    fontSize: '14px',
  },
  button: {
    padding: '13px',
    background: 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)',
    color: '#fff',
    border: 'none',
    borderRadius: '8px',
    fontSize: '16px',
    fontWeight: '600',
    cursor: 'pointer',
    marginTop: '4px',
  },
  hint: {
    marginTop: '20px',
    padding: '12px',
    background: '#f7f8fa',
    borderRadius: '8px',
    textAlign: 'center',
  },
};

export default Login;
