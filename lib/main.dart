import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'models/student.dart';
import 'models/course.dart';
import 'views/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // create a sample student with some classes
    final student = Student(
      name: 'Yeimi Carolina Orellana',
      photoUrl: 'https://thumbs.dreamstime.com/b/harry-potter-cartoon-icon-minimal-style-vector-108603778.jpg',
      courses: [
        Course(name: 'Circuitos Logicos', partials: [90, 85, 92]),
        Course(name: 'Desarrollo de Portales Web II', partials: [90, 95, 92]),
        Course(name: 'Seminario de Hardware y Electricidad', partials: [90, 75, 92]),
        Course(name: 'Programacion Movil II', partials: [90, 85, 92]),
        Course(name: 'Gestion y estanderes de tecnologia de investigacion', partials: [75, 80, 90]),
        Course(name: 'Seminario de Hardware y Electricidad', partials: []),
      ],
    );

    return MaterialApp(
      title: 'Mi Control Academico',
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: HomePage(student: student),
    );
  }
}
