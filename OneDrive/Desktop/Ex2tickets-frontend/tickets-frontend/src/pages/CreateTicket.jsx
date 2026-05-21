import React, { useState, useEffect } from 'react';
import { useNavigate } from 'react-router-dom';
import { ticketService, categoryService } from '../services/ticketService';

// Formulario para crear ticket - Punto 3 del examen
// Consume POST /api/tickets y GET /api/categories

const CreateTicket = () => {
  const navigate = useNavigate();

  const [form, setForm] = useState({
    titulo:      '',
    descripcion: '',
    prioridad:   'MEDIA',
    categoriaId: '',
  });

  const [categories, setCategories]   = useState([]);
  const [loading, setLoading]         = useState(false);
  const [loadingCats, setLoadingCats] = useState(true);
  const [error, setError]             = useState('');
  const [success, setSuccess]         = useState('');
  const [errors, setErrors]           = useState({});

  useEffect(() => { fetchCategories(); }, []);

  const fetchCategories = async () => {
    try {
      const data = await categoryService.getAll();
      setCategories(Array.isArray(data) ? data : []);
    } catch (err) {
      console.error('Error cargando categorías:', err);
      setCategories([]);
    } finally {
      setLoadingCats(false);
    }
  };

  const handleChange = (e) => {
    const { name, value } = e.target;
    setForm((prev) => ({ ...prev, [name]: value }));
    setErrors((prev) => ({ ...prev, [name]: '' }));
  };

  const validate = () => {
    const newErrors = {};
    if (!form.titulo.trim())
      newErrors.titulo = 'El título es obligatorio';
    else if (form.titulo.trim().length < 5)
      newErrors.titulo = 'El título debe tener al menos 5 caracteres';

    if (!form.descripcion.trim())
      newErrors.descripcion = 'La descripción es obligatoria';
    else if (form.descripcion.trim().length < 10)
      newErrors.descripcion = 'La descripción debe tener al menos 10 caracteres';

    if (!form.categoriaId)
      newErrors.categoriaId = 'Debes seleccionar una categoría';

    return newErrors;
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setError('');
    setSuccess('');

    const validationErrors = validate();
    if (Object.keys(validationErrors).length > 0) {
      setErrors(validationErrors);
      return;
    }

    setLoading(true);
    try {
      const newTicket = await ticketService.create({
        titulo:      form.titulo.trim(),
        descripcion: form.descripcion.trim(),
        prioridad:   form.prioridad,
        categoriaId: parseInt(form.categoriaId),
      });
      setSuccess(`✅ Ticket #${newTicket.id} creado exitosamente`);
      setTimeout(() => navigate('/tickets'), 1500);
    } catch (err) {
      setError(err.response?.data?.message || 'Error al crear el ticket. Intenta de nuevo.');
    } finally {
      setLoading(false);
    }
  };

  const PRIORITY_LABELS = {
    BAJA:    '🟢 Baja',
    MEDIA:   '🟡 Media',
    ALTA:    '🔴 Alta',
    CRITICA: '🔥 Crítica',
  };

  const PRIORITY_PREVIEW = {
    BAJA:    { background: '#e8f5e9', color: '#2e7d32' },
    MEDIA:   { background: '#fff8e1', color: '#f57f17' },
    ALTA:    { background: '#fce4ec', color: '#c62828' },
    CRITICA: { background: '#ffebee', color: '#b71c1c' },
  };

  return (
    <div style={styles.page}>
      <header style={styles.navbar}>
        <span style={{ fontSize: '20px' }}>🎫</span>
        <span style={styles.navTitle}>Sistema de Tickets</span>
      </header>

      <main style={styles.main}>
        <div style={styles.card}>
          <div style={styles.cardHeader}>
            <button onClick={() => navigate('/tickets')} style={styles.backBtn}>
              ← Volver
            </button>
            <h2 style={styles.cardTitle}>Crear Nuevo Ticket</h2>
            <p style={styles.cardSubtitle}>
              Completa el formulario para registrar un nuevo ticket de soporte
            </p>
          </div>

          {error   && <div style={styles.errorMsg}>{error}</div>}
          {success && <div style={styles.successMsg}>{success}</div>}

          <form onSubmit={handleSubmit} style={styles.form}>

            {/* Título */}
            <div style={styles.field}>
              <label style={styles.label}>Título <span style={styles.required}>*</span></label>
              <input
                type="text"
                name="titulo"
                value={form.titulo}
                onChange={handleChange}
                placeholder="Ej: Error al iniciar sesión en el sistema"
                style={{ ...styles.input, borderColor: errors.titulo ? '#e53e3e' : '#e1e5e9' }}
                maxLength={100}
              />
              {errors.titulo && <span style={styles.fieldError}>{errors.titulo}</span>}
              <span style={styles.charCount}>{form.titulo.length}/100</span>
            </div>

            {/* Descripción */}
            <div style={styles.field}>
              <label style={styles.label}>Descripción <span style={styles.required}>*</span></label>
              <textarea
                name="descripcion"
                value={form.descripcion}
                onChange={handleChange}
                placeholder="Describe el problema con el mayor detalle posible..."
                rows={5}
                style={{ ...styles.input, resize: 'vertical', borderColor: errors.descripcion ? '#e53e3e' : '#e1e5e9' }}
                maxLength={500}
              />
              {errors.descripcion && <span style={styles.fieldError}>{errors.descripcion}</span>}
              <span style={styles.charCount}>{form.descripcion.length}/500</span>
            </div>

            {/* Prioridad + Categoría */}
            <div style={styles.row}>
              <div style={{ ...styles.field, flex: 1 }}>
                <label style={styles.label}>Prioridad <span style={styles.required}>*</span></label>
                <select name="prioridad" value={form.prioridad} onChange={handleChange} style={styles.select}>
                  <option value="BAJA">🟢 Baja</option>
                  <option value="MEDIA">🟡 Media</option>
                  <option value="ALTA">🔴 Alta</option>
                  <option value="CRITICA">🔥 Crítica</option>
                </select>
              </div>

              <div style={{ ...styles.field, flex: 1 }}>
                <label style={styles.label}>Categoría <span style={styles.required}>*</span></label>
                <select
                  name="categoriaId"
                  value={form.categoriaId}
                  onChange={handleChange}
                  style={{ ...styles.select, borderColor: errors.categoriaId ? '#e53e3e' : '#e1e5e9' }}
                  disabled={loadingCats}
                >
                  <option value="">
                    {loadingCats ? 'Cargando...' : categories.length === 0 ? 'Sin categorías disponibles' : 'Selecciona una categoría'}
                  </option>
                  {categories.map((cat) => (
                    <option key={cat.id} value={cat.id}>
                      {cat.nombre || cat.name}
                    </option>
                  ))}
                </select>
                {errors.categoriaId && <span style={styles.fieldError}>{errors.categoriaId}</span>}
              </div>
            </div>

            {/* Vista previa prioridad */}
            <div style={styles.preview}>
              <span style={{ color: '#666', marginRight: '8px' }}>Vista previa: </span>
              <span style={{ ...styles.badge, ...(PRIORITY_PREVIEW[form.prioridad] || {}) }}>
                {PRIORITY_LABELS[form.prioridad]}
              </span>
            </div>

            {/* Botones */}
            <div style={styles.actions}>
              <button type="button" onClick={() => navigate('/tickets')} style={styles.btnCancel}>
                Cancelar
              </button>
              <button type="submit" style={styles.btnSubmit} disabled={loading}>
                {loading ? '⏳ Creando ticket...' : '✅ Crear Ticket'}
              </button>
            </div>
          </form>
        </div>
      </main>
    </div>
  );
};

