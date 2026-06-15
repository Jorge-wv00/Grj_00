import 'package:flutter/material.dart';
import '../../../config/theme.dart';

class SaldoCard extends StatefulWidget {
  final String? uid;
  final double saldo;
  final bool tieneTarjeta;
  final VoidCallback onRefrescar; // ← callback para refrescar desde el padre

  const SaldoCard({
    super.key,
    required this.uid,
    required this.saldo,
    required this.tieneTarjeta,
    required this.onRefrescar,
  });

  @override
  State<SaldoCard> createState() => _SaldoCardState();
}

class _SaldoCardState extends State<SaldoCard> {
  bool _saldoVisible = true;

  void _toggleSaldo() {
    if (_saldoVisible) {
      // 👁️ Saldo visible → ocultar (NO refresca)
      setState(() => _saldoVisible = false);
    } else {
      // 👁️ Saldo oculto → refrescar y mostrar
      widget.onRefrescar();
      setState(() => _saldoVisible = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🎫 UID TARJETA
          Row(
            children: [
              const Text(
                "Tarjeta",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                widget.tieneTarjeta ? widget.uid! : "---",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // 💰 SALDO + BOTÓN OJO
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Saldo Disponible",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // 💵 SALDO O PUNTOS
                    Text(
                      _saldoVisible
                          ? widget.tieneTarjeta
                              ? "\$${widget.saldo.toStringAsFixed(2)}"
                              : "\$0.00"
                          : "••••••",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // 👁️ BOTÓN OJO
              GestureDetector(
                onTap: _toggleSaldo,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    _saldoVisible
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}