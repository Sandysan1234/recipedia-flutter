import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../models/theme.dart';
import '../utils/responsive.dart';
import '../widgets/widgets.dart';
import 'recipe_detail_page.dart';
import 'favorites_page.dart';
import 'profile_page.dart';

// ─── StatefulWidget: Home Page ───────────────────────────────────────────────
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedNavIndex = 0;
  String _selectedCategory = 'All';
  String _searchQuery = '';
  final Set<String> _favoriteIds = {};
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Recipe> get filteredRecipes => sampleRecipes.where((r) {
        final matchCat =
            _selectedCategory == 'All' || r.category == _selectedCategory;
        final matchSearch = _searchQuery.isEmpty ||
            r.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            r.category.toLowerCase().contains(_searchQuery.toLowerCase());
        return matchCat && matchSearch;
      }).toList();

  void _toggleFavorite(String id) => setState(() {
        _favoriteIds.contains(id)
            ? _favoriteIds.remove(id)
            : _favoriteIds.add(id);
      });

  void _navigateToDetail(Recipe recipe) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RecipeDetailPage(
          recipe: recipe,
          isFavorite: _favoriteIds.contains(recipe.id),
          onToggleFavorite: () => _toggleFavorite(recipe.id),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screen = Responsive.of(context);

    // FIX: Build the IndexedStack directly in build() but with STABLE
    // PageStorageKeys. The children are StatelessWidgets that receive
    // updated data via constructor params — Flutter diffs them without
    // creating duplicate GlobalKeys because no child owns a GlobalKey.
    // IndexedStack keeps all pages in the tree (not destroyed on switch),
    // which is what eliminates the duplicate-key error.
    final body = IndexedStack(
      index: _selectedNavIndex,
      children: [
        _HomeContent(
          key: const PageStorageKey('home'),
          filteredRecipes: filteredRecipes,
          selectedCategory: _selectedCategory,
          searchController: _searchController,
          favoriteIds: _favoriteIds,
          onCategoryChanged: (c) => setState(() => _selectedCategory = c),
          onSearchChanged: (v) => setState(() => _searchQuery = v),
          onSearchCleared: () {
            _searchController.clear();
            setState(() => _searchQuery = '');
          },
          onRecipeTap: _navigateToDetail,
        ),
        FavoritesPage(
          key: const PageStorageKey('favorites'),
          favoriteIds: _favoriteIds,
          onToggleFavorite: _toggleFavorite,
          onNavigateToDetail: _navigateToDetail,
        ),
        ProfilePage(
          key: const PageStorageKey('profile'),
          totalFavorites: _favoriteIds.length,
        ),
      ],
    );

    if (screen == ScreenSize.desktop) {
      return _DesktopScaffold(
        selectedIndex: _selectedNavIndex,
        onNavChanged: (i) => setState(() => _selectedNavIndex = i),
        body: body,
      );
    }

    if (screen == ScreenSize.tablet) {
      return _TabletScaffold(
        selectedIndex: _selectedNavIndex,
        onNavChanged: (i) => setState(() => _selectedNavIndex = i),
        body: body,
      );
    }

    return Scaffold(
      body: SafeArea(child: body),
      bottomNavigationBar: _MobileBottomNav(
        selectedIndex: _selectedNavIndex,
        onChanged: (i) => setState(() => _selectedNavIndex = i),
      ),
    );
  }
}

// ─── StatelessWidget: Desktop Scaffold ───────────────────────────────────────
class _DesktopScaffold extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onNavChanged;
  final Widget body;

  const _DesktopScaffold({
    required this.selectedIndex,
    required this.onNavChanged,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          Container(
            width: 220,
            decoration: const BoxDecoration(
              color: AppTheme.surface,
              border: Border(
                right: BorderSide(color: Color(0xFFEEEEEE), width: 1),
              ),
            ),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 32),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [AppTheme.primary, AppTheme.primaryLight],
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: Text('🍽️', style: TextStyle(fontSize: 20)),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'Recipedia',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 36),
                  _SidebarItem(
                    icon: Icons.home_rounded,
                    label: 'Home',
                    isSelected: selectedIndex == 0,
                    onTap: () => onNavChanged(0),
                  ),
                  _SidebarItem(
                    icon: Icons.favorite_rounded,
                    label: 'Favorites',
                    isSelected: selectedIndex == 1,
                    onTap: () => onNavChanged(1),
                  ),
                  _SidebarItem(
                    icon: Icons.person_rounded,
                    label: 'Profile',
                    isSelected: selectedIndex == 2,
                    onTap: () => onNavChanged(2),
                  ),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      '© 2024 Recipedia Inc.',
                      style: TextStyle(fontSize: 11, color: AppTheme.textLight),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Main area
          Expanded(
            child: SafeArea(child: body),
          ),
        ],
      ),
    );
  }
}

