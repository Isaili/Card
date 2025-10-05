import 'package:flutter/material.dart';
import '../moleculas/user_info_header.dart'; 
import '../moleculas/stat_item.dart';      

class ProfileCardScreen extends StatelessWidget {
  const ProfileCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tarjeta de Perfil con Atomic Design'),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 32.0, horizontal: 16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const UserInfoHeader(
                    imageUrl: 'https://i.pravatar.cc/150?img=32',
                    name: 'Ada Lovelace',
                    username: '@ada_dev',
                  ),
                  const SizedBox(height: 24),
                  const Divider(),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      StatItem(
                        icon: Icons.code,
                        count: '1.2K',
                        label: 'Commits',
                      ),
                      StatItem(
                        icon: Icons.people_outline,
                        count: '842',
                        label: 'Seguidores',
                      ),
                      StatItem(
                        icon: Icons.star_border,
                        count: '231',
                        label: 'Proyectos',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}