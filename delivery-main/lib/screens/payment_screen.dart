import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../routes/app_routes.dart';
import '../theme/foodgo_colors.dart';

/// Frame Figma: **Payment**
class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int _selectedMethod = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FoodgoColors.surface,
      appBar: AppBar(
        backgroundColor: FoodgoColors.surface,
        foregroundColor: FoodgoColors.textDark,
        elevation: 0,
        title: Text(
          'Pago',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Resumen del pedido',
            style: GoogleFonts.roboto(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: FoodgoColors.textDark,
            ),
          ),
          const SizedBox(height: 16),
          _tile('Subtotal', r'$12.99'),
          _tile('Env\u00edo', r'$2.00'),
          const Divider(height: 32),
          _tile('Total', r'$14.99', bold: true),
          const SizedBox(height: 32),
          Text(
            'M\u00e9todo de pago',
            style: GoogleFonts.roboto(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: FoodgoColors.textDark,
            ),
          ),
          const SizedBox(height: 12),
          _paymentOption(
            label: 'Tarjeta de cr\u00e9dito',
            maskedNumber: '5105 **** **** 0505',
            selected: _selectedMethod == 0,
            brandWidget: _mastercardLogo(),
            onTap: () => setState(() => _selectedMethod = 0),
          ),
          const SizedBox(height: 14),
          _paymentOption(
            label: 'Tarjeta Visa',
            maskedNumber: '3566 **** **** 0505',
            selected: _selectedMethod == 1,
            brandWidget: Text(
              'VISA',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1A4FB5),
              ),
            ),
            onTap: () => setState(() => _selectedMethod = 1),
          ),
          const SizedBox(height: 24),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: FoodgoColors.primary,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.popupMessage);
            },
            child: Text(
              'Confirmar pago',
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tile(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.roboto(
              color: FoodgoColors.textMuted,
              fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
            ),
          ),
          Text(
            value,
            style: GoogleFonts.roboto(
              fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
              color: FoodgoColors.textDark,
            ),
          ),
        ],
      ),
    );
  }

  Widget _paymentOption({
    required String label,
    required String maskedNumber,
    required bool selected,
    required Widget brandWidget,
    required VoidCallback onTap,
  }) {
    final backgroundColor =
        selected ? FoodgoColors.textDark : const Color(0xFFF7F7F7);
    final primaryTextColor =
        selected ? FoodgoColors.surface : FoodgoColors.textDark;
    final secondaryTextColor =
        selected ? Colors.white70 : FoodgoColors.textMuted;
    final borderColor =
        selected ? Colors.transparent : const Color(0xFFEDEDED);

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: borderColor),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: selected ? 0.12 : 0.05),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            SizedBox(width: 52, child: Center(child: brandWidget)),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: GoogleFonts.roboto(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: primaryTextColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    maskedNumber,
                    style: GoogleFonts.roboto(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: secondaryTextColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color:
                      selected ? FoodgoColors.surface : const Color(0xFFE0E0E0),
                  width: 2,
                ),
              ),
              child: selected
                  ? Center(
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: FoodgoColors.surface,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _mastercardLogo() {
    return SizedBox(
      width: 42,
      height: 28,
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Positioned(
            left: 2,
            child: Container(
              width: 24,
              height: 24,
              decoration: const BoxDecoration(
                color: Color(0xFFEA001B),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            left: 16,
            child: Container(
              width: 24,
              height: 24,
              decoration: const BoxDecoration(
                color: Color(0xFFFF8C1A),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned.fill(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Text(
                'Mastercard',
                style: GoogleFonts.roboto(
                  fontSize: 7,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
