import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../constants/app_colors.dart';
import '../constants/app_constants.dart';
import '../providers/app_provider.dart';
import '../widgets/magic_card.dart';
import '../widgets/character_card.dart';
import '../widgets/spell_card.dart';
import '../widgets/house_card.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final charactersAsync = ref.watch(charactersProvider);
    final spellsAsync = ref.watch(spellsProvider);
    final housesAsync = ref.watch(housesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => _showSearchDialog(context),
          ),
          IconButton(
            icon: const Icon(Icons.quiz),
            onPressed: () => context.go('/quiz'),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.go('/settings'),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(charactersProvider.notifier).refreshCharacters();
          await ref.read(spellsProvider.notifier).refreshSpells();
          await ref.read(housesProvider.notifier).refreshHouses();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildWelcomeSection(context),
              const SizedBox(height: AppConstants.largePadding),

              _buildQuickActions(context),
              const SizedBox(height: AppConstants.largePadding),

              _buildFeaturedCharacters(context, ref, charactersAsync),
              const SizedBox(height: AppConstants.largePadding),

              _buildFeaturedSpells(context, ref, spellsAsync),
              const SizedBox(height: AppConstants.largePadding),

              _buildHousesSection(context, ref, housesAsync),
              const SizedBox(height: AppConstants.largePadding),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeSection(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.largePadding),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: AppColors.primaryGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppConstants.borderRadius * 2),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Welcome to the\nWizarding World!',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: AppConstants.smallPadding),
          const Text(
            'Explore magical characters, spells, houses, and potions from the Harry Potter universe.',
            style: TextStyle(fontSize: 16, color: Colors.white70),
          ),
          const SizedBox(height: AppConstants.defaultPadding),
          ElevatedButton.icon(
            onPressed: () => context.go('/characters'),
            icon: const Icon(Icons.explore),
            label: const Text('Start Exploring'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.largePadding,
                vertical: AppConstants.defaultPadding,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: AppConstants.defaultPadding),
        Row(
          children: [
            Expanded(
              child: MagicCard(
                title: 'Sorting Hat',
                subtitle: 'Discover your house',
                icon: Icons.psychology,
                gradient: AppColors.gryffindorGradient,
                onTap: () => _showSortingHat(context),
              ),
            ),
            const SizedBox(width: AppConstants.defaultPadding),
            Expanded(
              child: MagicCard(
                title: 'Quiz',
                subtitle: 'Test your knowledge',
                icon: Icons.quiz,
                gradient: AppColors.slytherinGradient,
                onTap: () => context.go('/quiz'),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppConstants.defaultPadding),
        Row(
          children: [
            Expanded(
              child: MagicCard(
                title: 'Favorites',
                subtitle: 'Your saved items',
                icon: Icons.favorite,
                gradient: AppColors.ravenclawGradient,
                onTap: () => context.go('/favorites'),
              ),
            ),
            const SizedBox(width: AppConstants.defaultPadding),
            Expanded(
              child: MagicCard(
                title: 'Search',
                subtitle: 'Find anything',
                icon: Icons.search,
                gradient: AppColors.hufflepuffGradient,
                onTap: () => _showSearchDialog(context),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFeaturedCharacters(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<List<dynamic>> charactersAsync,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Featured Characters',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: () => context.go('/characters'),
              child: const Text('View All'),
            ),
          ],
        ),
        const SizedBox(height: AppConstants.defaultPadding),
        SizedBox(
          height: 200,
          child: charactersAsync.when(
            data: (characters) {
              if (characters.isEmpty) {
                return const Center(child: Text('No characters available'));
              }

              // Show first 5 characters
              final featuredCharacters = characters.take(5).toList();

              return ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: featuredCharacters.length,
                itemBuilder: (context, index) {
                  final character = featuredCharacters[index];
                  return Padding(
                    padding: EdgeInsets.only(
                      right: index < featuredCharacters.length - 1
                          ? AppConstants.defaultPadding
                          : 0,
                    ),
                    child: SizedBox(
                      width: 150,
                      child: CharacterCard(
                        character: character,
                        onTap: () =>
                            context.go('/characters/detail/${character.id}'),
                        onFavoriteToggle: () => ref
                            .read(charactersProvider.notifier)
                            .toggleFavorite(character.id),
                      ),
                    ),
                  );
                },
              );
            },
            loading: () => const LoadingWidget(),
            error: (error, stack) => CustomErrorWidget(
              error: error.toString(),
              onRetry: () =>
                  ref.read(charactersProvider.notifier).loadCharacters(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedSpells(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<List<dynamic>> spellsAsync,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Popular Spells',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: () => context.go('/spells'),
              child: const Text('View All'),
            ),
          ],
        ),
        const SizedBox(height: AppConstants.defaultPadding),
        SizedBox(
          height: 120,
          child: spellsAsync.when(
            data: (spells) {
              if (spells.isEmpty) {
                return const Center(child: Text('No spells available'));
              }

              // Show first 3 spells
              final featuredSpells = spells.take(3).toList();

              return ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: featuredSpells.length,
                itemBuilder: (context, index) {
                  final spell = featuredSpells[index];
                  return Padding(
                    padding: EdgeInsets.only(
                      right: index < featuredSpells.length - 1
                          ? AppConstants.defaultPadding
                          : 0,
                    ),
                    child: SizedBox(
                      width: 250,
                      child: SpellCard(
                        spell: spell,
                        onTap: () => context.go('/spells/detail/${spell.id}'),
                        onFavoriteToggle: () => ref
                            .read(spellsProvider.notifier)
                            .toggleFavorite(spell.id),
                      ),
                    ),
                  );
                },
              );
            },
            loading: () => const LoadingWidget(),
            error: (error, stack) => CustomErrorWidget(
              error: error.toString(),
              onRetry: () => ref.read(spellsProvider.notifier).loadSpells(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHousesSection(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<List<dynamic>> housesAsync,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Hogwarts Houses',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: () => context.go('/houses'),
              child: const Text('View All'),
            ),
          ],
        ),
        const SizedBox(height: AppConstants.defaultPadding),
        SizedBox(
          height: 180,
          child: housesAsync.when(
            data: (houses) {
              if (houses.isEmpty) {
                return const Center(child: Text('No houses available'));
              }

              return ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: houses.length,
                itemBuilder: (context, index) {
                  final house = houses[index];
                  return Padding(
                    padding: EdgeInsets.only(
                      right: index < houses.length - 1
                          ? AppConstants.defaultPadding
                          : 0,
                    ),
                    child: SizedBox(
                      width: 160,
                      child: HouseCard(
                        house: house,
                        onTap: () => context.go('/houses/detail/${house.id}'),
                      ),
                    ),
                  );
                },
              );
            },
            loading: () => const LoadingWidget(),
            error: (error, stack) => CustomErrorWidget(
              error: error.toString(),
              onRetry: () => ref.read(housesProvider.notifier).loadHouses(),
            ),
          ),
        ),
      ],
    );
  }

  void _showSearchDialog(BuildContext context) {
    showDialog(context: context, builder: (context) => const SearchDialog());
  }

  void _showSortingHat(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const SortingHatDialog(),
    );
  }
}

class SearchDialog extends StatefulWidget {
  const SearchDialog({super.key});

  @override
  State<SearchDialog> createState() => _SearchDialogState();
}

class _SearchDialogState extends State<SearchDialog> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedCategory = 'all';

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Search the Wizarding World'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _searchController,
            decoration: const InputDecoration(
              hintText: 'Search characters, spells, houses...',
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
              });
            },
          ),
          const SizedBox(height: AppConstants.defaultPadding),
          DropdownButtonFormField<String>(
            value: _selectedCategory,
            decoration: const InputDecoration(labelText: 'Category'),
            items: const [
              DropdownMenuItem(value: 'all', child: Text('All')),
              DropdownMenuItem(value: 'characters', child: Text('Characters')),
              DropdownMenuItem(value: 'spells', child: Text('Spells')),
              DropdownMenuItem(value: 'houses', child: Text('Houses')),
              DropdownMenuItem(value: 'potions', child: Text('Potions')),
            ],
            onChanged: (value) {
              setState(() {
                _selectedCategory = value!;
              });
            },
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _searchQuery.isEmpty ? null : _performSearch,
          child: const Text('Search'),
        ),
      ],
    );
  }

  void _performSearch() {
    // Navigate to appropriate screen with search query
    switch (_selectedCategory) {
      case 'characters':
        context.go('/characters?search=$_searchQuery');
        break;
      case 'spells':
        context.go('/spells?search=$_searchQuery');
        break;
      case 'houses':
        context.go('/houses?search=$_searchQuery');
        break;
      case 'potions':
        context.go('/potions?search=$_searchQuery');
        break;
      default:
        // For 'all', go to characters with search
        context.go('/characters?search=$_searchQuery');
        break;
    }
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}

class SortingHatDialog extends StatelessWidget {
  const SortingHatDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final houses = ['Gryffindor', 'Slytherin', 'Ravenclaw', 'Hufflepuff'];
    final randomHouse = houses[DateTime.now().millisecond % houses.length];

    return AlertDialog(
      title: const Text('🎩 The Sorting Hat'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'The Sorting Hat has decided your house:',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: AppConstants.defaultPadding),
          Container(
            padding: const EdgeInsets.all(AppConstants.largePadding),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: AppColors.getHouseGradient(randomHouse),
              ),
              borderRadius: BorderRadius.circular(AppConstants.borderRadius),
            ),
            child: Text(
              randomHouse,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: AppConstants.defaultPadding),
          const Text(
            'Congratulations! You have been sorted into your house.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.of(context).pop();
            context.go('/houses/detail/${randomHouse.toLowerCase()}');
          },
          child: const Text('Learn More'),
        ),
      ],
    );
  }
}
