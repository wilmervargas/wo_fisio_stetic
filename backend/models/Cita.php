<?php
declare(strict_types=1);

require_once __DIR__ . '/../config/Database.php';

class Cita
{
    public static function listar(array $f = []): array
    {
        $db = Database::conectar();
        $where = [];
        $params = [];
        if (!empty($f['estado'])) { $where[] = 'c.estado = :estado'; $params[':estado'] = $f['estado']; }
        if (!empty($f['desde'])) { $where[] = 'c.fecha >= :desde'; $params[':desde'] = $f['desde']; }
        if (!empty($f['hasta'])) { $where[] = 'c.fecha <= :hasta'; $params[':hasta'] = $f['hasta']; }
        if (!empty($f['fecha'])) { $where[] = 'c.fecha = :fecha'; $params[':fecha'] = $f['fecha']; }
        if (!empty($f['q'])) {
            $q = '%' . trim((string)$f['q']) . '%';
            $where[] = '(c.nombre_cliente LIKE :q1 OR c.telefono LIKE :q2 OR c.email LIKE :q3 OR s.nombre LIKE :q4)';
            $params[':q1']=$q; $params[':q2']=$q; $params[':q3']=$q; $params[':q4']=$q;
        }
        $whereSql = $where ? ('WHERE ' . implode(' AND ', $where)) : '';
        $sql = "SELECT c.*, s.nombre AS servicio_nombre, s.duracion_min AS servicio_duracion
                FROM citas c
                LEFT JOIN servicios s ON s.id = c.servicio_id
                {$whereSql}
                ORDER BY c.fecha DESC, c.hora DESC, c.id DESC";
        $stmt = $db->prepare($sql);
        $stmt->execute($params);
        return $stmt->fetchAll();
    }

    public static function obtenerPorId(int $id): ?array
    {
        $db = Database::conectar();
        $stmt = $db->prepare("SELECT c.*, s.nombre AS servicio_nombre FROM citas c LEFT JOIN servicios s ON s.id=c.servicio_id WHERE c.id=:id LIMIT 1");
        $stmt->execute([':id'=>$id]);
        $row = $stmt->fetch();
        return $row ?: null;
    }

