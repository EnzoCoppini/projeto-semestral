import 'package:flutter/material.dart';

String formatarData(DateTime d) =>
    '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

Widget campo(Widget child, {double largura = 260}) =>
    SizedBox(width: largura, child: child);
