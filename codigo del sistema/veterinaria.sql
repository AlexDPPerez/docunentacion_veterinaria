-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 18-04-2026 a las 18:48:31
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `veterinaria`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alta_medica`
--

CREATE TABLE `alta_medica` (
  `alta_id` int(11) NOT NULL,
  `consulta_id` int(11) NOT NULL,
  `fecha` datetime NOT NULL,
  `estado_final` varchar(50) NOT NULL,
  `recomendaciones` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `antecedente`
--

CREATE TABLE `antecedente` (
  `antecedente_id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL COMMENT 'Ejem: "Alergia a penicilina", "Cirugía previa"',
  `tipo` varchar(50) NOT NULL COMMENT 'Ejem: "medico", "quirurgico"',
  `descripcion` text NOT NULL,
  `is_active` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cirugia`
--

CREATE TABLE `cirugia` (
  `cirugia_id` int(11) NOT NULL,
  `consulta_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `fecha_hora` datetime NOT NULL,
  `tipo` varchar(100) NOT NULL,
  `descripcion` text NOT NULL COMMENT 'Ejem: "Se realizará una orquidectomía bilateral (esterilización) bajo anestesia general inhalatoria. El paciente requiere monitoreo constante por ser braquicéfalo. Preparar instrumental de tejidos blandos."',
  `resultado` text DEFAULT NULL COMMENT 'Ejem: "Cirugía exitosa. Se encontró una pequeña hernia umbilical no detectada previamente y se procedió a su corrección. No hubo hemorragias significativas. Frecuencia cardíaca estable durante todo el procedimiento. El paciente despertó a los 15 minutos de retirar la anestesia."',
  `complicaciones` text DEFAULT NULL COMMENT 'Ejem: "El paciente presentó una reacción alérgica leve al agente anestésico al inicio del procedimiento (erupción cutánea). Se administró antihistamínico de inmediato y se estabilizó antes de continuar."'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cita`
--

CREATE TABLE `cita` (
  `cita_id` int(11) NOT NULL,
  `mascota_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `fecha_hora` datetime NOT NULL,
  `motivo` varchar(50) NOT NULL,
  `estado` varchar(20) NOT NULL DEFAULT 'pendiente',
  `notas` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `cliente_id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `cedula` varchar(20) NOT NULL,
  `telefono` varchar(30) NOT NULL,
  `email` varchar(50) NOT NULL,
  `direccion` varchar(255) NOT NULL,
  `fecha_ingreso` date NOT NULL,
  `is_active` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente_mascota`
--

