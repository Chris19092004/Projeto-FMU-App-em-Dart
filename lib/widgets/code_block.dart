import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Dark code box with a copy button.
/// TODO: add syntax highlighting (e.g. the flutter_highlight package).
class CodeBlock extends StatelessWidget {
  const CodeBlock({super.key, required this.code, required this.language});

  final String code;
  final String language;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF282A35),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Row(
              children: [
                Text(language,
                    style: const TextStyle(color: Colors.white70, fontSize: 12)),
                const Spacer(),
                IconButton(
                  tooltip: 'Copiar código',
                  icon: const Icon(Icons.copy, size: 18, color: Colors.white70),
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: code.trim()));
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Código copiado!')),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: SelectableText(
              code.trim(),
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 14,
                height: 1.5,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
