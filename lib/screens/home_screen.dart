import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../db/database_helper.dart';
import '../models/category.dart';
import '../utils/constants.dart';
import '../widgets/custom_cursor.dart';
import 'category_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<QuizCategory>> _categoriesFuture;
  late Future<Map<String, dynamic>> _statsFuture;

  @override
  void initState() {
    super.initState();
    _refreshData();
  }

  void _refreshData() {
    setState(() {
      _categoriesFuture = DatabaseHelper.instance.getMainCategories();
      _statsFuture = DatabaseHelper.instance.getStats();
    });
  }

  IconData _getIcon(String code) {
    try {
      int codePoint = int.parse(code, radix: 16);
      return IconData(codePoint, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter');
    } catch (e) {
      return Icons.category;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.surfaceGradient,
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1000),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Hello, User 👋', style: AppTextStyles.body.copyWith(fontSize: 18)),
                        const SizedBox(height: 8),
                        Text('Let\'s play!', style: AppTextStyles.heading1),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: AppColors.primaryGradient,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.4),
                            blurRadius: 15,
                            spreadRadius: 2,
                          )
                        ],
                      ),
                      child: const CircleAvatar(
                        radius: 28,
                        backgroundColor: AppColors.surface,
                        child: Icon(Icons.person, color: Colors.white, size: 28),
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 40),
                
                // Stats Card with Glassmorphism
                FutureBuilder<Map<String, dynamic>>(
                  future: _statsFuture,
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) return const SizedBox();
                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
                      decoration: AppEffects.glassDecoration, // Use shared glass effect
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildStatItem('Quizzes', '${snapshot.data!['totalQuizzes']}', Icons.lightbulb_outline),
                          Container(width: 1, height: 50, color: Colors.white12),
                          _buildStatItem('Accuracy', '${snapshot.data!['averageAccuracy']}%', Icons.check_circle_outline),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 40),
                
                // Categories
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Categories', style: AppTextStyles.heading2),
                    Text('See all', style: AppTextStyles.body.copyWith(color: AppColors.primary)),
                  ],
                ),
                const SizedBox(height: 20),
                
                const SizedBox(height: 20),
                
                Expanded(
                  child: FutureBuilder<List<QuizCategory>>(
                    future: _categoriesFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Colors.red)));
                      }
                      if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return const Center(child: Text('No categories found', style: TextStyle(color: Colors.white)));
                      }

                      return LayoutBuilder(
                        builder: (context, constraints) {
                          int crossAxisCount = 2;
                          if (constraints.maxWidth > 900) {
                            crossAxisCount = 4;
                          } else if (constraints.maxWidth > 600) {
                            crossAxisCount = 3;
                          }

                          return GridView.builder(
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: crossAxisCount,
                              childAspectRatio: 1.0,
                              crossAxisSpacing: 20,
                              mainAxisSpacing: 20,
                            ),
                            itemCount: snapshot.data!.length,
                            itemBuilder: (context, index) {
                              final cat = snapshot.data![index];
                              return GameInteractable(
                                onTap: () async {
                                  await Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => CategoryScreen(category: cat)),
                                  );
                                  _refreshData();
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.surface,
                                    borderRadius: BorderRadius.circular(24),
                                    border: Border.all(color: Colors.white.withOpacity(0.05)),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.2),
                                        blurRadius: 10,
                                        offset: const Offset(0, 5),
                                      )
                                    ],
                                    gradient: LinearGradient(
                                      colors: [AppColors.surface, AppColors.surface.withOpacity(0.8)],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(16),
                                        decoration: BoxDecoration(
                                          color: AppColors.primary.withOpacity(0.1),
                                          shape: BoxShape.circle,
                                        ),
                                        child: FaIcon(_getIcon(cat.iconCode), size: 32, color: AppColors.primary),
                                      ),
                                      const SizedBox(height: 16),
                                      Text(
                                        cat.name,
                                        style: AppTextStyles.heading3,
                                        textAlign: TextAlign.center,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '5 Topics',
                                        style: AppTextStyles.body.copyWith(fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  ),
);
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white70, size: 20),
        const SizedBox(height: 5),
        Text(value, style: AppTextStyles.heading2),
        Text(label, style: const TextStyle(color: Colors.white70)),
      ],
    );
  }
}
