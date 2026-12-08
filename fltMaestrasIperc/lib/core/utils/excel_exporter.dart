import 'package:excel/excel.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
// Imports condicionales
import 'dart:io' if (dart.library.html) 'dart:io';
import 'package:path_provider/path_provider.dart';

// Import para Web
import 'dart:html' as html if (dart.library.io) '';

class ExcelExporter {
  /// Exporta datos a un archivo Excel
  /// 
  /// [fileName]: Nombre del archivo (sin extensión)
  /// [sheetName]: Nombre de la hoja
  /// [headers]: Lista de encabezados de las columnas
  /// [rows]: Lista de filas, donde cada fila es una lista de valores
  /// 
  /// Retorna la ruta del archivo creado o null si hubo error
  static Future<String?> exportToExcel({
    required String fileName,
    required String sheetName,
    required List<String> headers,
    required List<List<dynamic>> rows,
  }) async {
    try {
      // Crear un nuevo documento Excel
      var excel = Excel.createExcel();
      
      // Crear la hoja con el nombre especificado
      Sheet sheet = excel[sheetName];
      
      // Eliminar todas las hojas excepto la que acabamos de crear
      List<String> sheetsToDelete = [];
      for (var name in excel.sheets.keys) {
        if (name != sheetName) {
          sheetsToDelete.add(name);
        }
      }
      for (var name in sheetsToDelete) {
        excel.delete(name);
      }
      
      // Agregar encabezados con estilo
      for (int i = 0; i < headers.length; i++) {
        var cell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0));
        cell.value = TextCellValue(headers[i]);
        cell.cellStyle = CellStyle(
          bold: true,
          fontSize: 12,
          backgroundColorHex: ExcelColor.blue,
          fontColorHex: ExcelColor.white,
        );
      }
      
      // Agregar datos
      for (int rowIndex = 0; rowIndex < rows.length; rowIndex++) {
        var row = rows[rowIndex];
        for (int colIndex = 0; colIndex < row.length; colIndex++) {
          var cell = sheet.cell(
            CellIndex.indexByColumnRow(
              columnIndex: colIndex,
              rowIndex: rowIndex + 1, // +1 porque la fila 0 es para encabezados
            ),
          );
          
          var value = row[colIndex];
          if (value == null || value == '-') {
            cell.value = TextCellValue('');
          } else if (value is String) {
            cell.value = TextCellValue(value);
          } else if (value is int) {
            cell.value = IntCellValue(value);
          } else if (value is double) {
            cell.value = DoubleCellValue(value);
          } else {
            cell.value = TextCellValue(value.toString());
          }
        }
      }
      
      // Ajustar ancho de columnas según el contenido
      for (int i = 0; i < headers.length; i++) {
        int maxLength = headers[i].length;

        for (var row in rows) {
          if (i < row.length) {
            final length = row[i]?.toString().length ?? 0;

            if (length > maxLength) {
              maxLength = length;
            }
          }
        }

        // Agregar espacio adicional y establecer un ancho máximo
        sheet.setColumnWidth(
          i,
          (maxLength + 3).clamp(12, 60).toDouble(),
        );
      }
      
      // Codificar el archivo a bytes (sin descargar automáticamente)
      var fileBytes = excel.encode();
      if (fileBytes != null) {
        if (kIsWeb) {
          // Para Web, descargar directamente con nuestro método
          _downloadFileWeb(fileBytes, '$fileName.xlsx');
          return fileName;
        } else {
          // Para plataformas móviles y desktop
          Directory? directory;
          
          if (Platform.isAndroid) {
            directory = await getExternalStorageDirectory();
          } else if (Platform.isIOS) {
            directory = await getApplicationDocumentsDirectory();
          } else if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
            directory = await getDownloadsDirectory();
          }
          
          if (directory != null) {
            String filePath = '${directory.path}/$fileName.xlsx';
            File file = File(filePath);
            await file.writeAsBytes(fileBytes);
            return filePath;
          }
        }
      }
      
      return null;
    } catch (e) {
      print('Error al exportar a Excel: $e');
      return null;
    }
  }
  
  /// Genera un nombre de archivo con fecha actual
  /// Formato: NombreArchivo_YYYY-MM-DD
  static String generateFileNameWithDate(String baseName) {
    final now = DateTime.now();
    final dateStr = '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    return '${baseName}_$dateStr';
  }
  
  /// Método para descargar archivo en Web
  static void _downloadFileWeb(List<int> bytes, String fileName) {
    if (kIsWeb) {
      // ignore: undefined_prefixed_name
      final blob = html.Blob([bytes], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
      // ignore: undefined_prefixed_name
      final url = html.Url.createObjectUrlFromBlob(blob);
      // ignore: undefined_prefixed_name
      final anchor = html.AnchorElement()
        ..href = url
        ..style.display = 'none'
        ..download = fileName;
      // ignore: undefined_prefixed_name
      html.document.body?.children.add(anchor);
      anchor.click();
      // ignore: undefined_prefixed_name
      html.document.body?.children.remove(anchor);
      // ignore: undefined_prefixed_name
      html.Url.revokeObjectUrl(url);
    }
  }
}
