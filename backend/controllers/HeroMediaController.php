<?php
declare(strict_types=1);

require_once __DIR__ . '/../helpers/response.php';
require_once __DIR__ . '/../models/HeroMedia.php';
require_once __DIR__ . '/../core/Authz.php';

class HeroMediaController
{
    public function listar(): void
    {
        try {
            $soloActivos = !isset($_GET['todos']) && !isset($_GET['incluir_inactivos']);
            // Público solo ve activos; dashboard puede pedir todos si tiene permiso
            if (!$soloActivos) {
                Authz::requiere('contenido.ver');
            }
            responder(true, HeroMedia::listar($soloActivos), 200);
        } catch (Throwable $e) { responder(false, $e->getMessage(), 500); }
    }

    public function crear(): void
    {
        try {
            Authz::requiere('contenido.crear');
            if (empty($_FILES['archivo']) || !is_array($_FILES['archivo'])) {
                responder(false, 'No se recibió ningún archivo.', 400);
            }
            $archivo = $_FILES['archivo'];
            if ((int)$archivo['error'] !== UPLOAD_ERR_OK) {
                responder(false, 'Error al subir el archivo (código ' . (int)$archivo['error'] . ').', 400);
            }
            $tmp = (string)$archivo['tmp_name'];
            $tamano = (int)($archivo['size'] ?? 0);
            $max = 25 * 1024 * 1024; // 25MB
            if ($tamano <= 0 || $tamano > $max) responder(false, 'El archivo debe pesar máximo 25 MB.', 422);

            $mime = '';
            if (function_exists('finfo_open')) {
                $finfo = finfo_open(FILEINFO_MIME_TYPE);
                if ($finfo) { $mime = (string)finfo_file($finfo, $tmp); finfo_close($finfo); }
            }
            if ($mime === '' && function_exists('mime_content_type')) $mime = (string)mime_content_type($tmp);

            $extPorMime = [
                'image/jpeg' => ['jpg','image'],
                'image/png' => ['png','image'],
                'image/webp' => ['webp','image'],
                'image/gif' => ['gif','image'],
                'video/mp4' => ['mp4','video'],
                'video/webm' => ['webm','video'],
                'video/quicktime' => ['mov','video'],
            ];
            $info = $extPorMime[$mime] ?? null;
            if (!$info) responder(false, 'Formato no permitido. Usa JPG, PNG, WEBP, GIF, MP4, WEBM o MOV.', 422);
            [$ext, $tipo] = $info;

            $dir = __DIR__ . '/../imagenes/hero/';
            if (!is_dir($dir)) mkdir($dir, 0775, true);
            $nombre = 'hero_' . date('Ymd_His') . '_' . bin2hex(random_bytes(4)) . '.' . $ext;
            if (!move_uploaded_file($tmp, $dir . $nombre)) {
                responder(false, 'No se pudo guardar el archivo en el servidor.', 500);
            }

            $id = HeroMedia::crear([
                'tipo' => $tipo,
                'archivo' => 'hero/' . $nombre,
                'titulo' => $_POST['titulo'] ?? '',
                'orden' => $_POST['orden'] ?? 0,
                'idestatus' => $_POST['idestatus'] ?? 1,
            ]);
            $item = HeroMedia::obtenerPorId($id);
            responder(true, ['id'=>$id,'mensaje'=>'Archivo cargado correctamente','item'=>$item], 201);
        } catch (Throwable $e) { responder(false, $e->getMessage(), 500); }
    }

    public function actualizar(int $id): void
    {
        try {
            Authz::requiere('contenido.editar');
            $actual = HeroMedia::obtenerPorId($id);
            if (!$actual) responder(false, "Elemento #{$id} no encontrado", 404);
            $d = json_decode(file_get_contents('php://input'), true);
            if (!is_array($d)) responder(false, 'JSON inválido', 400);
            $fusion = array_merge($actual, $d);
            HeroMedia::actualizar($id, $fusion);
            responder(true, ['mensaje'=>'Actualizado correctamente'], 200);
        } catch (Throwable $e) { responder(false, $e->getMessage(), 500); }
    }

    public function eliminar(int $id): void
    {
        try {
            Authz::requiere('contenido.eliminar');
            $actual = HeroMedia::obtenerPorId($id);
            if (!$actual) responder(false, "Elemento #{$id} no encontrado", 404);
            $archivo = trim((string)($actual['archivo'] ?? ''));
            HeroMedia::eliminar($id);
            if ($archivo !== '') {
                $ruta = __DIR__ . '/../imagenes/' . ltrim(str_replace(['..','\\'],['','/'], $archivo), '/');
                if (is_file($ruta)) @unlink($ruta);
            }
            responder(true, ['mensaje'=>'Eliminado correctamente'], 200);
        } catch (Throwable $e) { responder(false, $e->getMessage(), 500); }
    }
}
