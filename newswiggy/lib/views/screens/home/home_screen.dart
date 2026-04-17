import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:newswiggy/models/product.dart';
import 'package:newswiggy/viewmodels/auth_viewmodel.dart';
import 'package:newswiggy/views/widgets/product_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            _buildAppBar(ref),
            _buildSearchBar(),
            _buildBanner(),
            _buildCategories(),
            _buildProductGrid(),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(WidgetRef ref) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            const Icon(Icons.location_on, color: Color(0xFFFC8019)),
            const SizedBox(width: 8),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Home', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('Indiranagar, Bangalore...', style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            IconButton(
              onPressed: () => ref.read(authProvider.notifier).logout(),
              icon: const Icon(Icons.logout_outlined)),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(12)),
          child: const TextField(
            decoration: InputDecoration(
              hintText: 'Search for "Groceries"',
              border: InputBorder.none,
              icon: Icon(Icons.search, color: Colors.grey),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBanner() {
    return SliverToBoxAdapter(
      child: Container(
        margin: const EdgeInsets.all(16),
        height: 150,
        decoration: BoxDecoration(color: Colors.orange[50], borderRadius: BorderRadius.circular(16)),
        child: const Center(child: Text("Up to 50% OFF", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Color(0xFFFC8019)))),
      ),
    );
  }

  Widget _buildCategories() {
    return SliverToBoxAdapter(
      child: SizedBox(
        height: 100,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          itemCount: 8,
          itemBuilder: (context, index) => Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                CircleAvatar(backgroundColor: Colors.grey[100], radius: 25),
                const SizedBox(height: 4),
                const Text("Dairy", style: TextStyle(fontSize: 10)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductGrid() {
    return SliverPadding(
      padding: const EdgeInsets.all(16),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.7, mainAxisSpacing: 16, crossAxisSpacing: 16),
        delegate: SliverChildBuilderDelegate(
          (context, index) => ProductCard(
            product: Product(
              id: 'p$index',
              name: 'Sample Item $index',
              price: 120,
              discount: 10,
              imageUrl: '',
              category: 'Snacks',
            ),
          ),
          childCount: 6,
        ),
      ),
    );
  }
}
