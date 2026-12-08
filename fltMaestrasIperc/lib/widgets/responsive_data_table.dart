import 'package:flutter/material.dart';

class ResponsiveTableField {
  const ResponsiveTableField({
    required this.label,
    required this.value,
    this.showInMobile = true,
  });

  final String label;
  final Widget value;
  final bool showInMobile;
}

class ResponsiveTableItem {
  const ResponsiveTableItem({
    required this.title,
    required this.fields,
    this.subtitle,
    this.action,
  });

  final Widget title;
  final Widget? subtitle;
  final Widget? action;
  final List<ResponsiveTableField> fields;
}

class ResponsiveDataTable extends StatefulWidget {
  const ResponsiveDataTable({
    super.key,
    required this.columns,
    required this.rows,
    this.mobileItems,
    this.headingRowColor,
    this.mobileBreakpoint = 760,
  });

  final List<DataColumn> columns;
  final List<DataRow> rows;
  final List<ResponsiveTableItem>? mobileItems;
  final MaterialStateProperty<Color?>? headingRowColor;
  final double mobileBreakpoint;

  @override
  State<ResponsiveDataTable> createState() => _ResponsiveDataTableState();
}

class _ResponsiveDataTableState extends State<ResponsiveDataTable> {
  int? _sortColumnIndex;
  bool _sortAscending = true;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Card(
          elevation: 2,
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: ConstrainedBox(
                constraints: BoxConstraints(minWidth: constraints.maxWidth),
                child: DataTable(
                  headingRowColor: widget.headingRowColor,
                  sortColumnIndex: _sortColumnIndex,
                  sortAscending: _sortAscending,
                  columns: _sortableColumns(),
                  rows: _sortedRows(),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  List<DataColumn> _sortableColumns() {
    return [
      for (var index = 0; index < widget.columns.length; index++)
        DataColumn(
          label: widget.columns[index].label,
          tooltip: widget.columns[index].tooltip,
          numeric: widget.columns[index].numeric,
          onSort: (_, ascending) => _sortByColumn(index, ascending),
        ),
    ];
  }

  void _sortByColumn(int columnIndex, bool ascending) {
    setState(() {
      _sortColumnIndex = columnIndex;
      _sortAscending = ascending;
    });
  }

  List<DataRow> _sortedRows() {
    final formattedRows = widget.rows.map(_formatRowDates).toList();
    final sortColumnIndex = _sortColumnIndex;
    if (sortColumnIndex == null) return formattedRows;

    final sortedRows = List<DataRow>.of(formattedRows);
    sortedRows.sort((first, second) {
      final firstValue = _cellSortValue(first, sortColumnIndex);
      final secondValue = _cellSortValue(second, sortColumnIndex);
      final comparison = _compareValues(firstValue, secondValue);
      return _sortAscending ? comparison : -comparison;
    });
    return sortedRows;
  }

  DataRow _formatRowDates(DataRow row) {
    return DataRow(
      key: row.key,
      selected: row.selected,
      onSelectChanged: row.onSelectChanged,
      onLongPress: row.onLongPress,
      color: row.color,
      cells: row.cells.map((cell) {
        final child = cell.child;
        if (child is Text && child.data != null) {
          final formatted = _tryFormatDate(child.data!);
          if (formatted != null) {
            return DataCell(
              Text(
                formatted,
                style: child.style,
                textAlign: child.textAlign,
                overflow: child.overflow,
                maxLines: child.maxLines,
              ),
              placeholder: cell.placeholder,
              showEditIcon: cell.showEditIcon,
              onTap: cell.onTap,
              onLongPress: cell.onLongPress,
              onTapDown: cell.onTapDown,
              onDoubleTap: cell.onDoubleTap,
              onTapCancel: cell.onTapCancel,
            );
          }
        }
        return cell;
      }).toList(),
    );
  }

  String? _tryFormatDate(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty || trimmed == '-') return null;
    if (!trimmed.contains('/') && !trimmed.contains('-')) return null;

    final dt = _parseDate(trimmed);
    if (dt == null) return null;

    final day = dt.day.toString().padLeft(2, '0');
    final month = dt.month.toString().padLeft(2, '0');
    final year = dt.year.toString();
    final hour = dt.hour.toString().padLeft(2, '0');
    final minute = dt.minute.toString().padLeft(2, '0');
    return '$day/$month/$year $hour:$minute';
  }

  String _cellSortValue(DataRow row, int columnIndex) {
    if (columnIndex >= row.cells.length) return '';
    return _widgetText(row.cells[columnIndex].child).trim();
  }

  int _compareValues(String first, String second) {
    final firstEmpty = first.isEmpty || first == '-';
    final secondEmpty = second.isEmpty || second == '-';
    if (firstEmpty && secondEmpty) return 0;
    if (firstEmpty) return 1;
    if (secondEmpty) return -1;

    final firstNumber = _parseNumber(first);
    final secondNumber = _parseNumber(second);
    if (firstNumber != null && secondNumber != null) {
      return firstNumber.compareTo(secondNumber);
    }

    final firstDate = _parseDate(first);
    final secondDate = _parseDate(second);
    if (firstDate != null && secondDate != null) {
      return firstDate.compareTo(secondDate);
    }

    return first.toLowerCase().compareTo(second.toLowerCase());
  }

  num? _parseNumber(String value) {
    final normalized = value.replaceAll(',', '').trim();
    return num.tryParse(normalized);
  }

  DateTime? _parseDate(String value) {
    final dateMatch = RegExp(
      r'^(\d{1,2})/(\d{1,2})/(\d{4})(?:\s+(\d{1,2}):(\d{2})(?::(\d{2}))?(?:\s*(AM|PM))?)?$',
      caseSensitive: false,
    ).firstMatch(value.trim());

    if (dateMatch == null) return DateTime.tryParse(value);

    var hour = int.tryParse(dateMatch.group(4) ?? '0') ?? 0;
    final minute = int.tryParse(dateMatch.group(5) ?? '0') ?? 0;
    final second = int.tryParse(dateMatch.group(6) ?? '0') ?? 0;
    final ampm = dateMatch.group(7)?.toUpperCase();

    if (ampm == 'PM' && hour < 12) hour += 12;
    if (ampm == 'AM' && hour == 12) hour = 0;

    return DateTime(
      int.parse(dateMatch.group(3)!),
      int.parse(dateMatch.group(2)!),
      int.parse(dateMatch.group(1)!),
      hour,
      minute,
      second,
    );
  }

  String _widgetText(Widget widget) {
    if (widget is Text) {
      return widget.data ?? widget.textSpan?.toPlainText() ?? '';
    }
    if (widget is SelectableText) {
      return widget.data ?? widget.textSpan?.toPlainText() ?? '';
    }
    if (widget is Container && widget.child != null) {
      return _widgetText(widget.child!);
    }
    if (widget is Padding && widget.child != null) {
      return _widgetText(widget.child!);
    }
    if (widget is Center && widget.child != null) {
      return _widgetText(widget.child!);
    }
    if (widget is Align && widget.child != null) {
      return _widgetText(widget.child!);
    }
    if (widget is SizedBox && widget.child != null) {
      return _widgetText(widget.child!);
    }
    if (widget is DefaultTextStyle) return _widgetText(widget.child);
    if (widget is Row) return _joinWidgetTexts(widget.children);
    if (widget is Column) return _joinWidgetTexts(widget.children);
    if (widget is Wrap) return _joinWidgetTexts(widget.children);
    return '';
  }

  String _joinWidgetTexts(List<Widget> widgets) {
    return widgets.map(_widgetText).where((text) => text.isNotEmpty).join(' ');
  }
}
