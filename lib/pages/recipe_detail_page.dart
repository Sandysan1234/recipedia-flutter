import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../models/theme.dart';
import '../utils/responsive.dart';
import '../widgets/widgets.dart';

// ─── StatefulWidget: Recipe Detail Page ─────────────────────────────────────
class RecipeDetailPage extends StatefulWidget {
  final Recipe recipe;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  const RecipeDetailPage({
    super.key,
    required this.recipe,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  @override
  State<RecipeDetailPage> createState() => _RecipeDetailPageState();
}

class _RecipeDetailPageState extends State<RecipeDetailPage>
    with SingleTickerProviderStateMixin {
  late bool _isFavorite;
  late TabController _tabController;
  int _servings = 0;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.isFavorite;
    _tabController = TabController(length: 2, vsync: this);
    _servings = widget.recipe.servings;
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _toggleFavorite() {
    setState(() => _isFavorite = !_isFavorite);
    widget.onToggleFavorite();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            _isFavorite ? '❤️ Added to favorites!' : '💔 Removed from favorites'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppTheme.secondary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = Responsive.isWide(context);

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: isWide ? _buildWide(context) : _buildNarrow(context),
      ),
    );
  }

  // ─── Wide layout (tablet / desktop / browser) ────────────────────────────
  Widget _buildWide(BuildContext context) {
    final hPad = Responsive.hPad(context);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1100),
        child: Padding(
          padding: EdgeInsets.fromLTRB(hPad, 24, hPad, 24),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Left panel ───────────────────────────────────────────
              Expanded(
                flex: 4,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _TopBar(
                        isFavorite: _isFavorite,
                        rating: widget.recipe.rating,
                        onBack: () => Navigator.pop(context),
                        onFavorite: _toggleFavorite,
                      ),
                      const SizedBox(height: 24),
                      _HeroCard(recipe: widget.recipe, height: 280),
                      const SizedBox(height: 24),
                      _InfoGrid(
                        recipe: widget.recipe,
                        servings: _servings,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 28),
              // ── Right panel ──────────────────────────────────────────
              Expanded(
                flex: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    Text(
                      widget.recipe.name,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textDark,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      widget.recipe.description,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.textMedium,
                        height: 1.65,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _TabSection(
                      tabController: _tabController,
                      recipe: widget.recipe,
                      servings: _servings,
                      onServingsChanged: (v) => setState(() => _servings = v),
                      expandable: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Narrow layout (mobile) ──────────────────────────────────────────────
  Widget _buildNarrow(BuildContext context) {
    return Column(
      children: [
        // Scrollable top section
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TopBar(
                  isFavorite: _isFavorite,
                  rating: widget.recipe.rating,
                  onBack: () => Navigator.pop(context),
                  onFavorite: _toggleFavorite,
                ),
                const SizedBox(height: 16),
                _HeroCard(recipe: widget.recipe, height: 210),
                const SizedBox(height: 20),
                Text(
                  widget.recipe.name,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textDark,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.recipe.description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.textMedium,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 20),
                _InfoGrid(recipe: widget.recipe, servings: _servings),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
        // Pinned tabs
        _TabSection(
          tabController: _tabController,
          recipe: widget.recipe,
          servings: _servings,
          onServingsChanged: (v) => setState(() => _servings = v),
          expandable: false,
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}

// ─── StatelessWidget: Top Bar ─────────────────────────────────────────────────
class _TopBar extends StatelessWidget {
  final bool isFavorite;
  final double rating;
  final VoidCallback onBack;
  final VoidCallback onFavorite;

  const _TopBar({
    required this.isFavorite,
    required this.rating,
    required this.onBack,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: onBack,
          child: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(13),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 8),
              ],
            ),
            child: const Icon(Icons.arrow_back_rounded,
                color: AppTheme.textDark, size: 20),
          ),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppTheme.warning.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              const Icon(Icons.star_rounded, color: AppTheme.warning, size: 16),
              const SizedBox(width: 4),
              Text(
                rating.toString(),
                style: const TextStyle(
                    color: AppTheme.warning,
                    fontWeight: FontWeight.bold,
                    fontSize: 13),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: onFavorite,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: isFavorite
                  ? AppTheme.primary.withOpacity(0.1)
                  : AppTheme.surface,
              borderRadius: BorderRadius.circular(13),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 8),
              ],
            ),
            child: Icon(
              isFavorite ? Icons.favorite_rounded : Icons.favorite_border,
              color: isFavorite ? AppTheme.primary : AppTheme.textMedium,
              size: 20,
            ),
          ),
        ),
      ],
    );
  }
}

// ─── StatelessWidget: Hero Card ───────────────────────────────────────────────
class _HeroCard extends StatelessWidget {
  final Recipe recipe;
  final double height;

