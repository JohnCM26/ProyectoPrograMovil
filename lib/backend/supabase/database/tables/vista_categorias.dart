import '../database.dart';

class VistaCategoriasTable extends SupabaseTable<VistaCategoriasRow> {
  @override
  String get tableName => 'VistaCategorias';

  @override
  VistaCategoriasRow createRow(Map<String, dynamic> data) =>
      VistaCategoriasRow(data);
}

class VistaCategoriasRow extends SupabaseDataRow {
  VistaCategoriasRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VistaCategoriasTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  String? get nombre => getField<String>('nombre');
  set nombre(String? value) => setField<String>('nombre', value);
}
