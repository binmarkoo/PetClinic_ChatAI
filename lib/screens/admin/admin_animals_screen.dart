import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../models/app_state.dart';
import '../../widgets/common_widgets.dart';

class AdminAnimalsScreen extends StatelessWidget {
  const AdminAnimalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Pet grid
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 180,
                childAspectRatio: 0.75,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: appState.allPets.length,
              itemBuilder: (context, index) {
                return PetCard(
                  pet: appState.allPets[index],
                  isCompact: true,
                  onTap: () {
                    appState.selectPet(appState.allPets[index]);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
