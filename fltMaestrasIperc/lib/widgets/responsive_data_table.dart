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
    this.mobileBreakpoint = 720,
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
  late final ScrollController _horizontalController;
  late final ScrollController _verticalController;
  int? _sortColumnIndex;
  bool _sortAscending = true;

  @override
  void initState() {
    super.initState();
    _horizontalController = ScrollController();
    _verticalController = ScrollController();
  }

  @override
  void dispose() {
    _horizontalController.dispose();
    _verticalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < widget.mobileBreakpoint) {
          final items = widget.mobileItems ?? _mobileItemsFromRows();
          return ListView.separated(
            itemCount: items.length,
            primary: false,
            itemBuilder: (context, index) => _MobileTableCard(
              item: items[index],
            ),
            separatorBuilder: (context, index) => const SizedBox(height: 12),
          );
        }

        final tableHeight = _desktopTableHeight(context);

        return Card(
          elevation: 2,
          clipBehavior: Clip.antiAlias,
          child: SizedBox(
            height: tableHeight,
            child: RawScrollbar(
              controller: _horizontalController,
              thumbVisibility: true,
              trackVisibility: true,
              thickness: 10,
              radius: const Radius.circular(8),
              scrollbarOrientation: ScrollbarOrientation.bottom,
              notificationPredicate: (notification) =>
                  notification.metrics.axis == Axis.horizontal,
              child: SingleChildScrollView(
                controller: _horizontalController,
                scrollDirection: Axis.horizontal,
                primary: false,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minWidth: constraints.maxWidth),
                  child: RawScrollbar(
                    controller: _verticalController,
                    thumbVisibility: widget.rows.length > 8,
                    trackVisibility: widget.rows.length > 8,
                    thickness: 10,
                    radius: const Radius.circular(8),
                    child: SingleChildScrollView(
                      controller: _verticalController,
                      primary: false,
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
              ),
            ),
          ),
        );
      },
    );
  }

  double _desktopTableHeight(BuildContext context) {
    const headingHeight = 56.0;
    const rowHeight = 48.0;
    const scrollbarHeight = 16.0;
    final contentHeight = headingHeight + (widget.rows.length * rowHeight);
    final layoutBox = context.findRenderObject() as RenderBox?;
    final topOffset = layoutBox?.localToGlobal(Offset.zero).dy ?? 0;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final availableHeight = screenHeight - topOffset - 16;
    final maxHeight =
        availableHeight > 0 ? availableHeight : screenHeight * 0.82;

    return (contentHeight + scrollbarHeight).clamp(
      headingHeight + rowHeight + scrollbarHeight,
      maxHeight,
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
    final sortColumnIndex = _sortColumnIndex;
    if (sortColumnIndex == null) return widget.rows;

    final sortedRows = List<DataRow>.of(widget.rows);
    sortedRows.sort((first, second) {
      final firstValue = _cellSortValue(first, sortColumnIndex);
      final secondValue = _cellSortValue(second, sortColumnIndex);
      final comparison = _compareValues(firstValue, secondValue);
      return _sortAscending ? comparison : -comparison;
    });

    return sortedRows;
  }

  String _cellSortValue(DataRow row, int columnIndex) {
    if (columnIndex >= row.cells.length) return '';
    return _widgetText(row.cells[columnIndex].child).trim();
  }

  int _compareValues(String first, String second) {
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

  List<ResponsiveTableItem> _mobileItemsFromRows() {
    return widget.rows.map((row) {
      final cells = row.cells;
      final hasAction = _columnLabel(0).toLowerCase() == 'acciones';
      final firstDataIndex = hasAction ? 1 : 0;
      final titleIndex = hasAction
          ? (cells.length > 2 ? 2 : firstDataIndex)
          : (cells.length > 2 ? 2 : (cells.length > 1 ? 1 : 0));
      final subtitleIndex = firstDataIndex < cells.length ? firstDataIndex : -1;

      return ResponsiveTableItem(
        action: hasAction && cells.isNotEmpty ? cells.first.child : null,
        title: cells.length > titleIndex
            ? cells[titleIndex].child
            : const Text('-'),
        subtitle: subtitleIndex >= 0
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('${_columnLabel(subtitleIndex)}: '),
                  Flexible(child: cells[subtitleIndex].child),
                ],
              )
            : null,
        fields: [
          for (var index = firstDataIndex; index < cells.length; index++)
            if (index != titleIndex &&
                index != subtitleIndex &&
                !_isAuditColumn(_columnLabel(index)))
              ResponsiveTableField(
                label: _columnLabel(index),
                value: cells[index].child,
              ),
        ],
      );
    }).toList();
  }

  String _columnLabel(int index) {
    if (index >= widget.columns.length) return '';
    final label = widget.columns[index].label;
    if (label is Text && label.data != null) return label.data!;
    return '';
  }

  bool _isAuditColumn(String label) {
    final normalized = label.toLowerCase();
    return normalized.contains('usuario registro') ||
        normalized.contains('fecha registro') ||
        normalized.contains('usuario modific') ||
        normalized.contains('fecha modific') ||
        normalized.contains('usuario creaci') ||
        normalized.contains('fecha creaci') ||
        normalized.contains('usuario actualiz') ||
        normalized.contains('fecha actualiz');
  }
}

class _MobileTableCard extends StatelessWidget {
  const _MobileTableCard({required this.item});

  final ResponsiveTableItem item;

  @override
  Widget build(BuildContext context) {
    final visibleFields =
        item.fields.where((field) => field.showInMobile).toList();

    return Card(
      elevation: 2,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (item.action != null) ...[
                  SizedBox(width: 44, height: 44, child: item.action),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DefaultTextStyle.merge(
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        child: item.title,
                      ),
                      if (item.subtitle != null) ...[
                        const SizedBox(height: 4),
                        DefaultTextStyle.merge(
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            fontSize: 13,
                          ),
                          child: item.subtitle!,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            if (visibleFields.isNotEmpty) ...[
              const Divider(height: 20),
              ...visibleFields.map(
                (field) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 128,
                        child: Text(
                          field.label,
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: field.value),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
