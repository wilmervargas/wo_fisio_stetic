<?php
declare(strict_types=1);

require_once __DIR__ . '/../helpers/response.php';
require_once __DIR__ . '/../models/Servicio.php';
require_once __DIR__ . '/../core/Authz.php';

class ServicioController
{
    public function listar(): void
    {
        try {
            $soloActivos = !isset($_GET['incluir_inactivas']) && !isset($_GET['todos']);
            $filtros = [
                'q' => $_GET['q'] ?? '',
                'estatus' => $_GET['estatus'] ?? '',
                'idcategoria' => $_GET['idcategoria'] ?? '',
            ];
            responder(true, Servicio::obtenerTodos($soloActivos, $filtros), 200);
        } catch (Throwable $e) {
            responder(false, 'Error al listar servicios: ' . $e->getMessage(), 500);
        }
    }

    public function mostrar(int $id): void
    {
        try {
            $serv = Servicio::obtenerPorId($id);
            if (!$serv) responder(false, "Servicio con ID #{$id} no encontrado", 404);
            responder(true, $serv, 200);
        } catch (Throwable $e) {
            responder(false, $e->getMessage(), 500);
        }
    }

    public function crear(): void
    {
        try {
            Authz::requiere('servicios.crear');
            $datos = json_decode(file_get_contents('php://input'), true);
            if (!is_array($datos)) responder(false, 'Cuerpo de petición inválido. Se espera JSON', 400);
            if (empty(trim((string) ($datos['nombre'] ?? '')))) responder(false, 'El nombre del servicio es obligatorio', 400);

            $nuevoId = Servicio::crear($datos);
            $serv = Servicio::obtenerPorId($nuevoId);
            responder(true, ['id' => $nuevoId, 'mensaje' => 'Servicio creado correctamente', 'servicio' => $serv], 201);
        } catch (Throwable $e) {
            responder(false, $e->getMessage(), 500);
        }
    }

    public function actualizar(int $id): void
    {
        try {
            Authz::requiere('servicios.editar');
            $actual = Servicio::obtenerPorId($id);
            if (!$actual) responder(false, "Servicio con ID #{$id} no encontrado", 404);

            $datos = json_decode(file_get_contents('php://input'), true);
            if (!is_array($datos)) responder(false, 'Cuerpo de petición inválido. Se espera JSON', 400);

            $fusion = array_merge($actual, $datos);
            if (empty(trim((string) ($fusion['nombre'] ?? '')))) responder(false, 'El nombre no puede estar vacío', 400);

            Servicio::actualizar($id, $fusion);
            responder(true, ['mensaje' => 'Servicio actualizado correctamente'], 200);
        } catch (Throwable $e) {
            responder(false, $e->getMessage(), 500);
        }
    }

    public function eliminar(int $id): void
    {
        try {
            Authz::requiere('servicios.eliminar');
            $fisico = isset($_GET['fisico']) && (int) $_GET['fisico'] === 1;
            if ($fisico) {
                $resultado = Servicio::eliminarFisico($id);
                if (!$resultado['ok']) responder(false, $resultado['error'], $resultado['codigo']);
                responder(true, ['mensaje' => "Servicio #{$id} eliminado definitivamente"], 200);
            }
            Servicio::eliminar($id);
            responder(true, ['mensaje' => "Servicio #{$id} desactivado"], 200);
        } catch (Throwable $e) {
            responder(false, $e->getMessage(), 500);
        }
    }