  const _HeroCard({required this.recipe, required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primary.withOpacity(0.1),
            AppTheme.primaryLight.withOpacity(0.2),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Stack(
        children: [
          Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(recipe.emoji,
                  style: TextStyle(fontSize: height * 0.45)),
            ),
          ),
          Positioned(
            bottom: 16,
            left: 16,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                recipe.category,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── StatelessWidget: Info Grid ───────────────────────────────────────────────
class _InfoGrid extends StatelessWidget {
  final Recipe recipe;
  final int servings;

  const _InfoGrid({required this.recipe, required this.servings});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: InfoTile(
            icon: Icons.schedule_rounded,
            value: '${recipe.cookTime}m',
            label: 'Cook Time',
            color: AppTheme.primary,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: InfoTile(
            icon: Icons.local_fire_department_rounded,
            value: '${recipe.calories}',
            label: 'Calories',
            color: const Color(0xFFE17055),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: InfoTile(
            icon: Icons.people_rounded,
            value: '$servings',
            label: 'Servings',
            color: AppTheme.success,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: InfoTile(
            icon: Icons.bar_chart_rounded,
            value: recipe.difficulty,
            label: 'Level',
            color: AppTheme.warning,
          ),
        ),
      ],
    );
  }
}

// ─── StatefulWidget: Tab Section (ingredients + steps) ───────────────────────
class _TabSection extends StatelessWidget {
  final TabController tabController;
  final Recipe recipe;
  final int servings;
  final ValueChanged<int> onServingsChanged;
  final bool expandable; // true = wide layout (uses Expanded internally)

  const _TabSection({
    required this.tabController,
    required this.recipe,
    required this.servings,
    required this.onServingsChanged,
    required this.expandable,
  });

  @override
  Widget build(BuildContext context) {
    final tabBar = Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8),
        ],
      ),
      child: TabBar(
        controller: tabController,
        indicator: BoxDecoration(
          color: AppTheme.primary,
          borderRadius: BorderRadius.circular(14),
        ),
        indicatorPadding: const EdgeInsets.all(4),
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: Colors.white,
        unselectedLabelColor: AppTheme.textMedium,
        labelStyle:
            const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        tabs: const [Tab(text: 'Ingredients'), Tab(text: 'Steps')],
      ),
    );

    final tabViews = [
      _IngredientsTab(
          recipe: recipe,
          servings: servings,
          onServingsChanged: onServingsChanged),
      _StepsTab(recipe: recipe),
    ];

    if (expandable) {
      // Wide: tabs take remaining vertical space via Expanded
      return Expanded(
        child: Column(
          children: [
            tabBar,
            const SizedBox(height: 4),
            Expanded(
              child: TabBarView(
                controller: tabController,
                children: tabViews,
              ),
            ),
          ],
        ),
      );
    }

    // Mobile: fixed height
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        tabBar,
        const SizedBox(height: 4),
        SizedBox(
          height: 340,
          child: TabBarView(
            controller: tabController,
            children: tabViews,
          ),
        ),
      ],
    );
  }
}

// ─── StatelessWidget: Ingredients Tab ────────────────────────────────────────
class _IngredientsTab extends StatelessWidget {
  final Recipe recipe;
  final int servings;
  final ValueChanged<int> onServingsChanged;

  const _IngredientsTab({
    required this.recipe,
    required this.servings,
    required this.onServingsChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
      children: [
        Row(
          children: [
            const Text(
              'Servings',
              style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textDark),
            ),
            const Spacer(),
            _ServingsControl(
              servings: servings,
              onDecrement:
                  servings > 1 ? () => onServingsChanged(servings - 1) : null,
              onIncrement: () => onServingsChanged(servings + 1),
            ),
          ],
        ),
        const SizedBox(height: 14),
        ...recipe.ingredients.map(
          (ing) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                  color: AppTheme.textLight.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                      color: AppTheme.primary, shape: BoxShape.circle),
                ),
                const SizedBox(width: 12),
                Expanded(
                    child: Text(ing,
                        style: const TextStyle(
                            fontSize: 14, color: AppTheme.textDark))),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─── StatelessWidget: Steps Tab ───────────────────────────────────────────────
class _StepsTab extends StatelessWidget {
  final Recipe recipe;

  const _StepsTab({required this.recipe});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
      itemCount: recipe.steps.length,
      separatorBuilder: (_, __) => const SizedBox(height: 18),
      itemBuilder: (_, i) => StepCard(
        stepNumber: i + 1,
        description: recipe.steps[i],
      ),
    );
  }
}

// ─── StatelessWidget: Servings Control ───────────────────────────────────────
class _ServingsControl extends StatelessWidget {
  final int servings;
  final VoidCallback? onDecrement;
  final VoidCallback onIncrement;

  const _ServingsControl({
    required this.servings,
    required this.onDecrement,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _CircleBtn(icon: Icons.remove, onTap: onDecrement, active: false),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            '$servings',
            style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.textDark),
          ),
        ),
        _CircleBtn(icon: Icons.add, onTap: onIncrement, active: true),
      ],
    );
  }
}

class _CircleBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final bool active;

  const _CircleBtn(
      {required this.icon, required this.onTap, required this.active});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: onTap == null
              ? AppTheme.textLight.withOpacity(0.2)
              : active
                  ? AppTheme.primary
                  : AppTheme.surface,
          borderRadius: BorderRadius.circular(10),
          border: !active && onTap != null
              ? Border.all(color: AppTheme.textLight.withOpacity(0.5))
              : null,
        ),
        child: Icon(
          icon,
          size: 16,
          color: onTap == null
              ? AppTheme.textLight
              : active
                  ? Colors.white
                  : AppTheme.textDark,
        ),
      ),
    );
  }
}
