import 'package:flutter/material.dart';

/// Ecrã para carregar um jogo gravado. Placeholder até existir sistema de gravação.
class LoadGameScreen extends StatelessWidget {
  const LoadGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Carregar Jogo'),
        backgroundColor: const Color(0xFF1A1A2E),
        foregroundColor: const Color(0xFFB388FF),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color(0xFF0D0D1A),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.folder_off_rounded,
                  size: 80,
                  color: Colors.white.withOpacity(0.4),
                ),
                const SizedBox(height: 24),
                Text(
                  'Nenhum jogo gravado',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white.withOpacity(0.9),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  'Esta funcionalidade será disponibilizada numa atualização futura.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.6),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                FilledButton.icon(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: const Text('Voltar'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF7C4DFF),
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
