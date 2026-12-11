import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/currency_formatter.dart';
import '../models/order_record.dart';
import '../models/order_item.dart';
import '../providers/order_provider.dart';

class QueueOrderCard extends StatefulWidget {
  final OrderRecord order;

  const QueueOrderCard({super.key, required this.order});

  @override
  State<QueueOrderCard> createState() => _QueueOrderCardState();
}

class _QueueOrderCardState extends State<QueueOrderCard> {
  // Local state for checking items during preparation
  final Set<int> _preparedItemIndices = {};

  @override
  Widget build(BuildContext context) {
    final order = widget.order;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppTheme.borderColor),
      ),
      elevation: 1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Card
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              color: Color(0xFFF0FDF4),
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              border: Border(bottom: BorderSide(color: AppTheme.borderColor)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryGreen,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '#${order.queueNumber}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      order.displayName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF166534),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.access_time_rounded, size: 14, color: Color(0xFF64748B)),
                    const SizedBox(width: 4),
                    Text(
                      CurrencyFormatter.formatTime(order.createdAt),
                      style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      CurrencyFormatter.format(order.totalPrice),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.primaryGreen,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Daftar Item dengan Checklist Blender
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(vertical: 6),
            itemCount: order.items.length,
            separatorBuilder: (context, index) => const Divider(height: 1, indent: 16, endIndent: 16),
            itemBuilder: (context, idx) {
              final item = order.items[idx];
              final isPrepared = _preparedItemIndices.contains(idx);

              return _ItemCheckTile(
                item: item,
                isPrepared: isPrepared,
                onToggle: () {
                  setState(() {
                    if (isPrepared) {
                      _preparedItemIndices.remove(idx);
                    } else {
                      _preparedItemIndices.add(idx);
                    }
                  });
                },
              );
            },
          ),

          // Tombol Selesai & Serahkan
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 6, 14, 14),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => _confirmCompleteOrder(context),
                icon: const Icon(Icons.check_circle_rounded),
                label: const Text('Selesai Dibuat & Serahkan'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.primaryGreen,
                  minimumSize: const Size(double.infinity, 52),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmCompleteOrder(BuildContext context) {
    final order = widget.order;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text('Serahkan Pesanan?', style: TextStyle(fontWeight: FontWeight.w700)),
        content: Text(
          'Pesanan "${order.displayName}" (${CurrencyFormatter.format(order.totalPrice)}) '
          'telah selesai diracik dan akan dipindahkan ke Riwayat Penjualan.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.pop(ctx);
              final orderProv = context.read<OrderProvider>();
              final success = await orderProv.completeOrder(order.id!);

              if (context.mounted) {
                if (success) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Row(
                        children: [
                          const Icon(Icons.check_circle_rounded, color: Colors.white),
                          const SizedBox(width: 8),
                          Text('${order.displayName} selesai & tercatat di Riwayat!'),
                        ],
                      ),
                      backgroundColor: AppTheme.primaryGreen,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(orderProv.errorMessage ?? 'Gagal menyelesaikan pesanan.'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              }
            },
            style: FilledButton.styleFrom(backgroundColor: AppTheme.primaryGreen),
            child: const Text('Ya, Serahkan'),
          ),
        ],
      ),
    );
  }
}

class _ItemCheckTile extends StatelessWidget {
  final OrderItem item;
  final bool isPrepared;
  final VoidCallback onToggle;

  const _ItemCheckTile({
    required this.item,
    required this.isPrepared,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final isTanpaGula = item.sugar == 'Tanpa Gula';
    final isSedikitGula = item.sugar == 'Sedikit Gula';

    return InkWell(
      onTap: onToggle,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Checkbox(
              value: isPrepared,
              onChanged: (_) => onToggle(),
              activeColor: AppTheme.primaryGreen,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          '${item.qty}x ${item.menuSnapshot}',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: isPrepared ? const Color(0xFF94A3B8) : const Color(0xFF1E293B),
                            decoration: isPrepared ? TextDecoration.lineThrough : null,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      // BADGE GULA (Krusial agar tidak terlewat penjual)
                      if (isTanpaGula)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppTheme.sugarNoneText, // Merah solid #DC2626
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            '⚠️ TANPA GULA',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                        )
                      else if (isSedikitGula)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppTheme.sugarLessBg,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(color: AppTheme.sugarLessText),
                          ),
                          child: const Text(
                            'Sedikit Gula',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.sugarLessText,
                            ),
                          ),
                        ),
                    ],
                  ),
                  if (item.ice != 'Es Normal' || item.note.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 8,
                      children: [
                        if (item.ice != 'Es Normal')
                          Text(
                            '🧊 ${item.ice}',
                            style: const TextStyle(fontSize: 12, color: Color(0xFF0284C7), fontWeight: FontWeight.w600),
                          ),
                        if (item.note.isNotEmpty)
                          Text(
                            '📝 ${item.note}',
                            style: const TextStyle(fontSize: 12, color: Color(0xFFB45309), fontStyle: FontStyle.italic),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
