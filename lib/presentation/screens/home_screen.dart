import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_providers.dart';
import '../widgets/user_card.dart';
import '../widgets/filter_dropdown.dart';
import '../widgets/loading_grid.dart';
import '../widgets/error_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch users when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserProvider>().fetchUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255), // Dark background
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        elevation: 0,
        title: const Text(
          'Profile Explorer',
          style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
        ),
        actions: [
          // Filter button
          Consumer<UserProvider>(
            builder: (context, provider, _) {
              return FilterDropdown(
                countries: provider.countries.toList()..sort(),
                selectedCountry: provider.selectedCountry,
                onChanged: (country) {
                  provider.filterByCountry(country);
                },
              );
            },
          ),
        ],
      ),
      body: Consumer<UserProvider>(
        builder: (context, provider, _) {
          // Loading state
          if (provider.state == UserState.loading) {
            return const LoadingGrid();
          }

          // Error state
          if (provider.state == UserState.error) {
            return CustomErrorWidget(
              message: provider.errorMessage,
              onRetry: () => provider.fetchUsers(),
            );
          }

          // Empty state
          if (provider.users.isEmpty) {
            return const Center(
              child: Text(
                'No profiles found',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          // Success state - Display grid
          return RefreshIndicator(
            onRefresh: () => provider.refresh(),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.7,
                ),
                itemCount: provider.users.length,
                itemBuilder: (context, index) {
                  final user = provider.users[index];
                  return UserCard(user: user);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
