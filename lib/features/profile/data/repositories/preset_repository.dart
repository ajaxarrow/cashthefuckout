import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:cashthefuckout/core/database/app_database.dart';
import 'package:cashthefuckout/core/theme/color_preset.dart';

class PresetRepository {
  final AppDatabase _db;
  const PresetRepository(this._db);

  Stream<List<ColorPreset>> watchCustomPresets() =>
      _db.select(_db.customColorPresets).watch().map(_mapRows);

  Future<List<ColorPreset>> loadCustomPresets() async {
    final rows = await _db.select(_db.customColorPresets).get();
    return _mapRows(rows);
  }

  List<ColorPreset> _mapRows(List<CustomColorPreset> rows) => rows.map(_fromRow).toList();

  ColorPreset _fromRow(CustomColorPreset r) => ColorPreset(
        id: r.id,
        name: r.name,
        isBuiltIn: false,
        lightPrimary: Color(r.lightPrimary),
        lightSecondary: Color(r.lightSecondary),
        lightAccent: Color(r.lightAccent),
        lightScaffold: r.lightScaffold != null ? Color(r.lightScaffold!) : null,
        lightSurface: r.lightSurface != null ? Color(r.lightSurface!) : null,
        darkPrimary: Color(r.darkPrimary),
        darkSecondary: Color(r.darkSecondary),
        darkAccent: Color(r.darkAccent),
        darkScaffold: r.darkScaffold != null ? Color(r.darkScaffold!) : null,
        darkSurface: r.darkSurface != null ? Color(r.darkSurface!) : null,
      );

  Future<String> createPreset(ColorPreset preset) async {
    final id = const Uuid().v4();
    await _db.into(_db.customColorPresets).insert(CustomColorPresetsCompanion(
          id: Value(id),
          name: Value(preset.name),
          lightPrimary: Value(preset.lightPrimary.toARGB32()),
          lightSecondary: Value(preset.lightSecondary.toARGB32()),
          lightAccent: Value(preset.lightAccent.toARGB32()),
          lightScaffold: Value(preset.lightScaffold?.toARGB32()),
          lightSurface: Value(preset.lightSurface?.toARGB32()),
          darkPrimary: Value(preset.darkPrimary.toARGB32()),
          darkSecondary: Value(preset.darkSecondary.toARGB32()),
          darkAccent: Value(preset.darkAccent.toARGB32()),
          darkScaffold: Value(preset.darkScaffold?.toARGB32()),
          darkSurface: Value(preset.darkSurface?.toARGB32()),
          createdAt: Value(DateTime.now().toIso8601String()),
        ));
    return id;
  }

  Future<void> updatePreset(ColorPreset preset) =>
      (_db.update(_db.customColorPresets)..where((t) => t.id.equals(preset.id)))
          .write(CustomColorPresetsCompanion(
            name: Value(preset.name),
            lightPrimary: Value(preset.lightPrimary.toARGB32()),
            lightSecondary: Value(preset.lightSecondary.toARGB32()),
            lightAccent: Value(preset.lightAccent.toARGB32()),
            lightScaffold: Value(preset.lightScaffold?.toARGB32()),
            lightSurface: Value(preset.lightSurface?.toARGB32()),
            darkPrimary: Value(preset.darkPrimary.toARGB32()),
            darkSecondary: Value(preset.darkSecondary.toARGB32()),
            darkAccent: Value(preset.darkAccent.toARGB32()),
            darkScaffold: Value(preset.darkScaffold?.toARGB32()),
            darkSurface: Value(preset.darkSurface?.toARGB32()),
          ));

  Future<void> deletePreset(String id) =>
      (_db.delete(_db.customColorPresets)..where((t) => t.id.equals(id))).go();
}
