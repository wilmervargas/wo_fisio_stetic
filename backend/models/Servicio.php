<?php
declare(strict_types=1);

require_once __DIR__ . '/../config/Database.php';

class Servicio
{
    public static function obtenerTodos(bool $soloActivos = true, array $f = []): array
    {
        $db     = Database::conectar();
        $where  = [];
        $params = [];

        if (isset($f['estatus']) && $f['estatus'] !== '') {
            $where[] = 's.idestatus = :estatus';
            $params[':estatus'] = (int) $f['estatus'];
        } elseif ($soloActivos) {
            $where[] = 's.idestatus = 1';
        }

        if (!empty($f['q'])) {
            $q = '%' . trim((string) $f['q']) . '%';
            $where[] = '(s.nombre LIKE :q1 OR s.descripcion LIKE :q2 OR c.nombre LIKE :q3)';
            $params[':q1'] = $q;
            $params[':q2'] = $q;
            $params[':q3'] = $q;
        }

        if (!empty($f['idcategoria'])) {
            $where[] = 's.idcategoria = :idcategoria';
            $params[':idcategoria'] = (int) $f['idcategoria'];
        }

        $whereSql = $where ? 'WHERE ' . implode(' AND ', $where) : '';
        $sql = "SELECT s.*,
                       c.nombre AS categoria_nombre
                FROM servicios s
                LEFT JOIN servicio_categorias c ON c.id = s.idcategoria
                {$whereSql}
                ORDER BY s.orden ASC, s.nombre ASC, s.id DESC";

        $stmt = $db->prepare($sql);
        $stmt->execute($params);
        return $stmt->fetchAll();
    }

    public static function obtenerPorId(int $id): ?array
    {
        $db = Database::conectar();
        $stmt = $db->prepare(
            "SELECT s.*, c.nombre AS categoria_nombre
             FROM servicios s
             LEFT JOIN servicio_categorias c ON c.id = s.idcategoria
             WHERE s.id = :id LIMIT 1"
        );
        $stmt->execute([':id' => $id]);
        $fila = $stmt->fetch();
        return $fila ?: null;
    }

    public static function crear(array $datos): int
    {
        $db = Database::conectar();
        $stmt = $db->prepare(
            "INSERT INTO servicios (idcategoria, nombre, descripcion, duracion_min, precio, precio_desde, imagen, idestatus, orden)
             VALUES (:idcategoria, :nombre, :descripcion, :duracion_min, :precio, :precio_desde, :imagen, :idestatus, :orden)"
        );
        $stmt->execute([
            ':idcategoria'  => !empty($datos['idcategoria']) ? (int) $datos['idcategoria'] : null,
            ':nombre'       => trim((string) ($datos['nombre'] ?? '')),
            ':descripcion'  => trim((string) ($datos['descripcion'] ?? '')),
            ':duracion_min' => ($datos['duracion_min'] ?? '') !== '' ? (int) $datos['duracion_min'] : null,
            ':precio'       => (float) ($datos['precio'] ?? 0),
            ':precio_desde' => !empty($datos['precio_desde']) ? 1 : 0,
            ':imagen'       => trim((string) ($datos['imagen'] ?? '')) ?: null,
            ':idestatus'    => isset($datos['idestatus']) ? (int) $datos['idestatus'] : 1,
            ':orden'        => (int) ($datos['orden'] ?? 0),
        ]);
        return (int) $db->lastInsertId();
    }

