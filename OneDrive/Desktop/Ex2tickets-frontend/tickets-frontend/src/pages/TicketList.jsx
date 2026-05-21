import React, { useState, useEffect } from 'react';
import { useNavigate } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';
import { ticketService } from '../services/ticketService';

// Listado de tickets con filtros - Punto 2 del examen
// Consume GET /api/tickets
// El backend devuelve campos en español: titulo, prioridad, status, categoriaNombre, etc.

const STATUS_COLORS = {
  ABIERTO:   { bg: '#e3f2fd', text: '#1565c0', label: 'Abierto' },
  EN_PROCESO:{ bg: '#fff8e1', text: '#f57f17', label: 'En Proceso' },
  RESUELTO:  { bg: '#e8f5e9', text: '#2e7d32', label: 'Resuelto' },
  CERRADO:   { bg: '#f3e5f5', text: '#6a1b9a', label: 'Cerrado' },
};

const PRIORITY_COLORS = {
  BAJA:     { bg: '#e8f5e9', text: '#2e7d32', label: 'Baja' },
  MEDIA:    { bg: '#fff8e1', text: '#f57f17', label: 'Media' },
  ALTA:     { bg: '#fce4ec', text: '#c62828', label: 'Alta' },
  CRITICA:  { bg: '#ffebee', text: '#b71c1c', label: '🔥 Crítica' },
};

const TicketList = () => {
  const navigate = useNavigate();
  const { user, logout } = useAuth();

  const [tickets, setTickets]               = useState([]);
  const [filtered, setFiltered]             = useState([]);
  const [loading, setLoading]               = useState(true);
  const [error, setError]                   = useState('');
  const [searchText, setSearchText]         = useState('');
  const [filterStatus, setFilterStatus]     = useState('');
  const [filterPriority, setFilterPriority] = useState('');

  useEffect(() => { fetchTickets(); }, []);

  useEffect(() => { applyFilters(); }, [tickets, searchText, filterStatus, filterPriority]);

  const fetchTickets = async () => {
    try {
      setLoading(true);
      setError('');
      const data = await ticketService.getAll();
      setTickets(Array.isArray(data) ? data : []);
    } catch (err) {
      setError('Error al cargar los tickets. Verifica que el backend esté activo.');
    } finally {
      setLoading(false);
    }
  };

  const applyFilters = () => {
    let result = [...tickets];
    if (searchText.trim()) {
      const lower = searchText.toLowerCase();
      result = result.filter(
        (t) => t.titulo?.toLowerCase().includes(lower) ||
               t.descripcion?.toLowerCase().includes(lower)
      );
    }
    if (filterStatus)   result = result.filter((t) => t.status === filterStatus);
    if (filterPriority) result = result.filter((t) => t.prioridad === filterPriority);
    setFiltered(result);
  };

  const handleLogout = () => { logout(); navigate('/login'); };

  const formatDate = (dateStr) => {
    if (!dateStr) return '—';
    return new Date(dateStr).toLocaleDateString('es-CO', {
      year: 'numeric', month: 'short', day: 'numeric',
    });
  };

  return (
    <div style={styles.page}>
      <header style={styles.navbar}>
        <div style={styles.navLeft}>
          <span style={{ fontSize: '24px' }}>🎫</span>
          <span style={styles.navTitle}>Sistema de Tickets</span>
        </div>
        <div style={styles.navRight}>
          <span style={styles.navUser}>👤 {user?.username}</span>
          <button onClick={() => navigate('/tickets/new')} style={styles.btnNew}>
            + Nuevo Ticket
          </button>
          <button onClick={handleLogout} style={styles.btnLogout}>
            Cerrar Sesión
          </button>
        </div>
      </header>

      <main style={styles.main}>
        <h2 style={styles.pageTitle}>Listado de Tickets</h2>

        <div style={styles.filterBar}>
          <input
            type="text"
            placeholder="🔍 Buscar por título o descripción..."
            value={searchText}
            onChange={(e) => setSearchText(e.target.value)}
            style={styles.searchInput}
          />
          <select value={filterStatus} onChange={(e) => setFilterStatus(e.target.value)} style={styles.select}>
            <option value="">Todos los estados</option>
            <option value="ABIERTO">Abierto</option>
            <option value="EN_PROCESO">En Proceso</option>
            <option value="RESUELTO">Resuelto</option>
            <option value="CERRADO">Cerrado</option>
          </select>
          <select value={filterPriority} onChange={(e) => setFilterPriority(e.target.value)} style={styles.select}>
            <option value="">Todas las prioridades</option>
            <option value="BAJA">Baja</option>
            <option value="MEDIA">Media</option>
            <option value="ALTA">Alta</option>
            <option value="CRITICA">Crítica</option>
          </select>
          <button onClick={fetchTickets} style={styles.btnRefresh}>🔄 Actualizar</button>
        </div>

        <p style={styles.count}>
          Mostrando <strong>{filtered.length}</strong> de <strong>{tickets.length}</strong> tickets
        </p>

        {loading && <div style={styles.loading}>Cargando tickets...</div>}
        {error   && <div style={styles.error}>{error}</div>}

        {!loading && !error && (
          <div style={styles.tableWrapper}>
            <table style={styles.table}>
              <thead>
                <tr style={styles.thead}>
                  <th style={styles.th}>#</th>
                  <th style={styles.th}>Título</th>
                  <th style={styles.th}>Estado</th>
                  <th style={styles.th}>Prioridad</th>
                  <th style={styles.th}>Categoría</th>
                  <th style={styles.th}>Asignado a</th>
                  <th style={styles.th}>Fecha</th>
                </tr>
              </thead>
              <tbody>
                {filtered.length === 0 ? (
                  <tr>
                    <td colSpan={7} style={styles.empty}>
                      No se encontraron tickets con los filtros aplicados
                    </td>
                  </tr>
                ) : (
                  filtered.map((ticket, idx) => {
                    const st = STATUS_COLORS[ticket.status]     || { bg: '#eee', text: '#333', label: ticket.status };
                    const pr = PRIORITY_COLORS[ticket.prioridad] || { bg: '#eee', text: '#333', label: ticket.prioridad };
                    return (
                      <tr key={ticket.id} style={idx % 2 === 0 ? styles.trEven : styles.trOdd}>
                        <td style={styles.td}>{ticket.id}</td>
                        <td style={{ ...styles.td, fontWeight: '500', maxWidth: '220px' }}>
                          {ticket.titulo}
                        </td>
                        <td style={styles.td}>
                          <span style={{ ...styles.badge, background: st.bg, color: st.text }}>
                            {st.label}
                          </span>
                        </td>
                        <td style={styles.td}>
                          <span style={{ ...styles.badge, background: pr.bg, color: pr.text }}>
                            {pr.label}
                          </span>
                        </td>
                        <td style={styles.td}>{ticket.categoriaNombre || '—'}</td>
                        <td style={styles.td}>
                          {ticket.asignadoAUsername || (
                            <span style={{ color: '#aaa', fontStyle: 'italic' }}>Sin asignar</span>
                          )}
                        </td>
                        <td style={styles.td}>{formatDate(ticket.createdAt)}</td>
                      </tr>
                    );
                  })
                )}
              </tbody>
            </table>
          </div>
        )}
      </main>
    </div>
  );
};

