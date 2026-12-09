import '../database.dart';

class DetallePedidosTable extends SupabaseTable<DetallePedidosRow> {
  @override
  String get tableName => 'DetallePedidos';

  @override
  DetallePedidosRow createRow(Map<String, dynamic> data) =>
      DetallePedidosRow(data);
}

class DetallePedidosRow extends SupabaseDataRow {
  DetallePedidosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => DetallePedidosTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  int get pedidoId => getField<int>('pedido_id')!;
  set pedidoId(int value) => setField<int>('pedido_id', value);

  int get productoId => getField<int>('producto_id')!;
  set productoId(int value) => setField<int>('producto_id', value);

  String get nombreProducto => getField<String>('nombre_producto')!;
  set nombreProducto(String value) =>
      setField<String>('nombre_producto', value);

  int get cantidad => getField<int>('cantidad')!;
  set cantidad(int value) => setField<int>('cantidad', value);

  double get precioUnitario => getField<double>('precio_unitario')!;
  set precioUnitario(double value) =>
      setField<double>('precio_unitario', value);

  double? get subtotal => getField<double>('subtotal');
  set subtotal(double? value) => setField<double>('subtotal', value);
}