// ─── StatelessWidget: Tablet Scaffold ────────────────────────────────────────
class _TabletScaffold extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onNavChanged;
  final Widget body;

  const _TabletScaffold({
    required this.selectedIndex,
    required this.onNavChanged,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Pastikan layout tidak bergeser saat keyboard muncul
      resizeToAvoidBottomInset: false,
      body: Row(
        children: [
          // Bungkus NavigationRail dalam SafeArea + SingleChildScrollView
          // agar tidak overflow ketika tinggi layar mengecil (mode landscape
          // + keyboard muncul saat pengguna mengetik di search bar).
          SafeArea(
            // bottom: false supaya SafeArea tidak menambah padding bawah
            // yang tidak perlu; padding atas (status bar) tetap diterapkan.
            bottom: false,
            child: SingleChildScrollView(
              // Scroll vertikal memungkinkan rail tetap dapat diakses
              // meskipun tinggi tersisa lebih kecil dari tinggi minimum rail.
              physics: const NeverScrollableScrollPhysics(),
              child: ConstrainedBox(
                // Paksa rail mengisi setidaknya seluruh tinggi layar yang
                // tersedia sehingga NavigationRail tidak collapse.
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height,
                ),
                child: IntrinsicHeight(
                  child: NavigationRail(
                    selectedIndex: selectedIndex,
                    onDestinationSelected: onNavChanged,
                    backgroundColor: AppTheme.surface,
                    indicatorColor: AppTheme.primary.withOpacity(0.12),
                    selectedIconTheme:
                        const IconThemeData(color: AppTheme.primary, size: 24),
                    unselectedIconTheme:
                        const IconThemeData(color: AppTheme.textLight, size: 22),
                    selectedLabelTextStyle: const TextStyle(
                      color: AppTheme.primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                    unselectedLabelTextStyle: const TextStyle(
                      color: AppTheme.textMedium,
                      fontSize: 12,
                    ),
                    labelType: NavigationRailLabelType.all,
                    leading: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Text('🍽️', style: TextStyle(fontSize: 26)),
                    ),
                    destinations: const [
                      NavigationRailDestination(
                        icon: Icon(Icons.home_outlined),
                        selectedIcon: Icon(Icons.home_rounded),
                        label: Text('Home'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.favorite_border),
                        selectedIcon: Icon(Icons.favorite_rounded),
                        label: Text('Saved'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.person_outline),
                        selectedIcon: Icon(Icons.person_rounded),
                        label: Text('Profile'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Container(width: 1, color: const Color(0xFFEEEEEE)),
          Expanded(child: SafeArea(child: body)),
        ],
      ),
    );
  }
}

// ─── StatelessWidget: Mobile Bottom Nav ──────────────────────────────────────
class _MobileBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const _MobileBottomNav({
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _MobileNavItem(
                icon: Icons.home_rounded,
                label: 'Home',
                isSelected: selectedIndex == 0,
                onTap: () => onChanged(0),
              ),
              _MobileNavItem(
                icon: Icons.favorite_rounded,
                label: 'Favorites',
                isSelected: selectedIndex == 1,
                onTap: () => onChanged(1),
              ),
              _MobileNavItem(
                icon: Icons.person_rounded,
                label: 'Profile',
                isSelected: selectedIndex == 2,
                onTap: () => onChanged(2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── StatelessWidget: Mobile Nav Item ────────────────────────────────────────
class _MobileNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _MobileNavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.primary.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,
                color: isSelected ? AppTheme.primary : AppTheme.textLight,
                size: 22),
            if (isSelected) ...[
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  color: AppTheme.primary,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ─── StatelessWidget: Sidebar Item ───────────────────────────────────────────
class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primary.withOpacity(0.1) : null,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Icon(icon,
                color: isSelected ? AppTheme.primary : AppTheme.textMedium,
                size: 20),
            const SizedBox(width: 14),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? AppTheme.primary : AppTheme.textMedium,
                fontWeight:
                    isSelected ? FontWeight.w600 : FontWeight.w500,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── StatelessWidget: Home Content ───────────────────────────────────────────
class _HomeContent extends StatelessWidget {
  final List<Recipe> filteredRecipes;
  final String selectedCategory;
  final TextEditingController searchController;
  final Set<String> favoriteIds;
  final ValueChanged<String> onCategoryChanged;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onSearchCleared;
  final ValueChanged<Recipe> onRecipeTap;

  const _HomeContent({
    super.key,
    required this.filteredRecipes,
    required this.selectedCategory,
    required this.searchController,
    required this.favoriteIds,
    required this.onCategoryChanged,
    required this.onSearchChanged,
    required this.onSearchCleared,
    required this.onRecipeTap,
  });

  @override
  Widget build(BuildContext context) {
    final cols = Responsive.gridCols(context);
    final isWide = Responsive.isWide(context);
    final hPad = Responsive.hPad(context);

    return CustomScrollView(
      slivers: [
        // ── Header ─────────────────────────────────────────────────────
        SliverToBoxAdapter(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: Padding(
                padding: EdgeInsets.fromLTRB(hPad, 28, hPad, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Hello, Chef! 👨‍🍳',
                                style: TextStyle(
                                  fontSize: isWide ? 16 : 14,
                                  color: AppTheme.textMedium,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                isWide
                                    ? 'What will you cook today?'
                                    : 'What will you\ncook today?',
                                style: TextStyle(
                                  fontSize: isWide ? 34 : 28,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.textDark,
                                  height: 1.2,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (!isWide)
                          Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  AppTheme.primary,
                                  AppTheme.primaryLight
                                ],
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Center(
                              child:
                                  Text('🍽️', style: TextStyle(fontSize: 26)),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    // Wide: search left, featured right
                    if (isWide)
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              flex: 4,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _SearchBar(
                                    controller: searchController,
                                    onChanged: onSearchChanged,
                                    onCleared: onSearchCleared,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              flex: 6,
                              child: _FeaturedCard(
                                recipe: sampleRecipes[2],
                                compact: true,
                              ),
                            ),
                          ],
                        ),
                      )
                    else ...[
                      _SearchBar(
                        controller: searchController,
                        onChanged: onSearchChanged,
                        onCleared: onSearchCleared,
                      ),
                      const SizedBox(height: 20),
                      _FeaturedCard(
                          recipe: sampleRecipes[2], compact: false),
                    ],
                    const SizedBox(height: 28),
                    const SectionHeader(
                      title: 'Categories',
                      subtitle: 'Pick what you\'re craving',
                    ),
                    const SizedBox(height: 14),
                  ],
                ),
              ),
            ),
          ),
        ),

        // ── Category chips ─────────────────────────────────────────────
        SliverToBoxAdapter(
          child: SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: hPad),
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (_, i) => CategoryChip(
                label: categories[i],
                isSelected: selectedCategory == categories[i],
                onTap: () => onCategoryChanged(categories[i]),
              ),
            ),
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 24)),

        // ── Recipe count heading ───────────────────────────────────────
        SliverToBoxAdapter(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: hPad),
                child: SectionHeader(
                  title: 'Recipes',
                  subtitle: '${filteredRecipes.length} recipes found',
                ),
              ),
            ),
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 14)),

        // ── Recipe grid ────────────────────────────────────────────────
        if (filteredRecipes.isEmpty)
          const SliverToBoxAdapter(
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(60),
                child: Column(
                  children: [
                    Text('🔍', style: TextStyle(fontSize: 48)),
                    SizedBox(height: 12),
                    Text('No recipes found',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textDark,
                        )),
                    SizedBox(height: 6),
                    Text('Try a different search or category',
                        style: TextStyle(color: AppTheme.textMedium)),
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
                  final recipe = filteredRecipes[i];
                  return RecipeCard(
                    recipe: recipe,
                    isFavorite: favoriteIds.contains(recipe.id),
                    onTap: () => onRecipeTap(recipe),
                  );
                },
                childCount: filteredRecipes.length,
              ),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: cols,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: isWide ? 0.72 : 0.70,
              ),
            ),
          ),

        const SliverToBoxAdapter(child: SizedBox(height: 32)),
      ],
    );
  }
}

