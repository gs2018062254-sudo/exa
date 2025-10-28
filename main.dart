import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}

// ===================================================
// 🌿 APLICACIÓN PRINCIPAL
// ===================================================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Salud Personal App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      home: const HomePage(),
    );
  }
}

// ===================================================
// 🏠 PANTALLA PRINCIPAL CON NAVEGACIÓN
// ===================================================
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  // Lista de pantallas
  final List<Widget> _screens = const [
    PerfilScreen(),
    SintomasScreen(),
    MedicamentosScreen(),
    AgendaScreen(),
    HistorialScreen(),
  ];

  // Títulos según la pestaña
  final List<String> _titles = const [
    'Perfil de Salud',
    'Síntomas',
    'Medicamentos',
    'Agenda Médica',
    'Historial Médico',
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        child: _screens[_selectedIndex],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onItemTapped,
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.person), label: 'Perfil'),
          NavigationDestination(
              icon: Icon(Icons.favorite), label: 'Síntomas'),
          NavigationDestination(
              icon: Icon(Icons.medication), label: 'Medicinas'),
          NavigationDestination(
              icon: Icon(Icons.calendar_month), label: 'Agenda'),
          NavigationDestination(
              icon: Icon(Icons.history), label: 'Historial'),
        ],
      ),
    );
  }
}

// ===================================================
// 🧍 PERFIL DE SALUD
// ===================================================
class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const CircleAvatar(
          radius: 50,
          backgroundColor: Colors.indigo,
          child: Icon(Icons.person, size: 60, color: Colors.white),
        ),
        const SizedBox(height: 20),
        const Text(
          'Datos Personales de Salud',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 10),
        Card(
          child: ListTile(
            leading: const Icon(Icons.bloodtype),
            title: const Text('Grupo sanguíneo: O+'),
            subtitle: const Text('Alergias: Ninguna'),
            trailing: IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () {},
            ),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.local_hospital),
            title: const Text('Diagnóstico actual'),
            subtitle: const Text('Sin enfermedades registradas'),
            trailing: IconButton(
              icon: const Icon(Icons.add),
              onPressed: () {},
            ),
          ),
        ),
      ],
    );
  }
}

// ===================================================
// 📊 SEGUIMIENTO DE SÍNTOMAS
// ===================================================
class SintomasScreen extends StatelessWidget {
  const SintomasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Registro Diario de Síntomas',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          icon: const Icon(Icons.add),
          label: const Text('Registrar nuevo síntoma'),
          onPressed: () {},
        ),
        const SizedBox(height: 20),
        Card(
          child: ListTile(
            leading: const Icon(Icons.monitor_heart),
            title: const Text('Dolor de cabeza'),
            subtitle: const Text('Intensidad: 6/10'),
            trailing: IconButton(
              icon: const Icon(Icons.bar_chart),
              onPressed: () {},
            ),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.sick),
            title: const Text('Náuseas'),
            subtitle: const Text('Intensidad: 3/10'),
            trailing: IconButton(
              icon: const Icon(Icons.bar_chart),
              onPressed: () {},
            ),
          ),
        ),
      ],
    );
  }
}

// ===================================================
// 💊 GESTIÓN DE MEDICAMENTOS
// ===================================================
class MedicamentosScreen extends StatelessWidget {
  const MedicamentosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Gestión de Medicamentos',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          icon: const Icon(Icons.add_alert),
          label: const Text('Agregar recordatorio'),
          onPressed: () {},
        ),
        const SizedBox(height: 20),
        Card(
          child: ListTile(
            leading: const Icon(Icons.medication),
            title: const Text('Paracetamol 500mg'),
            subtitle: const Text('Cada 8 horas'),
            trailing: Switch(value: true, onChanged: (val) {}),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.medication_liquid),
            title: const Text('Amoxicilina'),
            subtitle: const Text('Cada 12 horas'),
            trailing: Switch(value: false, onChanged: (val) {}),
          ),
        ),
      ],
    );
  }
}

// ===================================================
// 📅 AGENDA MÉDICA
// ===================================================
class AgendaScreen extends StatelessWidget {
  const AgendaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Agenda Médica',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          icon: const Icon(Icons.add),
          label: const Text('Agregar cita'),
          onPressed: () {},
        ),
        const SizedBox(height: 20),
        Card(
          child: ListTile(
            leading: const Icon(Icons.calendar_today),
            title: const Text('Consulta general'),
            subtitle: const Text('05 Nov 2025 - 10:30 AM'),
            trailing: IconButton(
              icon: const Icon(Icons.alarm),
              onPressed: () {},
            ),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.health_and_safety),
            title: const Text('Revisión cardiológica'),
            subtitle: const Text('18 Nov 2025 - 08:00 AM'),
            trailing: IconButton(
              icon: const Icon(Icons.alarm_add),
              onPressed: () {},
            ),
          ),
        ),
      ],
    );
  }
}

// ===================================================
// 🧾 HISTORIAL MÉDICO
// ===================================================
class HistorialScreen extends StatelessWidget {
  const HistorialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Historial Médico',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          icon: const Icon(Icons.upload_file),
          label: const Text('Subir archivo PDF o imagen'),
          onPressed: () {},
        ),
        const SizedBox(height: 20),
        Card(
          child: ListTile(
            leading: const Icon(Icons.picture_as_pdf, color: Colors.red),
            title: const Text('Análisis de sangre.pdf'),
            subtitle: const Text('Subido: 10 Oct 2025'),
            trailing: IconButton(
              icon: const Icon(Icons.download),
              onPressed: () {},
            ),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.image, color: Colors.blue),
            title: const Text('Radiografía de tórax.jpg'),
            subtitle: const Text('Subido: 02 Sep 2025'),
            trailing: IconButton(
              icon: const Icon(Icons.download),
              onPressed: () {},
            ),
          ),
        ),
      ],
    );
  }
}
