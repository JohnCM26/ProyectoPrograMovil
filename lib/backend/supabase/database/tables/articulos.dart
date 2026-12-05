import '../database.dart';

class ArticulosTable extends SupabaseTable<ArticulosRow> {
  @override
  String get tableName => 'articulos';

  @override
  ArticulosRow createRow(Map<String, dynamic> data) => ArticulosRow(data);
}

class ArticulosRow extends SupabaseDataRow {
  ArticulosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ArticulosTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get nombre => getField<String>('nombre');
  set nombre(String? value) => setField<String>('nombre', value);

  String? get descripcion => getField<String>('descripcion');
  set descripcion(String? value) => setField<String>('descripcion', value);

  int? get precio => getField<int>('precio');
  set precio(int? value) => setField<int>('precio', value);

  String? get imagenUrl => getField<String>('imagen_url');
  set imagenUrl(String? value) => setField<String>('imagen_url', value);
}