// ─── StatelessWidget: Search Bar ─────────────────────────────────────────────
class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onCleared;

  const _SearchBar({
    required this.controller,
    required this.onChanged,
    required this.onCleared,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: const TextStyle(fontSize: 14, color: AppTheme.textDark),
        decoration: InputDecoration(
          hintText: 'Search recipes...',
          hintStyle: const TextStyle(color: AppTheme.textLight, fontSize: 14),
          prefixIcon:
              const Icon(Icons.search_rounded, color: AppTheme.textMedium),
          suffixIcon: controller.text.isNotEmpty
              ? GestureDetector(
                  onTap: onCleared,
                  child: const Icon(Icons.close,
                      color: AppTheme.textMedium, size: 18),
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}

// ─── StatelessWidget: Featured Card ──────────────────────────────────────────
class _FeaturedCard extends StatelessWidget {
  final Recipe recipe;
  final bool compact;

  const _FeaturedCard({required this.recipe, required this.compact});

  @override
  Widget build(BuildContext context) {
    final height = compact ? 130.0 : 160.0;
    return Container(
      height: height,
      // FIX: clip everything inside, emoji cannot escape
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFF6B35), Color(0xFFFF9A5C)],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withOpacity(0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          // FIX: emoji sits inside the clipped container,
          // positioned so it looks decorative but cannot overflow
          Positioned(
            right: 12,
            top: 0,
            bottom: 0,
            child: Center(
              child: Text(
                recipe.emoji,
                style: TextStyle(fontSize: compact ? 72 : 86),
              ),
            ),
          ),
          // Text content on the left — constrained so it never
          // overlaps with or pushes past the emoji area
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 0, 120, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.25),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      '🔥 Featured Recipe',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  // FIX: Text with overflow ellipsis so long names don't push out
                  Text(
                    recipe.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${recipe.cookTime} min • ${recipe.calories} cal',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.85),
                      fontSize: 12,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
