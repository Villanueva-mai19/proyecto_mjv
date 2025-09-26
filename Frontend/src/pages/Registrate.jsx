import React, { useState } from "react";
import "../styles/registrate.css"; // asegúrate de importarlo
import { createUsuario } from "../servicios/usuariosServicio";

export default function Registrate() {
  const [mensaje, setMensaje] = useState("");

  const registrarUsuario = async (e) => {
    e.preventDefault();

    const data = {
      Nombre: document.getElementById("nombres").value,
      Apellido: document.getElementById("apellidos").value,
      Telefono: Number(document.getElementById("telefono").value),
      Correo: document.getElementById("correo").value,
      Direccion: document.getElementById("direccion").value,
      Contrasena: document.getElementById("contrasena").value,
    };

    // Validar que todos los campos estén llenos
    if (
      !data.Nombre ||
      !data.Apellido ||
      !data.Telefono ||
      !data.Correo ||
      !data.Direccion ||
      !data.Contrasena
    ) {
      setMensaje("❌ Por favor, complete todos los campos");
      return;
    }

    // Validar formato de email
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailRegex.test(data.Correo)) {
      setMensaje("❌ Por favor, ingrese un correo electrónico válido");
      return;
    }

    // Validar longitud de contraseña
    if (data.Contrasena.length < 6) {
      setMensaje("❌ La contraseña debe tener al menos 6 caracteres");
      return;
    }

    try {
    if (true) { // 👉 Cambia esta condición según tu lógica (nuevo o editar)
      // 👉 Llamamos al servicio para crear usuario
      await createUsuario(data);
      alert("Usuario creado correctamente");
    } else {
      // 👉 Si es otro tipo o estamos editando, usa tu lógica actual
      // (puedes hacer un updateUsuario en el servicio)
    }
  } catch (err) {
    console.error("Error al guardar:", err);
    alert("Error al guardar el elemento: " + err.message);
  }
};

  return (
    <div className="registrate-wrapper">
      <nav className="registrate-nav">
        <div className="registrate-logo">
          <img src="../img/Logo.png" alt="Logo MJ" />
          <span className="registrate-brand-name">travel safely</span>
        </div>
        <ul className="registrate-menu">
          <li>
            <a href="/" className="registrate-link">
              Inicio
            </a>
          </li>
        </ul>
      </nav>

      <section className="registrate-form-container">
        <img
          src="../img/mjv.jpeg"
          alt="Logo Empresa"
          className="registrate-img"
        />
        <h2 className="registrate-title">Formulario de Registro</h2>

        <form onSubmit={registrarUsuario} className="registrate-form">
          <label htmlFor="nombres" className="registrate-label">
            Nombres*
          </label>
          <input
            type="text"
            id="nombres"
            name="nombres"
            placeholder="Ej. Juan Carlos"
            required
            className="registrate-input"
          />

          <label htmlFor="apellidos" className="registrate-label">
            Apellidos*
          </label>
          <input
            type="text"
            id="apellidos"
            name="apellidos"
            placeholder="Ej. Pérez García"
            required
            className="registrate-input"
          />

          <label htmlFor="telefono" className="registrate-label">
            Teléfono*
          </label>
          <input
            type="number"
            id="telefono"
            name="telefono"
            placeholder="Ej. 3124567890"
            required
            pattern="[0-9]{7,10}"
            className="registrate-input"
          />

          <label htmlFor="correo" className="registrate-label">
            Correo*
          </label>
          <input
            type="email"
            id="correo"
            name="correo"
            placeholder="Ej. juan@example.com"
            required
            className="registrate-input"
          />

          <label htmlFor="direccion" className="registrate-label">
            Dirección*
          </label>
          <input
            type="text"
            id="direccion"
            name="direccion"
            placeholder="Ej. Calle 45 #10-21"
            required
            className="registrate-input"
          />

          <label htmlFor="contrasena" className="registrate-label">
            Contraseña*
          </label>
          <input
            type="password"
            id="contrasena"
            name="contrasena"
            placeholder="Mínimo 6 caracteres"
            required
            minLength="6"
            className="registrate-input"
          />

          {mensaje && (
            <div
              className={`mensaje ${
                mensaje.includes("✅") ? "exito" : "error"
              }`}
            >
              {mensaje}
            </div>
          )}

          <button type="submit" className="registrate-button">
            REGISTRAR
          </button>
        </form>
      </section>
    </div>
  );
}
