import 'package:flutter/material.dart';
import 'provider/provider_page.dart';
import 'riverpod/riverpod_page.dart';
import 'bloc/bloc_page.dart';
import 'getx/getx_page.dart';
import 'mobx/mobx_page.dart';
import 'redux/redux_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('State Management Showcase'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Pilih State Management',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          _buildCard(
            context,
            'Provider',
            'Solusi sederhana untuk pemula',
            Colors.blue,
            Icons.layers,
            const ProviderPage(),
          ),
          _buildCard(
            context,
            'Riverpod',
            'Provider yang lebih kuat dan aman',
            Colors.green,
            Icons.layers_outlined,
            const RiverpodPage(),
          ),
          _buildCard(
            context,
            'BLoC',
            'State management untuk aplikasi kompleks',
            Colors.orange,
            Icons.business,
            const BlocPage(),
          ),
          _buildCard(
            context,
            'GetX',
            'Solusi cepat dengan minimal boilerplate',
            Colors.purple,
            Icons.flash_on,
            GetXPage(),
          ),
          _buildCard(
            context,
            'MobX',
            'Reactive programming di Flutter',
            Colors.teal,
            Icons.bubble_chart,
            MobXPage(),
          ),
          _buildCard(
            context,
            'Redux',
            'State management terpusat',
            Colors.red,
            Icons.storage,
            ReduxPage(),
          ),
        ],
      ),
    );
  }
  
  Widget _buildCard(
    BuildContext context,
    String title,
    String subtitle,
    Color color,
    IconData icon,
    Widget page,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
      ),
    );
  }
}
