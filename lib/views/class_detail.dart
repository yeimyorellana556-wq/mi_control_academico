import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/course.dart';

class ClassDetailPage extends StatefulWidget {
  final Course course;

  const ClassDetailPage({super.key, required this.course});

  @override
  State<ClassDetailPage> createState() => _ClassDetailPageState();
}

class _ClassDetailPageState extends State<ClassDetailPage> {
  final _controllers = <TextEditingController>[];

  @override
  void initState() {
    super.initState();
    // initialize controllers based on existing partials (if none, provide 3 empty fields)
    final count = widget.course.partials.isNotEmpty ? widget.course.partials.length : 3;
    for (var i = 0; i < count; i++) {
      final text = i < widget.course.partials.length ? widget.course.partials[i].toString() : '';
      _controllers.add(TextEditingController(text: text));
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _addPartialField() {
    setState(() {
      _controllers.add(TextEditingController());
    });
  }

  void _removeField(int index) {
    setState(() {
      _controllers[index].dispose();
      _controllers.removeAt(index);
    });
  }

  void _saveAndCompute() {
    final partials = <double>[];
    for (final c in _controllers) {
      final text = c.text.trim();
      if (text.isEmpty) continue;
      final value = double.tryParse(text.replaceAll(',', '.'));
      if (value != null) partials.add(value.clamp(0, 100));
    }
    setState(() {
      widget.course.partials = partials;
      widget.course.computeAverage();
    });
    Navigator.of(context).pop(widget.course);
  }

  @override
  Widget build(BuildContext context) {
    final avg = widget.course.computeAverage();
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.course.name, style: GoogleFonts.poppins()),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Promedio de la clase: ${avg.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 18)),
            const SizedBox(height: 12),
            Text('Ingrese las notas por parcial:', style: GoogleFonts.poppins(fontSize: 16)),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: _controllers.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _controllers[index],
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            decoration: InputDecoration(
                              labelText: 'Parcial ${index + 1}',
                              border: const OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _removeField(index),
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: _addPartialField,
                  icon: const Icon(Icons.add),
                  label: Text('Agregar parcial', style: GoogleFonts.poppins()),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _saveAndCompute,
                    child: Text('Guardar y calcular promedio', style: GoogleFonts.poppins()),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
