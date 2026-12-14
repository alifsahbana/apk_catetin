import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme.dart';
import '../core/currency_formatter.dart';
import '../models/juice_menu.dart';
import 'menu_image.dart';

class JuiceCard extends StatelessWidget {
  final JuiceMenu menu;
  final VoidCallback onTap;
  final VoidCallback? onEdit;

  const JuiceCard({
    super.key,
    required this.menu,
    required this.onTap,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        onLongPress: onEdit,
        borderRadius: BorderRadius.circular(14),
        child: Ink(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFE2E8F0)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.025),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Symmetrical Square Image Container
              Expanded(
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.vertical(top: Radius.circular(13)),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: MenuImage(
                        imageSource: menu.imageAsset,
                        fallbackEmoji: menu.emoji,
                        fallbackWidget: _buildEmojiFallback(),
                      ),
                    ),

                    // Top Left: Small Edit Icon (Taps to edit price/menu)
                    if (onEdit != null)
                      Positioned(
                        top: 4,
                        left: 4,
                        child: InkWell(
                          onTap: onEdit,
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.85),
                              shape: BoxShape.circle,
                              border: Border.all(color: const Color(0xFFCBD5E1)),
                            ),
                            child: const Icon(
                              Icons.edit_outlined,
                              color: Color(0xFF475569),
                              size: 13,
                            ),
                          ),
                        ),
                      ),

                    // Top Right: Small Green Circular "+" Button
                    Positioned(
                      top: 4,
                      right: 4,
                      child: Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: AppTheme.primaryGreen,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.primaryGreen.withValues(alpha: 0.35),
                              blurRadius: 4,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.add_rounded,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Title & Price below image
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      menu.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 1),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          CurrencyFormatter.format(menu.price),
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.primaryGreenDark,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmojiFallback() {
    Color tint;
    switch (menu.category) {
      case 'Pop Ice':
        tint = const Color(0xFFFDF2F8);
        break;
      case 'Coklat':
        tint = const Color(0xFFFEF3C7);
        break;
      case 'Kopi':
        tint = const Color(0xFFF5F5F4);
        break;
      default:
        tint = const Color(0xFFF0FDF4);
    }

    return Container(
      color: tint,
      alignment: Alignment.center,
      child: Text(
        menu.emoji,
        style: const TextStyle(fontSize: 38),
      ),
    );
  }
}
