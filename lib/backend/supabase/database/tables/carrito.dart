import '../database.dart';

class CarritoTable extends SupabaseTable<CarritoRow> {
  @override
  String get tableName => 'Carrito';

  @override
  CarritoRow createRow(Map<String, dynamic> data) => CarritoRow(data);
}

class CarritoRow extends SupabaseDataRow {
  CarritoRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CarritoTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String get usuarioId => getField<String>('usuario_id')!;
  set usuarioId(String value) => setField<String>('usuario_id', value);

  int get productoId => getField<int>('producto_id')!;
  set productoId(int value) => setField<int>('producto_id', value);

  int? get cantidad => getField<int>('cantidad');
  set cantidad(int? value) => setField<int>('cantidad', value);

  DateTime? get fechaCreacion => getField<DateTime>('fecha_creacion');
  set fechaCreacion(DateTime? value) =>
      setField<DateTime>('fecha_creacion', value);
}
