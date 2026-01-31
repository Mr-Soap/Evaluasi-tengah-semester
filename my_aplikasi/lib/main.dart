import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi SyifaAPP',
      theme: ThemeData(
        primarySwatch: Colors.cyan,
        scaffoldBackgroundColor: const Color(0xFF2B2B2B),
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenPadding = 16.0;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: screenPadding, vertical: 18),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 0, 171, 201),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Baru pertama kali masuk ya?',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'ayo daftar dong untuk lebih lanjut mengenai SyifaAPP',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 20),
                  // Search
                  Container(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 29, 29, 29),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: const [
                        Icon(Icons.search, color: Color.fromARGB(255, 202, 202, 202)),
                        SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Cari Produk...',
                              hintStyle: TextStyle(
                                color: Color.fromARGB(255, 202, 202, 202),
                                fontSize: 13,
                              ),
                              border: InputBorder.none,
                              isDense: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                ],
              ),
            ),

            // Body scrollable content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: screenPadding, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Row of service icons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        ServiceIcon(icon: Icons.tv, label: 'Elektronik'),
                        ServiceIcon(icon: Icons.kitchen, label: 'Rumah Tangga'),
                        ServiceIcon(icon: Icons.fastfood, label: 'Makanan'),
                        ServiceIcon(icon: Icons.grid_view, label: 'Lainnya'),
                      ],
                    ),

                    const SizedBox(height: 22),

                    // "Food for you" section
                    SectionTitle(title: 'Untukmu'),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 92,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          CategoryCard(title: 'Best sellers', icon: Icons.star_border_outlined),
                          CategoryCard(title: 'Toko Lokal', icon: Icons.store),
                          CategoryCard(title: 'Terdekat', icon: Icons.location_on),
                          CategoryCard(title: 'Makanan', icon: Icons.restaurant),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    // "Order groceries" section
                    SectionTitle(title: 'Belanjaan lainnya'),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 140,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          GroceryCard(title: 'Produk Fashion', imageUrl: 'https://picsum.photos/seed/vege/300/200'),
                          GroceryCard(title: 'Meat & Seafood', imageUrl: 'https://picsum.photos/seed/meat/300/200'),
                          BrowseCard(),
                          const SizedBox(width: 8),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Spacer to push buttons up little (visual)
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),

            // Bottom action buttons (Sign Up, Log In)
            Padding(
              padding: EdgeInsets.fromLTRB(screenPadding, 8, screenPadding, 18),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.grey),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text('Daftar', style: TextStyle(color: Color.fromARGB(221, 255, 255, 255))),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 0, 171, 201),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text('Log In', style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Small reusable widgets
class ServiceIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  const ServiceIcon({required this.icon, required this.label, super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 34, 72, 87),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0,2))],
          ),
          child: Icon(icon, size: 28, color: const Color.fromARGB(255, 0, 171, 201)),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 13)),
      ],
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({required this.title, super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(width: 6),
        const Icon(Icons.info_outline, size: 16, color: Colors.grey),
      ],
    );
  }
}

class CategoryCard extends StatelessWidget {
  final String title;
  final IconData icon;
  const CategoryCard({required this.title, required this.icon, super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 34, 72, 87),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0,3))],
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 22,  backgroundColor: const Color.fromARGB(255, 20, 38, 49), child: Icon(icon, color: const Color.fromARGB(255, 0, 171, 201), size: 20)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(title, style: const TextStyle(color: Color.fromARGB(255, 255, 255, 255), fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}

class GroceryCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  const GroceryCard({required this.title, required this.imageUrl, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 34, 72, 87),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0,3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // image area
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(imageUrl, width: 220, height: 90, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}

class BrowseCard extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 34, 72, 87),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: const [
          Icon(Icons.search, size: 36, color: Colors.white),
          SizedBox(height: 10),
          Text('cari toko', textAlign: TextAlign.center, style: TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}