<?php
declare(strict_types=1);

require_once __DIR__ . '/../config/Database.php';

class HeroMedia
{
    public static function listar(bool $soloActivos = true): array
    {
        $db = Database::conectar();
        $where = $soloActivos ? "WHERE idestatus = 1" : "";
        $sql = "SELECT * FROM hero_media {$where} ORDER BY orden ASC, id DESC";
        return $db->query($sql)->fetchAll();
    }

    public static function obtenerPorId(int $id): ?array
    {
        $db = Database::conectar();
        $stmt = $db->prepare("SELECT * FROM hero_media WHERE id=:id LIMIT 1");
        $stmt->execute([':id'=>$id]);
        $row = $stmt->fetch();
        return $row ?: null;
    }

    public static function crear(array $d): int
    {
        $db = Database::conectar();
        $stmt = $db->prepare("INSERT INTO hero_media (tipo, archivo, titulo, orden, idestatus) VALUES (:tipo,:archivo,:titulo,:orden,:idestatus)");
        $stmt->execute([
            ':tipo' => $d['tipo'] ?? 'image',
            ':archivo' => $d['archivo'],
            ':titulo' => trim((string)($d['titulo'] ?? '')) ?: null,
            ':orden' => (int)($d['orden'] ?? 0),
            ':idestatus' => (int)($d['idestatus'] ?? 1),
        ]);
        return (int)$db->lastInsertId();
    }

    public static function actualizar(int $id, array $d): bool
    {
        $db = Database::conectar();
        $stmt = $db->prepare("UPDATE hero_media SET tipo=:tipo, archivo=:archivo, titulo=:titulo, orden=:orden, idestatus=:idestatus WHERE id=:id");
        return $stmt->execute([
            ':id'=>$id,
            ':tipo'=>$d['tipo'] ?? 'image',
            ':archivo'=>$d['archivo'],
            ':titulo'=>trim((string)($d['titulo'] ?? '')) ?: null,
            ':orden'=>(int)($d['orden'] ?? 0),
            ':idestatus'=>(int)($d['idestatus'] ?? 1),
        ]);
    }

    public static function eliminar(int $id): bool
    {
        $db = Database::conectar();
        $stmt = $db->prepare("DELETE FROM hero_media WHERE id=:id");
        return $stmt->execute([':id'=>$id]);
    }
}
