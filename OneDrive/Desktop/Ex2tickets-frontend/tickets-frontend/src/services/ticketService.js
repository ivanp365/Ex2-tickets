import api from './api';

// Servicio de tickets
// El backend devuelve siempre: { success, message, data: ... }

export const ticketService = {

  getAll: async () => {
    const response = await api.get('/tickets');
    return response.data.data;
  },

  getById: async (id) => {
    const response = await api.get(`/tickets/${id}`);
    return response.data.data;
  },

  // POST /api/tickets — campos en español según el backend
  create: async (ticketData) => {
    const response = await api.post('/tickets', {
      titulo:      ticketData.titulo,
      descripcion: ticketData.descripcion,
      prioridad:   ticketData.prioridad,
      categoriaId: ticketData.categoriaId,
    });
    return response.data.data;
  },

  updateStatus: async (id, status) => {
    const response = await api.put(`/tickets/${id}/status`, { status });
    return response.data.data;
  },

  assign: async (id, tecnicoId) => {
    const response = await api.put(`/tickets/${id}/assign`, { tecnicoId });
    return response.data.data;
  },
};

// Servicio de categorías
// Prueba /categories primero, si falla prueba /categorias
export const categoryService = {
  getAll: async () => {
    try {
      const response = await api.get('/categorias');
      const data = response.data.data ?? response.data;
      return Array.isArray(data) ? data : [];
    } catch {
      try {
        const response = await api.get('/categorias');
        const data = response.data.data ?? response.data;
        return Array.isArray(data) ? data : [];
      } catch {
        return [];
      }
    }
  },
};
