import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../models/theme.dart';
import '../utils/responsive.dart';
import '../widgets/widgets.dart';

// ─── StatelessWidget: Favorites Page ─────────────────────────────────────────
class FavoritesPage extends StatelessWidget {
  final Set<String> favoriteIds;
  final Function(String) onToggleFavorite;
  final Function(Recipe) onNavigateToDetail;

  const FavoritesPage({
    super.key,
    required this.favoriteIds,
    required this.onToggleFavorite,
    required this.onNavigateToDetail,
  });

  List<Recipe> get _favRecipes =>
      sampleRecipes.where((r) => favoriteIds.contains(r.id)).toList();

  @override
  Widget build(BuildContext context) {
    final favRecipes = _favRecipes;
    final cols = Responsive.gridCols(context);
    final hPad = Responsive.hPad(context);

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: Padding(
                padding: EdgeInsets.fromLTRB(hPad, 28, hPad, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Favorites ❤️',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      favRecipes.isEmpty
                          ? 'No favorites yet'
                          : '${favRecipes.length} saved recipe${favRecipes.length == 1 ? '' : 's'}',
                      style: const TextStyle(
                          fontSize: 14, color: AppTheme.textMedium),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (favRecipes.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(40),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: AppTheme.primary.withOpacity(0.08),
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Text('💔', style: TextStyle(fontSize: 42)),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'No favorites yet',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textDark,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Tap the heart icon on any recipe\nto save it here',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 14,
                          color: AppTheme.textMedium,
                          height: 1.6),
                    ),
                  ],
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: hPad),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (_, i) {
                  final recipe = favRecipes[i];
                  return RecipeCard(
                    recipe: recipe,
                    isFavorite: true,
                    onTap: () => onNavigateToDetail(recipe),
                  );
                },
                childCount: favRecipes.length,
              ),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: cols,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.70,
              ),
            ),
          ),
        const SliverToBoxAdapter(child: SizedBox(height: 32)),
      ],
    );
  }
}
