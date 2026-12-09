import '../database.dart';

class VistaCarritoTable extends SupabaseTable<VistaCarritoRow> {
  @override
  String get tableName => 'VistaCarrito';

  @override
  VistaCarritoRow createRow(Map<String, dynamic> data) => VistaCarritoRow(data);
}

class VistaCarritoRow extends SupabaseDataRow {
  VistaCarritoRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VistaCarritoTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  String? get usuarioId => getField<String>('usuario_id');
  set usuarioId(String? value) => setField<String>('usuario_id', value);

  int? get productoId => getField<int>('producto_id');
  set productoId(int? value) => setField<int>('producto_id', value);

  String? get nombre => getField<String>('nombre');
  set nombre(String? value) => setField<String>('nombre', value);

  String? get descripcion => getField<String>('descripcion');
  set descripcion(String? value) => setField<String>('descripcion', value);

  String? get imagenUrl => getField<String>('imagen_url');
  set imagenUrl(String? value) => setField<String>('imagen_url', value);

  double? get precio => getField<double>('precio');
  set precio(double? value) => setField<double>('precio', value);

  int? get cantidad => getField<int>('cantidad');
  set cantidad(int? value) => setField<int>('cantidad', value);

  double? get subtotal => getField<double>('subtotal');
  set subtotal(double? value) => setField<double>('subtotal', value);
}