    public static function crear(array $d): int
    {
        $db = Database::conectar();
        $stmt = $db->prepare("INSERT INTO citas (cliente_id, servicio_id, nombre_cliente, telefono, email, fecha, hora, duracion_min, estado, notas, origen)
                              VALUES (:cliente_id,:servicio_id,:nombre_cliente,:telefono,:email,:fecha,:hora,:duracion_min,:estado,:notas,:origen)");
        $stmt->execute([
            ':cliente_id' => !empty($d['cliente_id']) ? (int)$d['cliente_id'] : null,
            ':servicio_id' => !empty($d['servicio_id']) ? (int)$d['servicio_id'] : null,
            ':nombre_cliente' => trim((string)($d['nombre_cliente'] ?? '')),
            ':telefono' => trim((string)($d['telefono'] ?? '')) ?: null,
            ':email' => trim((string)($d['email'] ?? '')) ?: null,
            ':fecha' => $d['fecha'],
            ':hora' => $d['hora'],
            ':duracion_min' => ($d['duracion_min'] ?? '') !== '' ? (int)$d['duracion_min'] : null,
            ':estado' => $d['estado'] ?? 'pendiente',
            ':notas' => trim((string)($d['notas'] ?? '')) ?: null,
            ':origen' => $d['origen'] ?? 'web',
        ]);
        return (int)$db->lastInsertId();
    }

    public static function actualizar(int $id, array $d): bool
    {
        $db = Database::conectar();
        $stmt = $db->prepare("UPDATE citas SET cliente_id=:cliente_id, servicio_id=:servicio_id, nombre_cliente=:nombre_cliente, telefono=:telefono, email=:email, fecha=:fecha, hora=:hora, duracion_min=:duracion_min, estado=:estado, notas=:notas WHERE id=:id");
        return $stmt->execute([
            ':id'=>$id,
            ':cliente_id' => !empty($d['cliente_id']) ? (int)$d['cliente_id'] : null,
            ':servicio_id' => !empty($d['servicio_id']) ? (int)$d['servicio_id'] : null,
            ':nombre_cliente' => trim((string)($d['nombre_cliente'] ?? '')),
            ':telefono' => trim((string)($d['telefono'] ?? '')) ?: null,
            ':email' => trim((string)($d['email'] ?? '')) ?: null,
            ':fecha' => $d['fecha'],
            ':hora' => $d['hora'],
            ':duracion_min' => ($d['duracion_min'] ?? '') !== '' ? (int)$d['duracion_min'] : null,
            ':estado' => $d['estado'] ?? 'pendiente',
            ':notas' => trim((string)($d['notas'] ?? '')) ?: null,
        ]);
    }

    public static function eliminar(int $id): bool
    {
        $db = Database::conectar();
        $stmt = $db->prepare("DELETE FROM citas WHERE id=:id");
        return $stmt->execute([':id'=>$id]);
    }

    public static function existeConflicto(string $fecha, string $hora, ?int $ignorarId = null, int $duracionMin = 30): bool
    {
        $db = Database::conectar();
        $sql = "SELECT c.id, DATE_FORMAT(c.hora, '%H:%i') AS hora,
                       COALESCE(c.duracion_min, s.duracion_min, 30) AS duracion_min
                FROM citas c
                LEFT JOIN servicios s ON s.id = c.servicio_id
                WHERE c.fecha = :fecha AND c.estado NOT IN ('cancelada','no_asistio')";
        $params = [':fecha' => $fecha];
        if ($ignorarId) { $sql .= " AND c.id <> :id"; $params[':id'] = $ignorarId; }
        $stmt = $db->prepare($sql);
        $stmt->execute($params);
        $inicioNuevo = strtotime($fecha . ' ' . $hora);
        $finNuevo = $inicioNuevo + max(30, $duracionMin) * 60;
        foreach ($stmt->fetchAll() as $r) {
            $inicio = strtotime($fecha . ' ' . $r['hora']);
            $fin = $inicio + max(30, (int)$r['duracion_min']) * 60;
            if ($inicioNuevo < $fin && $finNuevo > $inicio) return true; // solapamiento
        }
        return false;
    }

    public static function horasOcupadas(string $fecha, ?int $ignorarId = null): array
    {
        $db = Database::conectar();
        $sql = "SELECT DATE_FORMAT(c.hora, '%H:%i') AS hora,
                       COALESCE(c.duracion_min, s.duracion_min, 30) AS duracion_min
                FROM citas c
                LEFT JOIN servicios s ON s.id = c.servicio_id
                WHERE c.fecha = :fecha AND c.estado NOT IN ('cancelada','no_asistio')";
        $params = [':fecha' => $fecha];
        if ($ignorarId) { $sql .= " AND c.id <> :id"; $params[':id'] = $ignorarId; }
        $sql .= " ORDER BY c.hora ASC";
        $stmt = $db->prepare($sql);
        $stmt->execute($params);
        $slots = [];
        foreach ($stmt->fetchAll() as $r) {
            $dur = max(30, (int)$r['duracion_min']);
            $inicio = strtotime($fecha . ' ' . $r['hora']);
            $fin = $inicio + $dur * 60;
            for ($t = $inicio; $t < $fin; $t += 30 * 60) {
                $slots[date('H:i', $t)] = true;
            }
        }
        $out = array_keys($slots);
        sort($out);
        return $out;
    }

    public static function listarPublicas(?string $desde = null, ?string $hasta = null): array
    {
        $db = Database::conectar();
        $where = ["c.estado NOT IN ('cancelada','no_asistio')"];
        $params = [];
        if ($desde) { $where[] = 'c.fecha >= :desde'; $params[':desde'] = $desde; }
        if ($hasta) { $where[] = 'c.fecha <= :hasta'; $params[':hasta'] = $hasta; }
        $whereSql = 'WHERE ' . implode(' AND ', $where);
        $sql = "SELECT c.id, c.fecha, DATE_FORMAT(c.hora, '%H:%i') AS hora,
                       COALESCE(c.duracion_min, s.duracion_min, 30) AS duracion_min,
                       c.estado, s.nombre AS servicio_nombre,
                       c.nombre_cliente, c.telefono, c.email
                FROM citas c
                LEFT JOIN servicios s ON s.id = c.servicio_id
                {$whereSql}
                ORDER BY c.fecha ASC, c.hora ASC, c.id ASC";
        $stmt = $db->prepare($sql);
        $stmt->execute($params);
        return $stmt->fetchAll();
    }
}
