<?php
declare(strict_types=1);

require_once __DIR__ . '/../helpers/response.php';
require_once __DIR__ . '/../models/Cita.php';
require_once __DIR__ . '/../core/Authz.php';

class CitaController
{
    private function validarHorario(string $fecha, string $hora, bool $permitirDomingo = true): ?string
    {
        $ts = strtotime($fecha . ' ' . $hora);
        if ($ts === false) return 'Fecha u hora inválida.';
        $dia = (int) date('w', $ts); // 0=domingo
        $hm = date('H:i', $ts);
        if ($hm < '08:00' || $hm > '17:00') {
            return 'El horario de atención es de 8:00 AM a 5:00 PM.';
        }
        if ($dia === 0 && !$permitirDomingo) {
            return 'Los domingos solo se atiende previa cita.';
        }
        return null;
    }

    public function listar(): void
    {
        try {
            Authz::requiere('citas.ver');
            $f = [
                'q' => $_GET['q'] ?? '',
                'estado' => $_GET['estado'] ?? '',
                'desde' => $_GET['desde'] ?? '',
                'hasta' => $_GET['hasta'] ?? '',
                'fecha' => $_GET['fecha'] ?? '',
            ];
            responder(true, Cita::listar($f), 200);
        } catch (Throwable $e) { responder(false, $e->getMessage(), 500); }
    }

    public function mostrar(int $id): void
    {
        try {
            Authz::requiere('citas.ver');
            $c = Cita::obtenerPorId($id);
            if (!$c) responder(false, "Cita #{$id} no encontrada", 404);
            responder(true, $c, 200);
        } catch (Throwable $e) { responder(false, $e->getMessage(), 500); }
    }

    public function crearPublico(): void
    {
        try {
            $d = json_decode(file_get_contents('php://input'), true);
            if (!is_array($d)) responder(false, 'Cuerpo de petición inválido. Se espera JSON', 400);
            $nombre = trim((string)($d['nombre_cliente'] ?? ''));
            $telefono = trim((string)($d['telefono'] ?? ''));
            $fecha = trim((string)($d['fecha'] ?? ''));
            $hora = trim((string)($d['hora'] ?? ''));
            if ($nombre === '') responder(false, 'El nombre es obligatorio', 400);
            if ($telefono === '') responder(false, 'El teléfono es obligatorio', 400);
            if ($fecha === '' || $hora === '') responder(false, 'La fecha y hora son obligatorias', 400);

            $ts = strtotime($fecha . ' ' . $hora);
            if ($ts === false) responder(false, 'Fecha u hora inválida.', 400);
            $dia = (int) date('w', $ts);
            $hm = date('H:i', $ts);
            if ($hm < '08:00' || $hm > '17:00') responder(false, 'El horario de atención es de 8:00 AM a 5:00 PM.', 422);

            $estado = 'pendiente';
            $notas = trim((string)($d['notas'] ?? ''));
            if ($dia === 0) {
                // Domingo: previa cita
                $notas = trim('[Solicitada para domingo - requiere confirmación previa] ' . $notas);
            }

            if (Cita::existeConflicto($fecha, $hm)) {
                responder(false, 'Ya existe una cita registrada para esa fecha y hora. Por favor selecciona otro horario.', 409);
            }

            $id = Cita::crear([
                'cliente_id' => null,
                'servicio_id' => !empty($d['servicio_id']) ? (int)$d['servicio_id'] : null,
                'nombre_cliente' => $nombre,
                'telefono' => $telefono,
                'email' => trim((string)($d['email'] ?? '')),
                'fecha' => $fecha,
                'hora' => $hm,
                'duracion_min' => $d['duracion_min'] ?? null,
                'estado' => $estado,
                'notas' => $notas,
                'origen' => 'web',
            ]);
            responder(true, ['id' => $id, 'mensaje' => $dia === 0 ? 'Solicitud de cita recibida. Los domingos se atiende previa confirmación.' : 'Cita registrada correctamente. Te contactaremos para confirmar.'], 201);
        } catch (Throwable $e) { responder(false, $e->getMessage(), 500); }
    }

    public function crear(): void
    {
        try {
            Authz::requiere('citas.crear');
            $d = json_decode(file_get_contents('php://input'), true);
            if (!is_array($d)) responder(false, 'Cuerpo de petición inválido. Se espera JSON', 400);
            $nombre = trim((string)($d['nombre_cliente'] ?? ''));
            $fecha = trim((string)($d['fecha'] ?? ''));
            $hora = trim((string)($d['hora'] ?? ''));
            if ($nombre === '' || $fecha === '' || $hora === '') responder(false, 'Nombre, fecha y hora son obligatorios', 400);
            $err = $this->validarHorario($fecha, $hora, true);
            if ($err) responder(false, $err, 422);
            $hm = date('H:i', strtotime($hora));
            if (Cita::existeConflicto($fecha, $hm)) responder(false, 'Ya existe una cita para esa fecha y hora.', 409);
            $id = Cita::crear([
                'cliente_id' => $d['cliente_id'] ?? null,
                'servicio_id' => $d['servicio_id'] ?? null,
                'nombre_cliente' => $nombre,
                'telefono' => $d['telefono'] ?? '',
                'email' => $d['email'] ?? '',
                'fecha' => $fecha,
                'hora' => $hm,
                'duracion_min' => $d['duracion_min'] ?? null,
                'estado' => $d['estado'] ?? 'pendiente',
                'notas' => $d['notas'] ?? '',
                'origen' => $d['origen'] ?? 'panel',
            ]);
            responder(true, ['id' => $id, 'mensaje' => 'Cita creada correctamente'], 201);
        } catch (Throwable $e) { responder(false, $e->getMessage(), 500); }
    }

    public function actualizar(int $id): void
    {
        try {
            Authz::requiere('citas.editar');
            $actual = Cita::obtenerPorId($id);
            if (!$actual) responder(false, "Cita #{$id} no encontrada", 404);
            $d = json_decode(file_get_contents('php://input'), true);
            if (!is_array($d)) responder(false, 'Cuerpo de petición inválido. Se espera JSON', 400);
            $fusion = array_merge($actual, $d);
            $err = $this->validarHorario((string)$fusion['fecha'], (string)$fusion['hora'], true);
            if ($err) responder(false, $err, 422);
            $hm = date('H:i', strtotime((string)$fusion['hora']));
            $fusion['hora'] = $hm;
            if (Cita::existeConflicto((string)$fusion['fecha'], $hm, $id)) responder(false, 'Ya existe una cita para esa fecha y hora.', 409);
            Cita::actualizar($id, $fusion);
            responder(true, ['mensaje' => 'Cita actualizada correctamente'], 200);
        } catch (Throwable $e) { responder(false, $e->getMessage(), 500); }
    }

    public function eliminar(int $id): void
    {
        try {
            Authz::requiere('citas.eliminar');
            $actual = Cita::obtenerPorId($id);
            if (!$actual) responder(false, "Cita #{$id} no encontrada", 404);
            Cita::eliminar($id);
            responder(true, ['mensaje' => 'Cita eliminada correctamente'], 200);
        } catch (Throwable $e) { responder(false, $e->getMessage(), 500); }
    }
}
