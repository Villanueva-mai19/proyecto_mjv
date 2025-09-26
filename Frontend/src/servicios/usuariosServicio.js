import api from "../api/apiConnection";

export const getUsuarios = () => api.get("/usuarios");

export const getUsuarioById = (id) => api.get(`/usuarios/${id}`);

export const createUsuario = async (usuarioData) => {
  try {
    const response = await api.post("/usuarios", usuarioData);
    return response.data;
  } catch (error) {
    console.error("Error al crear usuario:", error);
    throw error;
  }
};

export const updateUsuario = (id, usuarioData) => api.put(`/usuarios/${id}`, usuarioData);

export const deleteUsuario = (id) => api.delete(`/usuarios/${id}`);
