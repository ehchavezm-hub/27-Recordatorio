import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

class Aviso {
  Aviso(
    this.clave,
    this.titulo,
    this.cuerpo,
    this.momento, {
    required this.urgente,
    required this.silencioso,
  });

  final String clave, titulo, cuerpo;
  final DateTime momento;
  final bool urgente, silencioso;

  int get id => clave.hashCode & 0x7fffffff;
}

/// Avisos del sistema. En web y Linux no se pueden programar: la app los
/// muestra ella misma mientras está abierta.
class Avisos {
  final _plugin = FlutterLocalNotificationsPlugin();
  bool _listo = false;

  bool get programables =>
      !kIsWeb && defaultTargetPlatform != TargetPlatform.linux;

  Future<void> iniciar() async {
    try {
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
          iOS: DarwinInitializationSettings(),
          macOS: DarwinInitializationSettings(),
          linux: LinuxInitializationSettings(defaultActionName: 'Abrir'),
          windows: WindowsInitializationSettings(
            appName: 'Recordatorio',
            appUserModelId: 'pe.recordatorio.app',
            guid: '8f3b7c1e-5a2d-4c9b-9f10-2d6a4b7e9c31',
          ),
        ),
      );
      _listo = true;
    } catch (e) {
      debugPrint('Avisos del sistema no disponibles: $e');
    }
  }

  Future<bool> pedirPermiso() async {
    try {
      if (kIsWeb) {
        return await _plugin
                .resolvePlatformSpecificImplementation<
                  WebFlutterLocalNotificationsPlugin
                >()
                ?.requestNotificationsPermission() ??
            false;
      }
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      if (android != null) {
        final ok = await android.requestNotificationsPermission() ?? false;
        await android.requestExactAlarmsPermission();
        return ok;
      }
      final ios = _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >();
      if (ios != null) {
        return await ios.requestPermissions(alert: true, sound: true) ?? false;
      }
      final mac = _plugin
          .resolvePlatformSpecificImplementation<
            MacOSFlutterLocalNotificationsPlugin
          >();
      if (mac != null) {
        return await mac.requestPermissions(alert: true, sound: true) ?? false;
      }
      return true;
    } catch (e) {
      debugPrint('No se pudo pedir permiso: $e');
      return false;
    }
  }

  NotificationDetails _detalles(Aviso a) {
    // Urgente: en Android usa el volumen de alarma. No verificado en un equipo.
    final canal = a.urgente
        ? 'urgentes'
        : a.silencioso
        ? 'silenciosos'
        : 'recordatorios';
    return NotificationDetails(
      android: AndroidNotificationDetails(
        canal,
        a.urgente
            ? 'Alarmas urgentes'
            : a.silencioso
            ? 'En horario silencioso'
            : 'Recordatorios',
        importance: Importance.max,
        priority: Priority.high,
        playSound: !a.silencioso,
        enableVibration: !a.silencioso,
        category: a.urgente ? AndroidNotificationCategory.alarm : null,
        audioAttributesUsage: a.urgente
            ? AudioAttributesUsage.alarm
            : AudioAttributesUsage.notification,
      ),
      iOS: DarwinNotificationDetails(
        presentSound: !a.silencioso,
        interruptionLevel: a.urgente ? InterruptionLevel.timeSensitive : null,
      ),
      macOS: DarwinNotificationDetails(presentSound: !a.silencioso),
    );
  }

  Future<void> mostrar(Aviso a) async {
    if (!_listo) return;
    try {
      await _plugin.show(
        id: a.id,
        title: a.titulo,
        body: a.cuerpo,
        notificationDetails: _detalles(a),
      );
    } catch (e) {
      debugPrint('No se pudo mostrar el aviso: $e');
    }
  }

  /// Reprograma los 60 avisos más próximos (iOS admite 64 pendientes).
  /// Devuelve false si falló, para volver a intentarlo.
  Future<bool> programar(List<Aviso> avisos) async {
    if (!_listo || !programables) return true;
    try {
      await _plugin.cancelAllPendingNotifications();
      // Sin permiso de alarmas exactas, Android puede retrasar el aviso,
      // pero es mejor que no avisar.
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      final exacto = await android?.canScheduleExactNotifications() ?? true;
      for (final a in avisos.take(60)) {
        await _plugin.zonedSchedule(
          id: a.id,
          title: a.titulo,
          body: a.cuerpo,
          scheduledDate: tz.TZDateTime.from(a.momento, tz.UTC),
          notificationDetails: _detalles(a),
          androidScheduleMode: exacto
              ? AndroidScheduleMode.exactAllowWhileIdle
              : AndroidScheduleMode.inexactAllowWhileIdle,
        );
      }
    } catch (e) {
      debugPrint('No se pudieron programar los avisos: $e');
      return false;
    }
    return true;
  }
}
