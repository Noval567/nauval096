// main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const ModernApp());
}

class ModernApp extends StatelessWidget {
  const ModernApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Modern M3 UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _index = 0;

  final _pages = const [
    DashboardPage(),
    ProductsPage(),
    ContactsPage(),
    ProfilePage(),
    EvaluationPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _pages[_index]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (v) => setState(() => _index = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: 'Dashboard'),
          NavigationDestination(icon: Icon(Icons.list_alt_outlined), selectedIcon: Icon(Icons.list_alt), label: 'Products'),
          NavigationDestination(icon: Icon(Icons.contacts_outlined), selectedIcon: Icon(Icons.contacts), label: 'Contacts'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
          NavigationDestination(icon: Icon(Icons.note_outlined), selectedIcon: Icon(Icons.note), label: 'Evaluation'),
        ],
      ),
    );
  }
}

//
// ──────────────────── PAGES ────────────────────
//

// ---------------- Dashboard ----------------
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text("Dashboard", style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),

        _menuCard(
          title: "GridView Produk",
          subtitle: "Modul 1",
          icon: Icons.grid_view,
        ),
        const SizedBox(height: 12),

        _menuCard(
          title: "Form Tambah Kontak",
          subtitle: "Modul 2",
          icon: Icons.contact_mail,
        ),
        const SizedBox(height: 12),

        _menuCard(
          title: "Profil User",
          subtitle: "Modul 3",
          icon: Icons.person,
        ),

        const SizedBox(height: 30),
      ],
    );
  }

  Widget _menuCard({required String title, required String subtitle, required IconData icon}) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.blue.shade100,
          child: Icon(icon, color: Colors.blue.shade800),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
      ),
    );
  }
}

// ---------------- Products (GridView) ----------------
class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = List.generate(8, (i) => "Produk ${i + 1}");

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Products", style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),

          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.90,
              ),
              itemCount: items.length,
              itemBuilder: (_, i) => Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.shopping_bag, size: 40),
                    const SizedBox(height: 8),
                    Text(items[i], style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}

// ---------------- Contacts ----------------
class ContactsPage extends StatelessWidget {
  const ContactsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final contacts = List.generate(5, (i) => "Kontak ${i + 1}");

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text("Contacts", style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),

        ...contacts.map((c) => Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              elevation: 1,
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text(c),
                subtitle: const Text("Email: contoh@mail.com"),
              ),
            )),
      ],
    );
  }
}

// ---------------- Profile ----------------
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text("Profile", style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 20),

        const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
        const SizedBox(height: 16),

        Center(child: Text("Nauval Hakim", style: Theme.of(context).textTheme.titleLarge)),
        const SizedBox(height: 8),
        Center(child: Text("Mahasiswa Informatika")),

        const SizedBox(height: 24),

        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: const ListTile(
            leading: Icon(Icons.settings),
            title: Text("Pengaturan Akun"),
            trailing: Icon(Icons.arrow_forward_ios_rounded, size: 18),
          ),
        ),

        const SizedBox(height: 12),

        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: const ListTile(
            leading: Icon(Icons.logout),
            title: Text("Logout"),
            trailing: Icon(Icons.arrow_forward_ios_rounded, size: 18),
          ),
        ),
      ],
    );
  }
}

// ---------------- Evaluation ----------------
class EvaluationPage extends StatelessWidget {
  const EvaluationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = List.generate(5, (i) => "Pertanyaan ${i + 1}");

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text("Evaluation", style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),

        ...items.map((q) => Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              elevation: 1,
              child: ListTile(
                leading: const Icon(Icons.help_outline),
                title: Text(q),
                subtitle: const Text("Pilih jawaban yang sesuai"),
                trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
              ),
            )),
      ],
    );
  }
}