    public static function actualizar(int $id, array $datos): bool
    {
        $db = Database::conectar();
        $stmt = $db->prepare(
            "UPDATE servicios
             SET idcategoria = :idcategoria,
                 nombre = :nombre,
                 descripcion = :descripcion,
                 duracion_min = :duracion_min,
                 precio = :precio,
                 precio_desde = :precio_desde,
                 imagen = :imagen,
                 idestatus = :idestatus,
                 orden = :orden
             WHERE id = :id"
        );
        return $stmt->execute([
            ':id'           => $id,
            ':idcategoria'  => !empty($datos['idcategoria']) ? (int) $datos['idcategoria'] : null,
            ':nombre'       => trim((string) ($datos['nombre'] ?? '')),
            ':descripcion'  => trim((string) ($datos['descripcion'] ?? '')),
            ':duracion_min' => ($datos['duracion_min'] ?? '') !== '' ? (int) $datos['duracion_min'] : null,
            ':precio'       => (float) ($datos['precio'] ?? 0),
            ':precio_desde' => !empty($datos['precio_desde']) ? 1 : 0,
            ':imagen'       => trim((string) ($datos['imagen'] ?? '')) ?: null,
            ':idestatus'    => (int) ($datos['idestatus'] ?? 1),
            ':orden'        => (int) ($datos['orden'] ?? 0),
        ]);
    }

    public static function eliminar(int $id): bool
    {
        $db = Database::conectar();
        $stmt = $db->prepare("UPDATE servicios SET idestatus = 2 WHERE id = :id");
        return $stmt->execute([':id' => $id]);
    }

    public static function eliminarFisico(int $id): array
    {
        $db = Database::conectar();
        $actual = self::obtenerPorId($id);
        if (!$actual) {
            return ['ok' => false, 'codigo' => 404, 'error' => "Servicio #{$id} no encontrado"];
        }
        $stmt = $db->prepare("DELETE FROM servicios WHERE id = :id");
        $stmt->execute([':id' => $id]);
        return ['ok' => true];
    }

    public static function actualizarImagen(int $id, ?string $imagen): bool
    {
        $db = Database::conectar();
        $stmt = $db->prepare("UPDATE servicios SET imagen = :imagen WHERE id = :id");
        return $stmt->execute([':imagen' => $imagen, ':id' => $id]);
    }

    // ---- Categorías de servicios ----

    public static function categorias(bool $soloActivas = true): array
    {
        $db = Database::conectar();
        $where = $soloActivas ? 'WHERE c.idestatus = 1' : '';
        $sql = "SELECT c.*, COUNT(s.id) AS total_servicios
                FROM servicio_categorias c
                LEFT JOIN servicios s ON s.idcategoria = c.id
                {$where}
                GROUP BY c.id
                ORDER BY c.nombre ASC";
        return $db->query($sql)->fetchAll();
    }

    public static function crearCategoria(string $nombre, string $descripcion = ''): int
    {
        $db = Database::conectar();
        $stmt = $db->prepare("INSERT INTO servicio_categorias (nombre, descripcion, idestatus) VALUES (:nombre, :descripcion, 1)");
        $stmt->execute([':nombre' => trim($nombre), ':descripcion' => trim($descripcion)]);
        return (int) $db->lastInsertId();
    }

    public static function actualizarCategoria(int $id, string $nombre, string $descripcion, int $idestatus): bool
    {
        $db = Database::conectar();
        $stmt = $db->prepare("UPDATE servicio_categorias SET nombre=:nombre, descripcion=:descripcion, idestatus=:idestatus WHERE id=:id");
        return $stmt->execute([':id'=>$id, ':nombre'=>trim($nombre), ':descripcion'=>trim($descripcion), ':idestatus'=>$idestatus]);
    }

    public static function eliminarCategoria(int $id): array
    {
        $db = Database::conectar();
        $stmt = $db->prepare("SELECT COUNT(*) FROM servicios WHERE idcategoria = :id");
        $stmt->execute([':id' => $id]);
        $total = (int) $stmt->fetchColumn();
        if ($total > 0) {
            return ['ok' => false, 'codigo' => 409, 'error' => "No se puede eliminar: tiene {$total} servicio(s) vinculado(s)."];
        }
        $db->prepare("DELETE FROM servicio_categorias WHERE id = :id")->execute([':id' => $id]);
        return ['ok' => true];
    }
}
