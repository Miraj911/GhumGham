import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../models/event.dart';
import '../routes/app_routes.dart';
import '../utils/responsive.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Event> get _filteredEvents {
    if (_searchQuery.isEmpty) return sampleEvents;
    final q = _searchQuery.toLowerCase();
    return sampleEvents
        .where((e) =>
            e.title.toLowerCase().contains(q) ||
            e.location.toLowerCase().contains(q) ||
            e.description.toLowerCase().contains(q))
        .toList();
  }

  Widget _buildBody() {
    switch (_navIndex) {
      case 0:
        return _FeedTab(
          searchController: _searchController,
          searchQuery: _searchQuery,
          onSearchChanged: (v) => setState(() => _searchQuery = v),
          events: _filteredEvents,
        );
      case 1:
        return _ExploreTab(events: sampleEvents);
      default:
        return const SizedBox();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: _buildBody(),
      floatingActionButton: _navIndex == 0
          ? FloatingActionButton(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.createEvent),
              backgroundColor: AppColors.orange,
              shape: const CircleBorder(),
              child: const Icon(Icons.add, color: Colors.white, size: 28),
            )
          : null,
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _navIndex,
        onTap: (i) {
          if (i == 2) {
            Navigator.pushNamed(context, AppRoutes.profile);
          } else {
            setState(() => _navIndex = i);
          }
        },
      ),
    );
  }
}

// ─── Feed Tab ─────────────────────────────────────────────────────────────────

class _FeedTab extends StatelessWidget {
  final TextEditingController searchController;
  final String searchQuery;
  final ValueChanged<String> onSearchChanged;
  final List<Event> events;

  const _FeedTab({
    required this.searchController,
    required this.searchQuery,
    required this.onSearchChanged,
    required this.events,
  });

  @override
  Widget build(BuildContext context) {
    final hp = Responsive.hPadding(context);

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(hp, 16, hp, 12),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Ghum Gham',
                          style: AppTextStyles.subheading.copyWith(
                            color: AppColors.orange,
                            fontSize: Responsive.fontSize(context, 20, min: 17, max: 24),
                          )),
                      const Text('Find events near you', style: AppTextStyles.caption),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, AppRoutes.profile),
                  child: CircleAvatar(
                    radius: 20,
                    backgroundColor: AppColors.orange.withOpacity(0.15),
                    child: const Icon(Icons.person_outline, color: AppColors.orange, size: 20),
                  ),
                ),
              ],
            ),
          ),
          // Search bar
          Padding(
            padding: EdgeInsets.symmetric(horizontal: hp),
            child: Container(
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: TextField(
                controller: searchController,
                onChanged: onSearchChanged,
                style: AppTextStyles.body.copyWith(fontSize: 13),
                decoration: InputDecoration(
                  hintText: 'search for events',
                  hintStyle: AppTextStyles.caption,
                  prefixIcon: const Icon(Icons.search, color: AppColors.subtext, size: 18),
                  suffixIcon: searchQuery.isNotEmpty
                      ? GestureDetector(
                          onTap: () { searchController.clear(); onSearchChanged(''); },
                          child: const Icon(Icons.close, color: AppColors.subtext, size: 16),
                        )
                      : null,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  filled: false,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: events.isEmpty
                ? _EmptyState()
                : ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: hp),
                    itemCount: events.length,
                    itemBuilder: (context, index) {
                      final event = events[index];
                      return EventCard(
                        title: event.title,
                        location: event.location,
                        dateLabel: event.dateLabel,
                        description: event.description,
                        onTap: () => Navigator.pushNamed(
                          context, AppRoutes.eventDetail, arguments: event),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.explore_off_outlined,
              size: 64, color: AppColors.subtext.withOpacity(0.4)),
          const SizedBox(height: 16),
          const Text('No events yet!', style: AppTextStyles.subheading),
          const SizedBox(height: 8),
          const Text('Be the first to create one.', style: AppTextStyles.caption),
          const SizedBox(height: 24),
          SizedBox(
            width: 180,
            child: ElevatedButton.icon(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.createEvent),
              icon: const Icon(Icons.add, size: 18),
              label: const Text('create new event'),
              style: ElevatedButton.styleFrom(minimumSize: const Size(180, 44)),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Explore Tab ─────────────────────────────────────────────────────────────

class _ExploreTab extends StatelessWidget {
  final List<Event> events;
  const _ExploreTab({required this.events});

  @override
  Widget build(BuildContext context) {
    final hp = Responsive.hPadding(context);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(hp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Explore',
                style: AppTextStyles.heading.copyWith(
                    fontSize: Responsive.fontSize(context, 26, min: 22, max: 30))),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: events.length,
                itemBuilder: (_, i) {
                  final e = events[i];
                  return EventCard(
                    title: e.title,
                    location: e.location,
                    dateLabel: e.dateLabel,
                    description: e.description,
                    onTap: () => Navigator.pushNamed(
                        context, AppRoutes.eventDetail, arguments: e),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
