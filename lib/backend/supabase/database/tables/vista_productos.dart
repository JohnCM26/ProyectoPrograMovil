import '../database.dart';

class VistaProductosTable extends SupabaseTable<VistaProductosRow> {
  @override
  String get tableName => 'VistaProductos';

  @override
  VistaProductosRow createRow(Map<String, dynamic> data) =>
      VistaProductosRow(data);
}

class VistaProductosRow extends SupabaseDataRow {
  VistaProductosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VistaProductosTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  String? get nombre => getField<String>('nombre');
  set nombre(String? value) => setField<String>('nombre', value);

  String? get descripcion => getField<String>('descripcion');
  set descripcion(String? value) => setField<String>('descripcion', value);

  double? get precio => getField<double>('precio');
  set precio(double? value) => setField<double>('precio', value);

  String? get imagenUrl => getField<String>('imagen_url');
  set imagenUrl(String? value) => setField<String>('imagen_url', value);

  bool? get activo => getField<bool>('activo');
  set activo(bool? value) => setField<bool>('activo', value);

  int? get cantidad => getField<int>('cantidad');
  set cantidad(int? value) => setField<int>('cantidad', value);

  int? get categoriaId => getField<int>('categoria_id');
  set categoriaId(int? value) => setField<int>('categoria_id', value);
}