    public function subirImagen(int $id): void
    {
        try {
            Authz::requiere('servicios.editar');
            $actual = Servicio::obtenerPorId($id);
            if (!$actual) responder(false, "Servicio con ID #{$id} no encontrado", 404);
            if (empty($_FILES['imagen']) || !is_array($_FILES['imagen'])) {
                responder(false, 'No se recibió ninguna imagen.', 400);
            }
            $archivo = $_FILES['imagen'];
            if ((int) $archivo['error'] !== UPLOAD_ERR_OK) {
                responder(false, 'Error al subir la imagen (código ' . (int) $archivo['error'] . ').', 400);
            }
            $tmp = (string) $archivo['tmp_name'];
            $tamano = (int) ($archivo['size'] ?? 0);
            if ($tamano <= 0 || $tamano > 5 * 1024 * 1024) {
                responder(false, 'La imagen debe pesar máximo 5 MB.', 422);
            }
            $mime = '';
            if (function_exists('finfo_open')) {
                $finfo = finfo_open(FILEINFO_MIME_TYPE);
                if ($finfo) { $mime = (string) finfo_file($finfo, $tmp); finfo_close($finfo); }
            }
            if ($mime === '' && function_exists('mime_content_type')) $mime = (string) mime_content_type($tmp);
            $extPorMime = ['image/jpeg' => 'jpg', 'image/png' => 'png', 'image/webp' => 'webp', 'image/gif' => 'gif'];
            $ext = $extPorMime[$mime] ?? '';
            if ($ext === '') responder(false, 'Formato no permitido. Usa JPG, PNG, WEBP o GIF.', 422);

            $dir = __DIR__ . '/../imagenes/';
            if (!is_dir($dir)) mkdir($dir, 0775, true);
            $nombre = 'servicio_' . $id . '_' . date('Ymd_His') . '_' . bin2hex(random_bytes(3)) . '.' . $ext;
            if (!move_uploaded_file($tmp, $dir . $nombre)) {
                responder(false, 'No se pudo guardar la imagen en el servidor.', 500);
            }
            $anterior = trim((string) ($actual['imagen'] ?? ''));
            Servicio::actualizarImagen($id, $nombre);
            if ($anterior !== '' && $anterior !== $nombre) {
                $rutaAnterior = $dir . basename($anterior);
                if (is_file($rutaAnterior)) @unlink($rutaAnterior);
            }
            responder(true, ['mensaje' => 'Imagen actualizada', 'imagen' => $nombre, 'imagen_url' => 'imagenes/' . $nombre], 200);
        } catch (Throwable $e) {
            responder(false, $e->getMessage(), 500);
        }
    }

    // ---- Categorías ----
    public function listarCategorias(): void
    {
        try {
            $soloActivas = !isset($_GET['todos']) && !isset($_GET['incluir_inactivas']);
            responder(true, Servicio::categorias($soloActivas), 200);
        } catch (Throwable $e) {
            responder(false, $e->getMessage(), 500);
        }
    }

    public function crearCategoria(): void
    {
        try {
            Authz::requiere('servicios.crear');
            $datos = json_decode(file_get_contents('php://input'), true) ?? [];
            $nombre = trim((string) ($datos['nombre'] ?? ''));
            if ($nombre === '') responder(false, 'El nombre de la categoría es obligatorio', 400);
            $id = Servicio::crearCategoria($nombre, (string) ($datos['descripcion'] ?? ''));
            responder(true, ['id' => $id, 'mensaje' => 'Categoría creada'], 201);
        } catch (Throwable $e) {
            responder(false, $e->getMessage(), 500);
        }
    }

    public function actualizarCategoria(int $id): void
    {
        try {
            Authz::requiere('servicios.editar');
            $datos = json_decode(file_get_contents('php://input'), true) ?? [];
            $nombre = trim((string) ($datos['nombre'] ?? ''));
            if ($nombre === '') responder(false, 'El nombre es obligatorio', 400);
            Servicio::actualizarCategoria($id, $nombre, (string) ($datos['descripcion'] ?? ''), (int) ($datos['idestatus'] ?? 1));
            responder(true, ['mensaje' => 'Categoría actualizada'], 200);
        } catch (Throwable $e) {
            responder(false, $e->getMessage(), 500);
        }
    }

    public function eliminarCategoria(int $id): void
    {
        try {
            Authz::requiere('servicios.eliminar');
            $r = Servicio::eliminarCategoria($id);
            if (!$r['ok']) responder(false, $r['error'], $r['codigo']);
            responder(true, ['mensaje' => 'Categoría eliminada'], 200);
        } catch (Throwable $e) {
            responder(false, $e->getMessage(), 500);
        }
    }
}
