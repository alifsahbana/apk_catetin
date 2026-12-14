import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/currency_formatter.dart';
import '../models/order_record.dart';
import '../providers/order_provider.dart';
import '../widgets/menu_image.dart';
import '../widgets/curved_header.dart';
import '../widgets/empty_state.dart';
import 'transaction_detail_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String _formatShortDate(DateTime dt) {
    try {
      return DateFormat('d MMM yyyy', 'id_ID').format(dt);
    } catch (_) {
      return DateFormat('d MMM yyyy').format(dt);
    }
  }

  String _formatFullDate(DateTime dt) {
    try {
      return DateFormat('EEEE, d MMMM yyyy', 'id_ID').format(dt);
    } catch (_) {
      return DateFormat('EEE, d MMM yyyy').format(dt);
    }
  }

  Future<void> _pickCalendarDate(BuildContext context, OrderProvider orderProv) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: orderProv.selectedDate.isAfter(now) ? now : orderProv.selectedDate,
      firstDate: DateTime(2024, 1, 1),
      lastDate: now,
      helpText: 'Pilih Tanggal Penjualan',
      cancelText: 'Batal',
      confirmText: 'Lihat',
      builder: (ctx, child) {
        return Theme(
          data: Theme.of(ctx).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppTheme.primaryGreen,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Color(0xFF0F172A),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      await orderProv.setSelectedDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: Consumer<OrderProvider>(
        builder: (context, orderProv, _) {
          String filterLabel = 'Hari Ini';
          if (orderProv.historyFilter == HistoryFilter.yesterday) {
            filterLabel = 'Kemarin';
          } else if (orderProv.historyFilter == HistoryFilter.customDate) {
            filterLabel = _formatShortDate(orderProv.selectedDate);
          } else if (orderProv.historyFilter == HistoryFilter.all) {
            filterLabel = 'Semua';
          }

          final now = DateTime.now();
          final todayOnly = DateTime(now.year, now.month, now.day);
          final selectedOnly = DateTime(
            orderProv.selectedDate.year,
            orderProv.selectedDate.month,
            orderProv.selectedDate.day,
          );
          final canGoNextDay = selectedOnly.isBefore(todayOnly);

          return RefreshIndicator(
            onRefresh: () => orderProv.loadAll(),
            child: CustomScrollView(
              slivers: [
                // 1. Curved Green Header
                SliverToBoxAdapter(
                  child: CurvedHeader(
                    height: 140,
                    child: SafeArea(
                      bottom: false,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 10, 16, 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Riwayat Penjualan',
                              style: GoogleFonts.poppins(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),

                            // Date Filter Pill: "Hari Ini ⌄"
                            Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: () => _showFilterSheet(context, orderProv),
                                borderRadius: BorderRadius.circular(20),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.1),
                                        blurRadius: 6,
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.calendar_today_rounded, size: 14, color: AppTheme.primaryGreen),
                                      const SizedBox(width: 6),
                                      Text(
                                        filterLabel,
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: const Color(0xFF0F172A),
                                        ),
                                      ),
                                      const Icon(Icons.arrow_drop_down_rounded, size: 18, color: Color(0xFF64748B)),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // 1b. Interactive Calendar / Date Navigator Bar
                if (orderProv.historyFilter != HistoryFilter.all)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 6),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.chevron_left_rounded, color: Color(0xFF334155)),
                              tooltip: 'Hari sebelumnya',
                              visualDensity: VisualDensity.compact,
                              onPressed: () {
                                orderProv.setSelectedDate(
                                  orderProv.selectedDate.subtract(const Duration(days: 1)),
                                );
                              },
                            ),
                            Expanded(
                              child: InkWell(
                                onTap: () => _pickCalendarDate(context, orderProv),
                                borderRadius: BorderRadius.circular(10),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 6),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(
                                        Icons.calendar_month_rounded,
                                        size: 16,
                                        color: AppTheme.primaryGreen,
                                      ),
                                      const SizedBox(width: 6),
                                      Flexible(
                                        child: Text(
                                          _formatFullDate(orderProv.selectedDate),
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.poppins(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700,
                                            color: const Color(0xFF0F172A),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            IconButton(
                              icon: Icon(
                                Icons.chevron_right_rounded,
                                color: canGoNextDay
                                    ? const Color(0xFF334155)
                                    : const Color(0xFFCBD5E1),
                              ),
                              tooltip: 'Hari berikutnya',
                              visualDensity: VisualDensity.compact,
                              onPressed: canGoNextDay
                                  ? () {
                                      orderProv.setSelectedDate(
                                        orderProv.selectedDate.add(const Duration(days: 1)),
                                      );
                                    }
                                  : null,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                // 2. 3 Stat Cards in a Row
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 18),
                    child: Row(
                      children: [
                        // Card 1: Total Pendapatan
                        Expanded(
                          child: _MockupStatCard(
                            icon: Icons.attach_money_rounded,
                            iconBg: const Color(0xFFDCFCE7),
                            iconColor: AppTheme.primaryGreen,
                            value: CurrencyFormatter.format(orderProv.filteredRevenue),
                            label: 'Total Pendapatan',
                            isCurrency: true,
                          ),
                        ),
                        const SizedBox(width: 8),

                        // Card 2: Total Pesanan
                        Expanded(
                          child: _MockupStatCard(
                            icon: Icons.local_drink_rounded,
                            iconBg: const Color(0xFFE0F2FE),
                            iconColor: const Color(0xFF0284C7),
                            value: '${orderProv.filteredOrderCount}',
                            label: 'Total Pesanan',
                          ),
                        ),
                        const SizedBox(width: 8),

                        // Card 3: Total Gelas
                        Expanded(
                          child: _MockupStatCard(
                            icon: Icons.wine_bar_rounded,
                            iconBg: const Color(0xFFFEF3C7),
                            iconColor: const Color(0xFFD97706),
                            value: '${orderProv.filteredCups}',
                            label: 'Total Gelas',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // 3. Section Title: "Daftar Transaksi"
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
                    child: Text(
                      'Daftar Transaksi',
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF0F172A),
                      ),
                    ),
                  ),
                ),

                // 4. Transactions List
                if (orderProv.completedOrders.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: EmptyStateWidget(
                      emoji: '📋',
                      title: 'Belum Ada Transaksi',
                      description: 'Pesanan yang selesai akan langsung tercatat dan dihitung otomatis di sini.',
                    ),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 30),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, idx) {
                          final order = orderProv.completedOrders[idx];
                          return _MockupTransactionTile(
                            order: order,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => TransactionDetailScreen(order: order),
                                ),
                              );
                            },
                          );
                        },
                        childCount: orderProv.completedOrders.length,
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showFilterSheet(BuildContext context, OrderProvider orderProv) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.today_rounded, color: AppTheme.primaryGreen),
                title: const Text('Hari Ini'),
                selected: orderProv.historyFilter == HistoryFilter.today,
                onTap: () {
                  orderProv.setHistoryFilter(HistoryFilter.today);
                  Navigator.pop(ctx);
                },
              ),
              ListTile(
                leading: const Icon(Icons.history_rounded, color: Color(0xFF0284C7)),
                title: const Text('Kemarin'),
                selected: orderProv.historyFilter == HistoryFilter.yesterday,
                onTap: () {
                  orderProv.setHistoryFilter(HistoryFilter.yesterday);
                  Navigator.pop(ctx);
                },
              ),
              ListTile(
                leading: const Icon(Icons.calendar_month_rounded, color: AppTheme.primaryGreen),
                title: const Text('Pilih Tanggal (Kalender)'),
                subtitle: Text(
                  orderProv.historyFilter == HistoryFilter.customDate
                      ? _formatFullDate(orderProv.selectedDate)
                      : 'Cek pendapatan pada tanggal tertentu',
                  style: const TextStyle(fontSize: 12),
                ),
                selected: orderProv.historyFilter == HistoryFilter.customDate,
                onTap: () {
                  Navigator.pop(ctx);
                  _pickCalendarDate(context, orderProv);
                },
              ),
              ListTile(
                leading: const Icon(Icons.all_inclusive_rounded, color: Color(0xFFD97706)),
                title: const Text('Semua'),
                selected: orderProv.historyFilter == HistoryFilter.all,
                onTap: () {
                  orderProv.setHistoryFilter(HistoryFilter.all);
                  Navigator.pop(ctx);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MockupStatCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String value;
  final String label;
  final bool isCurrency;

  const _MockupStatCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.value,
    required this.label,
    this.isCurrency = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: iconBg,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: isCurrency ? 13 : 18,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF0F172A),
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }
}

class _MockupTransactionTile extends StatelessWidget {
  final OrderRecord order;
  final VoidCallback onTap;

  const _MockupTransactionTile({required this.order, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final firstItem = order.items.isNotEmpty ? order.items.first : null;
    final timeStr = order.completedAt != null
        ? CurrencyFormatter.formatTime(order.completedAt!)
        : CurrencyFormatter.formatTime(order.createdAt);
    final queueStr = '#${order.queueNumber.toString().padLeft(3, '0')}';

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          clipBehavior: Clip.antiAlias,
          child: MenuImage(
            imageSource: firstItem?.imageAsset,
            fallbackEmoji: firstItem?.emoji ?? '🥤',
            fallbackFontSize: 22,
          ),
        ),
        title: Text(
          '$queueStr • $timeStr',
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF0F172A),
          ),
        ),
        subtitle: Text(
          order.displayName,
          style: GoogleFonts.poppins(fontSize: 12, color: const Color(0xFF64748B)),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              CurrencyFormatter.format(order.totalPrice),
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF0F172A),
              ),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.chevron_right_rounded, color: Color(0xFF94A3B8), size: 18),
          ],
        ),
      ),
    );
  }
}