CREATE TABLE `cliente_mascota` (
  `cliente_mascota_id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `mascota_id` int(11) NOT NULL,
  `parentesco` varchar(30) NOT NULL,
  `es_principal` tinyint(1) NOT NULL,
  `fecha_inicio` datetime NOT NULL,
  `is_active` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `consulta`
--

CREATE TABLE `consulta` (
  `consulta_id` int(11) NOT NULL,
  `cita_id` int(11) DEFAULT NULL,
  `fecha_hora` datetime NOT NULL,
  `peso` decimal(5,2) NOT NULL,
  `temperatura` decimal(4,1) NOT NULL,
  `motivo` varchar(255) NOT NULL,
  `diagnostico` text NOT NULL,
  `observaciones` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `consulta_sintoma`
--

CREATE TABLE `consulta_sintoma` (
  `consulta_sintoma_id` int(11) NOT NULL,
  `id_consulta` int(11) NOT NULL,
  `id_sintoma` int(11) NOT NULL,
  `detalle` text NOT NULL COMMENT 'Ejem: "3 episodios en 24h"'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `especie`
--

CREATE TABLE `especie` (
  `especie_id` int(11) NOT NULL,
  `nombre` varchar(30) NOT NULL,
  `descripcion` text NOT NULL,
  `is_active` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `examen`
--

CREATE TABLE `examen` (
  `examen_id` int(11) NOT NULL,
  `conulta_id` int(11) NOT NULL,
  `tipo` varchar(30) NOT NULL COMMENT 'Ejem: "Hematología completa"',
  `descripcion` text DEFAULT NULL COMMENT 'Ejem: "Revisar niveles de glóbulos blancos por posible infección"',
  `fecha_solicitud` datetime NOT NULL,
  `fecha_resultado` datetime DEFAULT NULL,
  `resultado` text DEFAULT NULL COMMENT 'Ejem: "Leucocitosis leve detectada...".',
  `adjunto_url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `factura`
--

CREATE TABLE `factura` (
  `factura_id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `fecha_hora` datetime NOT NULL,
  `total` decimal(10,0) NOT NULL,
  `estado` enum('pendiente','pagada','anulada','') NOT NULL DEFAULT 'pendiente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `factura_detalle`
--

CREATE TABLE `factura_detalle` (
  `factura_detalle_id` int(11) NOT NULL,
  `factura_id` int(11) NOT NULL,
  `tipo_item` varchar(30) NOT NULL,
  `descripcion` varchar(100) NOT NULL,
  `cantidad` decimal(10,0) NOT NULL,
  `precio_unitario` decimal(10,0) NOT NULL,
  `subtotal` decimal(10,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `hospitalizacion`
--

CREATE TABLE `hospitalizacion` (
  `hospitalizacion_id` int(11) NOT NULL,
  `mascota_id` int(11) NOT NULL,
  `consulta_id` int(11) DEFAULT NULL,
  `fecha_ingreso` datetime NOT NULL,
  `fecha_alta` date DEFAULT NULL,
  `motivo` varchar(30) NOT NULL,
  `estado` varchar(20) NOT NULL,
  `jaula_id` int(11) NOT NULL,
  `hospitalizacion_evolucion_id` int(11) NOT NULL,
  `is_active` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `hospitalizacion_evolucion`
--

CREATE TABLE `hospitalizacion_evolucion` (
  `hospitalizacion_evolucion_id` int(11) NOT NULL,
  `hospitalizacion_id` int(11) NOT NULL,
  `fecha_hora` int(11) NOT NULL,
  `nota` text NOT NULL,
  `usuario_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `hospitalizacion_insumo`
--

CREATE TABLE `hospitalizacion_insumo` (
  `hospitalizacion_insumo_id` int(11) NOT NULL,
  `hospitalizacion_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `cantidad` decimal(10,0) NOT NULL,
  `fecha_hora` datetime NOT NULL,
  `observacion` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `insumo_producto`
--

CREATE TABLE `insumo_producto` (
  `producto_id` int(11) NOT NULL,
  `nombre` varchar(20) NOT NULL,
  `categoria` enum('medico','estetico') NOT NULL,
  `unidad_medida` enum('unidad','ml','mg','') NOT NULL,
  `stock_actual` decimal(10,0) NOT NULL,
  `stock_minimo` decimal(10,0) NOT NULL,
  `precio_compra` decimal(10,0) NOT NULL,
  `precio_venta` decimal(10,0) NOT NULL,
  `is_active` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `jaula`
--

CREATE TABLE `jaula` (
  `jaula_id` int(11) NOT NULL,
  `codigo_nombre` varchar(11) NOT NULL,
  `tamaño` enum('S','M','L','XL') NOT NULL,
  `estado` enum('disponible','ocupada','limpieza','mantenimiento') NOT NULL DEFAULT 'disponible',
  `ultima_limpieza` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mascota`
--

CREATE TABLE `mascota` (
  `mascota_id` int(11) NOT NULL,
  `nombre_mascota` varchar(30) NOT NULL,
  `raza_id` int(30) NOT NULL,
  `sexo` enum('macho','hembra') NOT NULL,
  `color` varchar(30) NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `nota` varchar(300) NOT NULL,
  `imagen_url` varchar(50) DEFAULT NULL,
  `nivel_manejo` enum('bajo','moderado','alto','critico') NOT NULL COMMENT 'La agresividad de la mascota',
  `is_active` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mascota_antecedente`
--

CREATE TABLE `mascota_antecedente` (
  `mascota_antecedente_id` int(11) NOT NULL,
  `mascota_id` int(11) NOT NULL,
  `antecedente_id` int(11) NOT NULL,
  `detalle` text NOT NULL,
  `fecha_registro` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `movimiento_inventario`
--

CREATE TABLE `movimiento_inventario` (
  `movimiento_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `tipo` enum('compra','ajuste positivo','consumo medico','vencimiento','desperdicio','ajuste negativo') NOT NULL,
  `cantidad` decimal(10,0) NOT NULL,
  `fecha_hora` datetime NOT NULL,
  `referencia` varchar(30) NOT NULL COMMENT 'Referencai generada por el tipo de movimiento y el modulo que la efectuo',
  `observacion` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `raza`
--

CREATE TABLE `raza` (
  `raza_id` int(11) NOT NULL,
  `especie_id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `esperanza_vida_media` int(11) NOT NULL,
  `cuidados_especiales` text NOT NULL,
  `is_active` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `servicio_prestado`
--

CREATE TABLE `servicio_prestado` (
  `servicio_prestado_id` int(11) NOT NULL,
  `servicio_tratamiento_id` int(11) NOT NULL,
  `mascota_id` int(11) NOT NULL,
  `consulta_id` int(11) DEFAULT NULL,
  `usuario_id` int(11) NOT NULL,
  `fecha_hora` datetime NOT NULL,
  `estado` enum('en espera','en curso','terminado') NOT NULL,
  `notas` text NOT NULL COMMENT 'Ejem: "Mascota se portó excelente, se aplicó en el consultorio 2".',
  `precio_aplicado` decimal(10,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `servicio_prestado_insumo`
--

CREATE TABLE `servicio_prestado_insumo` (
  `servicio_prestado_insumo_id` int(11) NOT NULL,
  `servicio_prestado_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `cantidad` decimal(10,0) NOT NULL,
  `fecha_hora` datetime NOT NULL,
  `observacion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `servicio_tratamiento`
--

CREATE TABLE `servicio_tratamiento` (
  `servicio_id` int(11) NOT NULL,
  `nombre` varchar(30) NOT NULL COMMENT 'Ejem: "Desparacitacion"',
  `categoria` varchar(30) NOT NULL,
  `descripcion` text NOT NULL COMMENT 'Ejem: "No bañar a la mascota por 48 horas tras la aplicación"',
  `indicaciones_estandar` text NOT NULL,
  `activo` tinyint(1) NOT NULL,
  `precio_base` decimal(10,0) NOT NULL,
  `duracion_estimada_min` int(11) NOT NULL,
  `requiere_insumos` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sintoma`
--

CREATE TABLE `sintoma` (
  `sintoma_id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `descripcion` varchar(50) NOT NULL,
  `is_active` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tratamiento_receta`
--

CREATE TABLE `tratamiento_receta` (
  `tratamiento_id` int(11) NOT NULL,
  `consulta_id` int(11) NOT NULL,
  `indicaciones` text NOT NULL COMMENT 'Ejem: "Dar 1 tableta de Amoxicilina cada 12 horas por 7 días"',
  `fecha_inicio` datetime NOT NULL,
  `fecha_fin` datetime NOT NULL,
  `frecuencia` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `usuario_id` int(11) NOT NULL,
  `username` varchar(30) NOT NULL,
  `email` varchar(30) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` enum('admin','asistente','veterinario','recepcionista','estilista') NOT NULL,
  `is_active` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`usuario_id`, `username`, `email`, `password`, `rol`, `is_active`) VALUES
(1, 'Alex', 'alexdavidp25@gmail.com', '1234', 'admin', 1),
(2, 'pepe', 'pepe@gmail.com', '1234', 'veterinario', 1),
(3, 'Leyxer', 'Leyxer@gmail.com', '1234', 'asistente', 1),
(4, 'Maira', 'maira@gmail.com', '1234', 'veterinario', 0),
(7, 'ggggggggggggggggggggg', 'alexdavid7w7@gmail.com', 'SQLACTACK', 'veterinario', 0),
(8, 'OR = ?', 'HOLAALE@ASD', '123456788999', 'admin', 1),
(9, 'anto', 'tonela@gmail.com', '1234', 'admin', 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `alta_medica`
--
ALTER TABLE `alta_medica`
  ADD PRIMARY KEY (`alta_id`),
  ADD KEY `alta_consulta` (`consulta_id`);

--
-- Indices de la tabla `antecedente`
--
ALTER TABLE `antecedente`
  ADD PRIMARY KEY (`antecedente_id`);

--
-- Indices de la tabla `cirugia`
--
ALTER TABLE `cirugia`
  ADD PRIMARY KEY (`cirugia_id`),
  ADD KEY `cirugia_consulta` (`consulta_id`),
  ADD KEY `cirugia_usuario` (`usuario_id`);

--
-- Indices de la tabla `cita`
--
ALTER TABLE `cita`
  ADD PRIMARY KEY (`cita_id`),
  ADD KEY `mascota_cita` (`mascota_id`),
  ADD KEY `usuario_cita` (`usuario_id`),
  ADD KEY `cliente_cita` (`cliente_id`);

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`cliente_id`),
  ADD UNIQUE KEY `cedula` (`cedula`,`email`);

--
-- Indices de la tabla `cliente_mascota`
--
ALTER TABLE `cliente_mascota`
  ADD PRIMARY KEY (`cliente_mascota_id`),
  ADD KEY `cliente_id` (`cliente_id`,`mascota_id`),
  ADD KEY `mascota_cliente` (`mascota_id`);

--
-- Indices de la tabla `consulta`
--
ALTER TABLE `consulta`
  ADD PRIMARY KEY (`consulta_id`),
  ADD KEY `consulta_cita` (`cita_id`);

--
-- Indices de la tabla `consulta_sintoma`
--
ALTER TABLE `consulta_sintoma`
  ADD PRIMARY KEY (`consulta_sintoma_id`),
  ADD KEY `consulta_sintoma` (`id_sintoma`),
  ADD KEY `consulta_sintoma_consulta` (`id_consulta`);

--
-- Indices de la tabla `especie`
--
ALTER TABLE `especie`
  ADD PRIMARY KEY (`especie_id`);

--
-- Indices de la tabla `examen`
--
ALTER TABLE `examen`
  ADD PRIMARY KEY (`examen_id`),
  ADD KEY `examen_consulta` (`conulta_id`);

--
-- Indices de la tabla `factura`
--
ALTER TABLE `factura`
  ADD PRIMARY KEY (`factura_id`),
  ADD KEY `factura_cliente` (`cliente_id`);

--
-- Indices de la tabla `factura_detalle`
--
ALTER TABLE `factura_detalle`
  ADD PRIMARY KEY (`factura_detalle_id`),
  ADD KEY `factura_detalle_factura` (`factura_id`);

--
-- Indices de la tabla `hospitalizacion`
--
ALTER TABLE `hospitalizacion`
  ADD PRIMARY KEY (`hospitalizacion_id`),
  ADD KEY `mascota_hospitalizacion` (`mascota_id`),
  ADD KEY `jaula_hospitalizacion` (`jaula_id`),
  ADD KEY `consulta_hospitalizacion` (`consulta_id`);

--
-- Indices de la tabla `hospitalizacion_evolucion`
--
ALTER TABLE `hospitalizacion_evolucion`
  ADD PRIMARY KEY (`hospitalizacion_evolucion_id`),
  ADD KEY `hospitalizacion_evolucion` (`hospitalizacion_id`);

--
-- Indices de la tabla `hospitalizacion_insumo`
--
ALTER TABLE `hospitalizacion_insumo`
  ADD PRIMARY KEY (`hospitalizacion_insumo_id`),
  ADD KEY `hospitalizacion_insumo_hospitalizacion` (`hospitalizacion_id`),
  ADD KEY `hozpitalizacion_insumo_producto` (`producto_id`);

--
-- Indices de la tabla `insumo_producto`
--
ALTER TABLE `insumo_producto`
  ADD PRIMARY KEY (`producto_id`);

--
-- Indices de la tabla `jaula`
--
ALTER TABLE `jaula`
  ADD PRIMARY KEY (`jaula_id`);

--
-- Indices de la tabla `mascota`
--
ALTER TABLE `mascota`
  ADD PRIMARY KEY (`mascota_id`),
  ADD KEY `mascota_raza` (`raza_id`);

--
-- Indices de la tabla `mascota_antecedente`
--
ALTER TABLE `mascota_antecedente`
  ADD PRIMARY KEY (`mascota_antecedente_id`),
  ADD KEY `mascota_antecedente` (`mascota_id`),
  ADD KEY `mascota_antecedente_antecedente` (`antecedente_id`);

--
-- Indices de la tabla `movimiento_inventario`
--
ALTER TABLE `movimiento_inventario`
  ADD PRIMARY KEY (`movimiento_id`),
  ADD KEY `movimiendo_producto` (`producto_id`),
  ADD KEY `movimiento_usuario` (`usuario_id`);

--
-- Indices de la tabla `raza`
--
ALTER TABLE `raza`
  ADD PRIMARY KEY (`raza_id`),
  ADD KEY `raza_especie` (`especie_id`);

--
-- Indices de la tabla `servicio_prestado`
--
ALTER TABLE `servicio_prestado`
  ADD PRIMARY KEY (`servicio_prestado_id`),
  ADD KEY `servicio_prestado_consulta` (`consulta_id`),
  ADD KEY `servicio_prestado_mascota` (`mascota_id`),
  ADD KEY `servicio_prestado_usuario` (`usuario_id`),
  ADD KEY `servicio_prestado_tratamiento` (`servicio_tratamiento_id`);

--
-- Indices de la tabla `servicio_prestado_insumo`
--
ALTER TABLE `servicio_prestado_insumo`
  ADD PRIMARY KEY (`servicio_prestado_insumo_id`),
  ADD KEY `servicio_prestado_insumo_servicio` (`servicio_prestado_id`),
  ADD KEY `servicio_prestado_producto` (`producto_id`);

--
-- Indices de la tabla `servicio_tratamiento`
--
ALTER TABLE `servicio_tratamiento`
  ADD PRIMARY KEY (`servicio_id`);

--
-- Indices de la tabla `sintoma`
--
ALTER TABLE `sintoma`
  ADD PRIMARY KEY (`sintoma_id`);

--
-- Indices de la tabla `tratamiento_receta`
--
ALTER TABLE `tratamiento_receta`
  ADD PRIMARY KEY (`tratamiento_id`),
  ADD KEY `tratamiento_consulta` (`consulta_id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`usuario_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `alta_medica`
--
ALTER TABLE `alta_medica`
  MODIFY `alta_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `antecedente`
--
ALTER TABLE `antecedente`
  MODIFY `antecedente_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `cirugia`
--
ALTER TABLE `cirugia`
  MODIFY `cirugia_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `cita`
--
ALTER TABLE `cita`
  MODIFY `cita_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `cliente`
--
ALTER TABLE `cliente`
  MODIFY `cliente_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `cliente_mascota`
--
ALTER TABLE `cliente_mascota`
  MODIFY `cliente_mascota_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `consulta`
--
ALTER TABLE `consulta`
  MODIFY `consulta_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `consulta_sintoma`
--
ALTER TABLE `consulta_sintoma`
  MODIFY `consulta_sintoma_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `especie`
--
ALTER TABLE `especie`
  MODIFY `especie_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `examen`
--
ALTER TABLE `examen`
  MODIFY `examen_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `factura`
--
ALTER TABLE `factura`
  MODIFY `factura_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `factura_detalle`
--
ALTER TABLE `factura_detalle`
  MODIFY `factura_detalle_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `hospitalizacion`
--
ALTER TABLE `hospitalizacion`
  MODIFY `hospitalizacion_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `hospitalizacion_evolucion`
--
ALTER TABLE `hospitalizacion_evolucion`
  MODIFY `hospitalizacion_evolucion_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `hospitalizacion_insumo`
--
ALTER TABLE `hospitalizacion_insumo`
  MODIFY `hospitalizacion_insumo_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `insumo_producto`
--
ALTER TABLE `insumo_producto`
  MODIFY `producto_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `jaula`
--
ALTER TABLE `jaula`
  MODIFY `jaula_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `mascota`
--
ALTER TABLE `mascota`
  MODIFY `mascota_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `mascota_antecedente`
--
ALTER TABLE `mascota_antecedente`
  MODIFY `mascota_antecedente_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `movimiento_inventario`
--
ALTER TABLE `movimiento_inventario`
  MODIFY `movimiento_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `raza`
--
ALTER TABLE `raza`
  MODIFY `raza_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `servicio_prestado`
--
ALTER TABLE `servicio_prestado`
  MODIFY `servicio_prestado_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `servicio_prestado_insumo`
--
ALTER TABLE `servicio_prestado_insumo`
  MODIFY `servicio_prestado_insumo_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `servicio_tratamiento`
--
ALTER TABLE `servicio_tratamiento`
  MODIFY `servicio_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sintoma`
--
ALTER TABLE `sintoma`
  MODIFY `sintoma_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `tratamiento_receta`
--
ALTER TABLE `tratamiento_receta`
  MODIFY `tratamiento_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `usuario_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `alta_medica`
--
ALTER TABLE `alta_medica`
  ADD CONSTRAINT `alta_consulta` FOREIGN KEY (`consulta_id`) REFERENCES `consulta` (`consulta_id`);

--
-- Filtros para la tabla `cirugia`
--
ALTER TABLE `cirugia`
  ADD CONSTRAINT `cirugia_consulta` FOREIGN KEY (`consulta_id`) REFERENCES `consulta` (`consulta_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `cirugia_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`usuario_id`);

--
-- Filtros para la tabla `cita`
--
ALTER TABLE `cita`
  ADD CONSTRAINT `cliente_cita` FOREIGN KEY (`cliente_id`) REFERENCES `cliente` (`cliente_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `mascota_cita` FOREIGN KEY (`mascota_id`) REFERENCES `mascota` (`mascota_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `usuario_cita` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`usuario_id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `cliente_mascota`
--
ALTER TABLE `cliente_mascota`
  ADD CONSTRAINT `cliente_mascota` FOREIGN KEY (`cliente_id`) REFERENCES `cliente` (`cliente_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `mascota_cliente` FOREIGN KEY (`mascota_id`) REFERENCES `mascota` (`mascota_id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `consulta`
--
ALTER TABLE `consulta`
  ADD CONSTRAINT `consulta_cita` FOREIGN KEY (`cita_id`) REFERENCES `cita` (`cita_id`);

--
-- Filtros para la tabla `consulta_sintoma`
--
ALTER TABLE `consulta_sintoma`
  ADD CONSTRAINT `consulta_sintoma` FOREIGN KEY (`id_sintoma`) REFERENCES `sintoma` (`sintoma_id`),
  ADD CONSTRAINT `consulta_sintoma_consulta` FOREIGN KEY (`id_consulta`) REFERENCES `consulta` (`consulta_id`);

--
-- Filtros para la tabla `especie`
--
ALTER TABLE `especie`
  ADD CONSTRAINT `especie_ibfk_1` FOREIGN KEY (`especie_id`) REFERENCES `raza` (`especie_id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `examen`
--
ALTER TABLE `examen`
  ADD CONSTRAINT `examen_consulta` FOREIGN KEY (`conulta_Id`) REFERENCES `consulta` (`consulta_id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `factura`
--
ALTER TABLE `factura`
  ADD CONSTRAINT `factura_cliente` FOREIGN KEY (`cliente_id`) REFERENCES `cliente` (`cliente_id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `factura_detalle`
--
ALTER TABLE `factura_detalle`
  ADD CONSTRAINT `factura_detalle_factura` FOREIGN KEY (`factura_id`) REFERENCES `factura` (`factura_id`);

--
-- Filtros para la tabla `hospitalizacion`
--
ALTER TABLE `hospitalizacion`
  ADD CONSTRAINT `consulta_hospitalizacion` FOREIGN KEY (`consulta_id`) REFERENCES `consulta` (`consulta_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `jaula_hospitalizacion` FOREIGN KEY (`jaula_id`) REFERENCES `jaula` (`jaula_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `mascota_hospitalizacion` FOREIGN KEY (`mascota_id`) REFERENCES `mascota` (`mascota_id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `hospitalizacion_evolucion`
--
ALTER TABLE `hospitalizacion_evolucion`
  ADD CONSTRAINT `hospitalizacion_evolucion` FOREIGN KEY (`hospitalizacion_id`) REFERENCES `hospitalizacion` (`hospitalizacion_id`);

--
-- Filtros para la tabla `hospitalizacion_insumo`
--
ALTER TABLE `hospitalizacion_insumo`
  ADD CONSTRAINT `hospitalizacion_insumo_hospitalizacion` FOREIGN KEY (`hospitalizacion_id`) REFERENCES `hospitalizacion` (`hospitalizacion_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `hozpitalizacion_insumo_producto` FOREIGN KEY (`producto_id`) REFERENCES `insumo_producto` (`producto_id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `mascota`
--
ALTER TABLE `mascota`
  ADD CONSTRAINT `mascota_raza` FOREIGN KEY (`raza_id`) REFERENCES `raza` (`raza_id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `mascota_antecedente`
--
ALTER TABLE `mascota_antecedente`
  ADD CONSTRAINT `mascota_antecedente` FOREIGN KEY (`mascota_id`) REFERENCES `mascota` (`mascota_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `mascota_antecedente_antecedente` FOREIGN KEY (`antecedente_id`) REFERENCES `antecedente` (`antecedente_id`);

--
-- Filtros para la tabla `movimiento_inventario`
--
ALTER TABLE `movimiento_inventario`
  ADD CONSTRAINT `movimiendo_producto` FOREIGN KEY (`producto_id`) REFERENCES `insumo_producto` (`producto_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `movimiento_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`usuario_id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `servicio_prestado`
--
ALTER TABLE `servicio_prestado`
  ADD CONSTRAINT `servicio_prestado_consulta` FOREIGN KEY (`consulta_id`) REFERENCES `consulta` (`consulta_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `servicio_prestado_mascota` FOREIGN KEY (`mascota_id`) REFERENCES `mascota` (`mascota_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `servicio_prestado_tratamiento` FOREIGN KEY (`servicio_tratamiento_id`) REFERENCES `servicio_tratamiento` (`servicio_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `servicio_prestado_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`usuario_id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `servicio_prestado_insumo`
--
ALTER TABLE `servicio_prestado_insumo`
  ADD CONSTRAINT `servicio_prestado_insumo_servicio` FOREIGN KEY (`servicio_prestado_id`) REFERENCES `servicio_prestado` (`servicio_prestado_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `servicio_prestado_producto` FOREIGN KEY (`producto_id`) REFERENCES `insumo_producto` (`producto_id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `tratamiento_receta`
--
ALTER TABLE `tratamiento_receta`
  ADD CONSTRAINT `tratamiento_consulta` FOREIGN KEY (`consulta_id`) REFERENCES `consulta` (`consulta_id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
