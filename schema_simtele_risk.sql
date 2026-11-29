-- ============================================================================
-- SIMTELE-RISK — Esquema Relacional SQL (Entrega Final Semana 3)
-- Proyecto: Plataforma Integrada de Métodos Numéricos (INF-373, UMSA)
-- Autora: Patzi Tarquino Lesly Ariadna (C.I. 9099583)
-- ============================================================================

CREATE TABLE IF NOT EXISTS caso_estudio (
    id_caso INTEGER PRIMARY KEY AUTOINCREMENT,
    codigo VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(120) NOT NULL,
    descripcion TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS escenario (
    id_escenario INTEGER PRIMARY KEY AUTOINCREMENT,
    codigo VARCHAR(30) NOT NULL UNIQUE,
    nombre VARCHAR(80) NOT NULL,
    descripcion TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS simulacion (
    id_simulacion INTEGER PRIMARY KEY AUTOINCREMENT,
    id_caso INTEGER NOT NULL,
    id_escenario INTEGER NOT NULL,
    fecha_ejecucion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    parametros_json TEXT NOT NULL,
    tolerancia DOUBLE PRECISION DEFAULT 1e-8,
    observaciones TEXT,
    FOREIGN KEY (id_caso) REFERENCES caso_estudio(id_caso),
    FOREIGN KEY (id_escenario) REFERENCES escenario(id_escenario)
);

CREATE TABLE IF NOT EXISTS ejecucion_metodo (
    id_ejecucion INTEGER PRIMARY KEY AUTOINCREMENT,
    id_simulacion INTEGER NOT NULL,
    familia_metodo VARCHAR(50) NOT NULL,
    nombre_metodo VARCHAR(80) NOT NULL,
    iteraciones INTEGER,
    convergio BOOLEAN DEFAULT 1,
    FOREIGN KEY (id_simulacion) REFERENCES simulacion(id_simulacion) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS iteracion_resultado (
    id_iteracion INTEGER PRIMARY KEY AUTOINCREMENT,
    id_ejecucion INTEGER NOT NULL,
    numero_paso INTEGER NOT NULL,
    valor_aproximado DOUBLE PRECISION NOT NULL,
    error_estimado DOUBLE PRECISION,
    residual DOUBLE PRECISION,
    FOREIGN KEY (id_ejecucion) REFERENCES ejecucion_metodo(id_ejecucion) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS resultado_resumen (
    id_resumen INTEGER PRIMARY KEY AUTOINCREMENT,
    id_simulacion INTEGER NOT NULL,
    metrica VARCHAR(80) NOT NULL,
    valor_calculado DOUBLE PRECISION NOT NULL,
    valor_referencia DOUBLE PRECISION,
    error_absoluto DOUBLE PRECISION,
    error_relativo_pct DOUBLE PRECISION,
    FOREIGN KEY (id_simulacion) REFERENCES simulacion(id_simulacion) ON DELETE CASCADE
);

-- Datos semilla iniciales
INSERT OR IGNORE INTO caso_estudio (codigo, nombre, descripcion) VALUES
('MOD1', 'Detención de Emergencia de Cabinas', 'EDO (RK2/RK4), Integración (Trapecio/Simpson/Romberg) y Raíces (Bisección/Newton/Secante)'),
('MOD2', 'Deterioro Mecánico y Mantenimiento', 'Sistemas Lineales SPD (Jacobi/Gauss-Seidel/LU/Gradiente Conjugado) y Raíces de umbral'),
('MOD3', 'Oscilaciones Transversales por Viento', 'EDO 2do orden (RK2/RK4) e Integración de energía acumulada'),
('MOD4', 'Reconstrucción de Señales de Sensores', 'Interpolación (Lagrange/Newton/Splines Cúbicos) y cruces de umbral');

INSERT OR IGNORE INTO escenario (codigo, nombre, descripcion) VALUES
('NORMAL', 'Escenario Normal', 'Condiciones nominales estables con referencia analítica o fina'),
('ESTRES', 'Escenario de Estrés', 'Condiciones exigentes, ruido, resonancia o pasos gruesos'),
('MAL_CONDICIONADO', 'Escenario Mal Condicionado', 'Matriz de Hilbert H4, sistema rígido explícito y fenómeno de Runge');
