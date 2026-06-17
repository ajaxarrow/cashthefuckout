import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/features/funding_source_types/presentation/providers/funding_source_types_provider.dart';

class FundingSourceTypesScreen extends ConsumerWidget {
  const FundingSourceTypesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final types = ref.watch(fundingSourceTypesProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Income Sources')),
      body: types.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (list) => list.isEmpty
            ? const Center(child: Text('No income sources yet.\nTap + to add one.', textAlign: TextAlign.center))
            : ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, i) {
                  final type = list[i];
                  return ListTile(
                    title: Text(type.name),
                    onLongPress: () => _showArchiveDialog(context, ref, type.id, type.name),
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
        content: const Text('This income source will be hidden from lists.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () async {
              try {
                await ref.read(fundingSourceTypeRepositoryProvider).archive(id);
              } catch (_) {}
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Archive'),
          ),
        ],
      ),
    );
  }

  void _showAddSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _AddFundingSourceTypeSheet(
        onAdd: (name) async {
          await ref.read(fundingSourceTypeRepositoryProvider).create(name: name);
          if (ctx.mounted) Navigator.pop(ctx);
        },
      ),
    );
  }
}

class _AddFundingSourceTypeSheet extends StatefulWidget {
  final Future<void> Function(String name) onAdd;
  const _AddFundingSourceTypeSheet({required this.onAdd});
  @override State<_AddFundingSourceTypeSheet> createState() => _AddFundingSourceTypeSheetState();
}

class _AddFundingSourceTypeSheetState extends State<_AddFundingSourceTypeSheet> {
  final _nameCtrl = TextEditingController();
  @override void dispose() { _nameCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(left: 24, right: 24, top: 24, bottom: MediaQuery.of(context).viewInsets.bottom + 24),
    child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Add Income Source', style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 16),
      TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Source name', border: OutlineInputBorder())),
      const SizedBox(height: 16),
      SizedBox(width: double.infinity, child: ElevatedButton(
        onPressed: () async {
          final name = _nameCtrl.text.trim();
          if (name.isEmpty) return;
          await widget.onAdd(name);
        },
        child: const Text('Add Income Source'),
      )),
    ]),
  );
}