const styles = {
  page:       { minHeight: '100vh', background: '#f0f2f5', fontFamily: 'Segoe UI, sans-serif' },
  navbar:     { background: 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)', color: '#fff', padding: '14px 28px', display: 'flex', alignItems: 'center', gap: '10px', boxShadow: '0 2px 8px rgba(0,0,0,0.2)' },
  navTitle:   { fontSize: '18px', fontWeight: '700' },
  main:       { padding: '28px', maxWidth: '700px', margin: '0 auto' },
  card:       { background: '#fff', borderRadius: '16px', boxShadow: '0 4px 20px rgba(0,0,0,0.08)', padding: '32px' },
  cardHeader: { marginBottom: '28px' },
  backBtn:    { background: 'none', border: 'none', color: '#667eea', cursor: 'pointer', fontSize: '14px', fontWeight: '600', padding: 0, marginBottom: '12px' },
  cardTitle:  { margin: '0 0 6px', fontSize: '22px', color: '#1a1a2e' },
  cardSubtitle: { margin: 0, color: '#666', fontSize: '14px' },
  errorMsg:   { background: '#fff5f5', border: '1px solid #feb2b2', color: '#c53030', padding: '12px 16px', borderRadius: '8px', marginBottom: '20px' },
  successMsg: { background: '#f0fff4', border: '1px solid #9ae6b4', color: '#276749', padding: '12px 16px', borderRadius: '8px', marginBottom: '20px' },
  form:       { display: 'flex', flexDirection: 'column', gap: '22px' },
  field:      { display: 'flex', flexDirection: 'column', gap: '6px' },
  label:      { fontSize: '14px', fontWeight: '600', color: '#333' },
  required:   { color: '#e53e3e' },
  input:      { padding: '11px 14px', border: '2px solid #e1e5e9', borderRadius: '8px', fontSize: '15px', outline: 'none', fontFamily: 'inherit' },
  select:     { padding: '11px 14px', border: '2px solid #e1e5e9', borderRadius: '8px', fontSize: '15px', background: '#fff', outline: 'none' },
  fieldError: { fontSize: '12px', color: '#e53e3e' },
  charCount:  { fontSize: '11px', color: '#aaa', textAlign: 'right' },
  row:        { display: 'flex', gap: '16px', flexWrap: 'wrap' },
  preview:    { padding: '12px 16px', background: '#f7f8fa', borderRadius: '8px', fontSize: '14px' },
  badge:      { display: 'inline-block', padding: '4px 12px', borderRadius: '12px', fontSize: '13px', fontWeight: '600' },
  actions:    { display: 'flex', gap: '12px', justifyContent: 'flex-end', marginTop: '8px' },
  btnCancel:  { padding: '11px 24px', background: '#fff', border: '2px solid #ddd', borderRadius: '8px', fontSize: '15px', cursor: 'pointer', color: '#555' },
  btnSubmit:  { padding: '11px 28px', background: 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)', color: '#fff', border: 'none', borderRadius: '8px', fontSize: '15px', fontWeight: '600', cursor: 'pointer' },
};

export default CreateTicket;
