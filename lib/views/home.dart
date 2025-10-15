import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/student.dart';
import '../models/course.dart';
import 'class_detail.dart';

class HomePage extends StatefulWidget {
  final Student student;

  const HomePage({super.key, required this.student});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final student = widget.student;
    final overall = student.overallAverage();
    final range = student.overallRange();

    return Scaffold(
      appBar: AppBar(
        title: Text('Mi Control Académico', style: GoogleFonts.poppins()),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 36,
                  backgroundImage: student.photoUrl.isNotEmpty
                      ? NetworkImage(student.photoUrl)
                      : null,
                  child: student.photoUrl.isEmpty
                      ? Text(
                          student.name.isNotEmpty ? student.name[0] : '?',
                          style: GoogleFonts.poppins(fontSize: 24),
                        )
                      : null,
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(student.name,
                        style: GoogleFonts.poppins(
                            fontSize: 20, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text('Promedio general: ${overall.toStringAsFixed(2)}',
                        style: GoogleFonts.poppins(fontSize: 14)),
                    Text('Rango: $range', style: GoogleFonts.poppins(fontSize: 14)),
                  ],
                )
              ],
            ),
            const SizedBox(height: 20),
            Text('Clases actuales', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: student.courses.length,
                itemBuilder: (context, index) {
                  final course = student.courses[index];
                  final avg = course.partials.isNotEmpty ? course.computeAverage() : 0.0;
                  return Card(
                    child: ListTile(
                      title: Text(course.name, style: GoogleFonts.poppins()),
                      subtitle: Text('Promedio: ${avg.toStringAsFixed(2)}', style: GoogleFonts.poppins()),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () async {
                        await Navigator.of(context).push(MaterialPageRoute(
                          builder: (_) => ClassDetailPage(course: course),
                        ));
                        setState(() {});
                      },
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddCourseDialog(context);
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddCourseDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Agregar clase', style: GoogleFonts.poppins()),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'Nombre de la clase'),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancelar', style: GoogleFonts.poppins())),
          ElevatedButton(
              onPressed: () {
                final name = controller.text.trim();
                if (name.isNotEmpty) {
                  setState(() {
                    widget.student.courses.add(Course(name: name));
                  });
                }
                Navigator.of(context).pop();
              },
              child: Text('Agregar', style: GoogleFonts.poppins())),
        ],
      ),
    );
  }
}