const styles = {
  page: { minHeight: '100vh', background: '#f0f2f5', fontFamily: 'Segoe UI, sans-serif' },
  navbar: {
    background: 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)',
    color: '#fff', padding: '14px 28px',
    display: 'flex', justifyContent: 'space-between', alignItems: 'center',
    boxShadow: '0 2px 8px rgba(0,0,0,0.2)',
  },
  navLeft:  { display: 'flex', alignItems: 'center', gap: '10px' },
  navTitle: { fontSize: '18px', fontWeight: '700' },
  navRight: { display: 'flex', alignItems: 'center', gap: '12px' },
  navUser:  { fontSize: '14px', opacity: 0.9 },
  btnNew: {
    padding: '8px 16px', background: '#fff', color: '#764ba2',
    border: 'none', borderRadius: '8px', fontWeight: '600', cursor: 'pointer',
  },
  btnLogout: {
    padding: '8px 16px', background: 'rgba(255,255,255,0.2)', color: '#fff',
    border: '1px solid rgba(255,255,255,0.4)', borderRadius: '8px', cursor: 'pointer',
  },
  main:      { padding: '28px', maxWidth: '1200px', margin: '0 auto' },
  pageTitle: { margin: '0 0 20px', fontSize: '22px', color: '#1a1a2e' },
  filterBar: {
    display: 'flex', gap: '12px', flexWrap: 'wrap',
    background: '#fff', padding: '16px', borderRadius: '12px',
    boxShadow: '0 2px 8px rgba(0,0,0,0.06)', marginBottom: '16px',
  },
  searchInput: {
    flex: '1', minWidth: '220px', padding: '9px 14px',
    border: '1px solid #ddd', borderRadius: '8px', fontSize: '14px',
  },
  select: {
    padding: '9px 14px', border: '1px solid #ddd',
    borderRadius: '8px', fontSize: '14px', background: '#fff',
  },
  btnRefresh: {
    padding: '9px 16px', background: '#667eea', color: '#fff',
    border: 'none', borderRadius: '8px', cursor: 'pointer', fontWeight: '600',
  },
  count:   { color: '#555', fontSize: '14px', margin: '0 0 12px' },
  loading: { textAlign: 'center', padding: '40px', color: '#666' },
  error: {
    background: '#fff5f5', border: '1px solid #feb2b2',
    color: '#c53030', padding: '14px', borderRadius: '8px',
  },
  tableWrapper: {
    background: '#fff', borderRadius: '12px',
    boxShadow: '0 2px 8px rgba(0,0,0,0.06)', overflow: 'auto',
  },
  table:  { width: '100%', borderCollapse: 'collapse' },
  thead:  { background: '#f7f8fa' },
  th: {
    padding: '13px 16px', textAlign: 'left',
    fontSize: '13px', fontWeight: '600', color: '#555',
    borderBottom: '2px solid #eee',
  },
  td: { padding: '12px 16px', fontSize: '14px', color: '#333', verticalAlign: 'middle' },
  trEven: { background: '#fff' },
  trOdd:  { background: '#fafbfc' },
  badge: {
    display: 'inline-block', padding: '3px 10px',
    borderRadius: '12px', fontSize: '12px', fontWeight: '600',
  },
  empty: { textAlign: 'center', padding: '40px', color: '#999', fontStyle: 'italic' },
};

export default TicketList;
