
import 'package:get/get.dart';

class Point {
  final int row;
  final int col;

  const Point(this.row, this.col);

  String get displayCol => (col + 1).toString();

  @override
  bool operator ==(Object other) =>
      other is Point && row == other.row && col == other.col;

  @override
  int get hashCode => row.hashCode ^ col.hashCode;
}

class SeatController extends GetxController {
  final List<int> rowLayout = [6, 8, 8, 8, 8, 8, 8, 6];

  final RxSet<Point> reserved = <Point>{
    const Point(1, 1),
    const Point(6, 1),
    const Point(1, 6),
    const Point(1, 7),
    const Point(7, 4),
  }.obs;

  final RxSet<Point> selected = <Point>{
    const Point(1, 0),
    const Point(3, 5),
  }.obs;

  bool isReserved(Point p) => reserved.contains(p);
  bool isSelected(Point p) => selected.contains(p);

  void toggleSeat(Point p) {
    if (isReserved(p)) return;
    if (isSelected(p)) {
      selected.remove(p);
    } else {
      selected.add(p);
    }
  }

  String get selectedSeatsLabel {
    if (selected.isEmpty) return '-';
    final colsStr = selected.map((e) => e.displayCol).toList()..sort();
    return colsStr.join(',');
  }

  String get selectedRowsLabel {
    if (selected.isEmpty) return '-';
    final rowsStr = selected.map((e) => (e.row + 1).toString()).toSet().toList()
      ..sort((a, b) => int.parse(a).compareTo(int.parse(b)));
    return rowsStr.join(',');
  }
}
