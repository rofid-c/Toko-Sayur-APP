import 'package:flutter/material.dart';

// import '../../core/constants/constants.dart';
import '../../views/menu/category_page.dart';
import '../../core/routes/app_routes.dart';
import 'components/category_tile.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 32),
          Text(
            'Choose a category',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          const CateogoriesGrid()
        ],
      ),
    );
  }
}

class CateogoriesGrid extends StatelessWidget {
  const CateogoriesGrid({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GridView.count(
        crossAxisCount: 3,
        children: [
          CategoryTile(
            imageLink: 'assets/images/product05.png',
            label: 'Fruits',
            // onTap: () {
            //   Navigator.pushNamed(context, AppRoutes.categoryDetails);
            // },
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CategoryProductPage(category: 'Fruits'),
                ),
              );
            },
          ),
          CategoryTile(
            imageLink: 'assets/images/wortel.png',
            label: 'Vegetables',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const CategoryProductPage(category: 'Vegetables'),
                ),
              );
            },
          ),
          CategoryTile(
            imageLink: 'assets/images/Daging.png',
            label: 'Daging',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CategoryProductPage(category: 'Daging'),
                ),
              );
            },
          ),
          CategoryTile(
            imageLink: 'assets/images/sayur01.png',
            label: 'Pack',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CategoryProductPage(category: 'Pack'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
