import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cashthefuckout/core/widgets/brutalist_empty_state.dart';
import 'package:cashthefuckout/features/categories/presentation/providers/categories_provider.dart';
import 'package:cashthefuckout/core/utils/localized_text.dart';

class CategoriesScreen extends ConsumerWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesProvider);
    return Scaffold(
      appBar: AppBar(title: const LocalizedText('SPENDING CATEGORIES')),
      body: categories.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (list) => list.isEmpty
            ? BrutalistEmptyState(
                icon: PhosphorIcons.tag(PhosphorIconsStyle.bold),
                title: 'NO CATEGORIES YET.',
                subtitle: 'TAP + TO ADD ONE.',
              )
            : ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, i) {
                  final category = list[i];
                  return ListTile(
                    title: Text(category.name),
                    onLongPress: () => _showArchiveDialog(context, ref, category.id, category.name),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddSheet(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showArchiveDialog(BuildContext context, WidgetRef ref, String id, String name) {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Archive "$name"?'),
        content: const LocalizedText('This category will be hidden from lists.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const LocalizedText('Cancel')),
          TextButton(
            onPressed: () async {
              try {
                await ref.read(categoryRepositoryProvider).archive(id);
              } catch (_) {}
              if (context.mounted) Navigator.pop(context);
            },
            child: const LocalizedText('Archive'),
          ),
        ],
      ),
    );
  }

  void _showAddSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _AddCategorySheet(
        onAdd: (name) async {
          await ref.read(categoryRepositoryProvider).create(name: name);
          if (ctx.mounted) Navigator.pop(ctx);
        },
      ),
    );
  }
}

class _AddCategorySheet extends StatefulWidget {
  final Future<void> Function(String name) onAdd;
  const _AddCategorySheet({required this.onAdd});
  @override State<_AddCategorySheet> createState() => _AddCategorySheetState();
}

class _AddCategorySheetState extends State<_AddCategorySheet> {
  final _nameCtrl = TextEditingController();
  @override void dispose() { _nameCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(left: 24, right: 24, top: 24, bottom: MediaQuery.of(context).viewInsets.bottom + 24),
    child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
      LocalizedText('Add Category', style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 16),
      TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Category name', border: OutlineInputBorder())),
      const SizedBox(height: 16),
      SizedBox(width: double.infinity, child: ElevatedButton(
        onPressed: () async {
          final name = _nameCtrl.text.trim();
          if (name.isEmpty) return;
          await widget.onAdd(name);
        },
        child: const LocalizedText('Add Category'),
      )),
    ]),
  );
}
