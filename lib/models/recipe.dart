class Recipe {
  final String id;
  final String name;
  final String category;
  final String description;
  final int cookTime; // in minutes
  final int servings;
  final double rating;
  final int calories;
  final List<String> ingredients;
  final List<String> steps;
  final String emoji;
  final String difficulty;

  const Recipe({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.cookTime,
    required this.servings,
    required this.rating,
    required this.calories,
    required this.ingredients,
    required this.steps,
    required this.emoji,
    required this.difficulty,
  });
}

const List<Recipe> sampleRecipes = [
  Recipe(
    id: '1',
    name: 'Spaghetti Carbonara',
    category: 'Pasta',
    description:
        'A classic Italian pasta dish made with eggs, cheese, pancetta, and pepper. Creamy, rich, and absolutely delicious.',
    cookTime: 25,
    servings: 4,
    rating: 4.8,
    calories: 520,
    emoji: '🍝',
    difficulty: 'Medium',
    ingredients: [
      '400g spaghetti',
      '200g pancetta or guanciale',
      '4 large eggs',
      '100g Pecorino Romano cheese, grated',
      '100g Parmesan cheese, grated',
      '2 cloves garlic',
      'Salt and black pepper to taste',
      'Fresh parsley for garnish',
    ],
    steps: [
      'Bring a large pot of salted water to boil and cook spaghetti until al dente.',
      'Meanwhile, sauté pancetta in a pan over medium heat until crispy. Add garlic and cook 1 minute.',
      'Whisk together eggs, Pecorino Romano, and Parmesan in a bowl. Season with black pepper.',
      'Drain pasta, reserving 1 cup pasta water.',
      'Remove pan from heat. Add pasta to pancetta, then pour egg mixture over, tossing quickly.',
      'Add pasta water gradually to achieve creamy consistency.',
      'Serve immediately with extra cheese and parsley.',
    ],
  ),
  Recipe(
    id: '2',
    name: 'Avocado Toast',
    category: 'Breakfast',
    description:
        'The ultimate trendy breakfast — creamy avocado on perfectly toasted bread topped with a poached egg.',
    cookTime: 10,
    servings: 2,
    rating: 4.5,
    calories: 320,
    emoji: '🥑',
    difficulty: 'Easy',
    ingredients: [
      '2 slices sourdough bread',
      '1 ripe avocado',
      '2 eggs',
      '1 lemon, juiced',
      'Red pepper flakes',
      'Salt and pepper',
      'Everything bagel seasoning',
      'Microgreens for garnish',
    ],
    steps: [
      'Toast the sourdough bread until golden and crispy.',
      'Halve avocado, remove pit, and scoop flesh into a bowl.',
      'Mash avocado with lemon juice, salt, and pepper to your preferred consistency.',
      'Poach eggs in simmering water with a splash of vinegar for 3-4 minutes.',
      'Spread mashed avocado generously on toast.',
      'Top with poached egg, red pepper flakes, and everything bagel seasoning.',
      'Garnish with microgreens and serve immediately.',
    ],
  ),
  Recipe(
    id: '3',
    name: 'Chicken Tikka Masala',
    category: 'Curry',
    description:
        'A beloved Indian-inspired dish with tender chicken in a rich, spiced tomato cream sauce.',
    cookTime: 45,
    servings: 4,
    rating: 4.9,
    calories: 680,
    emoji: '🍛',
    difficulty: 'Hard',
    ingredients: [
      '800g chicken breast, cubed',
      '400ml coconut cream',
      '400g canned tomatoes',
      '1 onion, finely diced',
      '4 cloves garlic, minced',
      '2 tbsp ginger, grated',
      '3 tbsp tikka masala paste',
      'Fresh coriander to serve',
      'Basmati rice or naan bread',
    ],
    steps: [
      'Marinate chicken in yogurt, tikka paste, and spices for at least 30 minutes.',
      'Grill or pan-fry chicken until charred on edges and cooked through. Set aside.',
      'Sauté onion in oil over medium heat until golden, about 8 minutes.',
      'Add garlic, ginger, and tikka paste. Cook for 2 minutes until fragrant.',
      'Add tomatoes and simmer for 10 minutes, stirring occasionally.',
      'Stir in coconut cream and add cooked chicken. Simmer 10 more minutes.',
      'Season to taste. Serve over basmati rice, garnished with fresh coriander.',
    ],
  ),
  Recipe(
    id: '4',
    name: 'Berry Smoothie Bowl',
    category: 'Breakfast',
    description:
        'A vibrant, nutritious smoothie bowl packed with antioxidants and topped with fresh fruit and granola.',
    cookTime: 5,
    servings: 1,
    rating: 4.6,
    calories: 380,
    emoji: '🫐',
    difficulty: 'Easy',
    ingredients: [
      '1 cup frozen mixed berries',
      '1 frozen banana',
      '½ cup almond milk',
      '2 tbsp granola',
      'Fresh strawberries',
      'Blueberries',
      'Chia seeds',
      'Honey drizzle',
      'Coconut flakes',
    ],
    steps: [
      'Blend frozen berries and banana with almond milk until thick and smooth.',
      'Pour into a bowl — the mixture should be thick enough to hold toppings.',
      'Arrange granola, fresh berries, and coconut flakes on top.',
      'Sprinkle chia seeds and drizzle honey over everything.',
      'Serve immediately and enjoy!',
    ],
  ),
  Recipe(
    id: '5',
    name: 'Beef Tacos',
    category: 'Mexican',
    description:
        'Juicy seasoned beef in crispy taco shells loaded with fresh toppings. A crowd-pleasing favourite!',
    cookTime: 20,
    servings: 4,
    rating: 4.7,
    calories: 450,
    emoji: '🌮',
    difficulty: 'Easy',
    ingredients: [
      '500g ground beef',
      '8 taco shells',
      '1 packet taco seasoning',
      'Shredded lettuce',
      'Diced tomatoes',
      'Shredded cheddar cheese',
      'Sour cream',
      'Guacamole',
      'Salsa',
      'Lime wedges',
    ],
    steps: [
      'Brown ground beef in a skillet over medium-high heat, breaking it apart.',
      'Drain excess fat, then add taco seasoning and ¼ cup water.',
      'Simmer for 5 minutes until sauce thickens and coats the meat.',
      'Warm taco shells in oven for 2-3 minutes per package instructions.',
      'Fill shells with seasoned beef.',
      'Top with lettuce, tomatoes, cheese, sour cream, guacamole, and salsa.',
      'Serve with lime wedges and enjoy!',
    ],
  ),
  Recipe(
    id: '6',
    name: 'Chocolate Lava Cake',
    category: 'Dessert',
    description:
        'Decadent individual chocolate cakes with a warm, gooey molten center. Pure indulgence in every bite.',
    cookTime: 15,
    servings: 4,
    rating: 4.9,
    calories: 590,
    emoji: '🍫',
    difficulty: 'Medium',
    ingredients: [
      '200g dark chocolate (70%)',
      '100g unsalted butter',
      '4 eggs',
      '4 egg yolks',
      '100g caster sugar',
      '2 tbsp plain flour',
      'Pinch of salt',
      'Vanilla ice cream to serve',
      'Cocoa powder for dusting',
    ],
    steps: [
      'Preheat oven to 200°C. Grease and dust 4 ramekins with cocoa powder.',
      'Melt chocolate and butter together over a double boiler. Stir until smooth.',
      'Whisk eggs, yolks, and sugar until pale and thick, about 5 minutes.',
      'Fold chocolate mixture into egg mixture gently.',
      'Sift in flour and salt, fold until just combined.',
      'Pour batter into prepared ramekins. Refrigerate for 10 minutes.',
      'Bake for exactly 10-12 minutes until edges are set but center jiggles.',
      'Turn out onto plates and serve immediately with ice cream.',
    ],
  ),
];

const List<String> categories = [
  'All',
  'Breakfast',
  'Pasta',
  'Curry',
  'Mexican',
  'Dessert',
];
