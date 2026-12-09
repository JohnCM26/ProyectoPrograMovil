import '../database.dart';

class NotificacionesTable extends SupabaseTable<NotificacionesRow> {
  @override
  String get tableName => 'Notificaciones';

  @override
  NotificacionesRow createRow(Map<String, dynamic> data) =>
      NotificacionesRow(data);
}

class NotificacionesRow extends SupabaseDataRow {
  NotificacionesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => NotificacionesTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String get usuarioId => getField<String>('usuario_id')!;
  set usuarioId(String value) => setField<String>('usuario_id', value);

  int? get pedidoId => getField<int>('pedido_id');
  set pedidoId(int? value) => setField<int>('pedido_id', value);

  String get titulo => getField<String>('titulo')!;
  set titulo(String value) => setField<String>('titulo', value);

  String get mensaje => getField<String>('mensaje')!;
  set mensaje(String value) => setField<String>('mensaje', value);

  bool? get leida => getField<bool>('leida');
  set leida(bool? value) => setField<bool>('leida', value);

  DateTime? get fechaCreacion => getField<DateTime>('fecha_creacion');
  set fechaCreacion(DateTime? value) =>
      setField<DateTime>('fecha_creacion', value);
}
