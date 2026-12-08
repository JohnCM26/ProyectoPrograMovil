import '../database.dart';

class InventarioTable extends SupabaseTable<InventarioRow> {
  @override
  String get tableName => 'Inventario';

  @override
  InventarioRow createRow(Map<String, dynamic> data) => InventarioRow(data);
}

class InventarioRow extends SupabaseDataRow {
  InventarioRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => InventarioTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  int get productoId => getField<int>('producto_id')!;
  set productoId(int value) => setField<int>('producto_id', value);

  int? get cantidad => getField<int>('cantidad');
  set cantidad(int? value) => setField<int>('cantidad', value);
}
