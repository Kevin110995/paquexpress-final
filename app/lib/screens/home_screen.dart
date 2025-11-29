import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'login_screen.dart';
import 'delivery_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _apiService = ApiService();
  List<dynamic> packages = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchPackages();
  }

  Future<void> _fetchPackages() async {
    try {
      final data = await _apiService.getPackages();
      setState(() {
        packages = data;
        _isLoading = false;
      });
    } catch (e) {
      if (e.toString().contains('Unauthorized')) {
        _logout();
      } else {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _logout() async {
    await _apiService.logout();
    if (mounted) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Entregas'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: () { setState(() => _isLoading = true); _fetchPackages(); }),
          IconButton(icon: const Icon(Icons.logout), onPressed: _logout)
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : packages.isEmpty
              ? const Center(child: Text('Sin pendientes'))
              : ListView.builder(
                  itemCount: packages.length,
                  itemBuilder: (context, index) {
                    final pkg = packages[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: ListTile(
                        leading: CircleAvatar(backgroundColor: Colors.blue.shade100, child: const Icon(Icons.inventory_2, color: Colors.blue)),
                        title: Text(pkg['tracking_number'], style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('${pkg['address']}'),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DeliveryDetailScreen(package: pkg))).then((_) => _fetchPackages()),
                      ),
                    );
                  },
                ),
    );
  }
}