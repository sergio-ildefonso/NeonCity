import 'package:flutter/material.dart';

/// Ecrã de configurações do jogo.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _soundEnabled = true;
  bool _musicEnabled = true;
  double _volume = 0.8;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configurações'),
        backgroundColor: const Color(0xFF1A1A2E),
        foregroundColor: const Color(0xFFB388FF),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color(0xFF0D0D1A),
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          children: [
            const SizedBox(height: 16),
            _sectionTitle('Áudio'),
            SwitchListTile(
              title: Text(
                'Som',
                style: TextStyle(color: Colors.white.withOpacity(0.9)),
              ),
              subtitle: Text(
                'Efeitos sonoros do jogo',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white.withOpacity(0.5),
                ),
              ),
              value: _soundEnabled,
              onChanged: (v) => setState(() => _soundEnabled = v),
              activeThumbColor: const Color(0xFF7C4DFF),
            ),
            SwitchListTile(
              title: Text(
                'Música',
                style: TextStyle(color: Colors.white.withOpacity(0.9)),
              ),
              subtitle: Text(
                'Música de fundo',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white.withOpacity(0.5),
                ),
              ),
              value: _musicEnabled,
              onChanged: (v) => setState(() => _musicEnabled = v),
              activeThumbColor: const Color(0xFF7C4DFF),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Volume geral',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 16,
                    ),
                  ),
                  Slider(
                    value: _volume,
                    onChanged: (v) => setState(() => _volume = v),
                    activeColor: const Color(0xFF7C4DFF),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _sectionTitle('Jogo'),
            ListTile(
              title: Text(
                'Controlos',
                style: TextStyle(color: Colors.white.withOpacity(0.9)),
              ),
              subtitle: Text(
                'Joystick virtual',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white.withOpacity(0.5),
                ),
              ),
              trailing: const Icon(
                Icons.chevron_right,
                color: Color(0xFFB388FF),
              ),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Opções de controlo em breve.'),
                    backgroundColor: Color(0xFF7C4DFF),
                  ),
                );
              },
            ),
            const SizedBox(height: 32),
            Center(
              child: TextButton.icon(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.check_rounded),
                label: const Text('Guardar e voltar'),
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFFB388FF),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 8),
      child: Text(
        title,
        style: const TextStyle(
          color: Color(0xFFB388FF),
          fontSize: 14,
          fontWeight: FontWeight.bold,
          letterSpacing: 1,
        ),
      ),
    );
  }
}
