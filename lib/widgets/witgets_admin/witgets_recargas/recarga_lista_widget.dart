import 'package:flutter/material.dart';
import '../../../models/models_admin/recarga_model.dart';

class RecargaListaWidget extends StatelessWidget {
  final List<Recarga> recargas;
  final bool loading;

  const RecargaListaWidget({
    super.key,
    required this.recargas,
    required this.loading,
  });

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (recargas.isEmpty) {
      return const Center(child: Text("No hay recargas"));
    }

    return ListView.builder(
      itemCount: recargas.length,
      itemBuilder: (_, i) {
        final r = recargas[i];

        return Card(
          margin: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 5,
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.green,
              child: Text(
                "\$${r.monto.toStringAsFixed(0)}",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            title: Text("Tarjeta: ${r.uid}"),
            subtitle: Text(
              "Saldo: \$${r.saldoAntes.toStringAsFixed(2)} → \$${r.saldoDespues.toStringAsFixed(2)}\n${r.fechaFormateada}",
            ),
            trailing: Chip(
              label: Text(
                r.metodo,
                style: const TextStyle(fontSize: 10),
              ),
              backgroundColor: Colors.grey[300],
            ),
            isThreeLine: true,
          ),
        );
      },
    );
  }
}