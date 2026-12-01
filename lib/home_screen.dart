import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'home_content.dart';
import 'home_sections.dart';

enum _Tab {
  home('Home', Icons.home_rounded, Icons.home_outlined),
  explore('Explore', Icons.explore_rounded, Icons.explore_outlined),
  wallet(
    'Wallet',
    Icons.account_balance_wallet_rounded,
    Icons.account_balance_wallet_outlined,
  ),
  activity('Activity', Icons.receipt_long_rounded, Icons.receipt_long_outlined),
  inbox('Inbox', Icons.chat_bubble_rounded, Icons.chat_bubble_outline_rounded);

  const _Tab(this.label, this.selectedIcon, this.icon);

  final String label;
  final IconData selectedIcon;
  final IconData icon;
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _menuDirectionThreshold = 12.0;

  final _feedScroll = ScrollController();
  final _discoverKey = GlobalKey();
  _Tab _tab = _Tab.home;
  String _location = 'Phnom Penh';
  bool _atTop = true;
  bool _bottomMenuVisible = true;
  double _menuScrollAnchor = 0;
  bool _showScrollHint = true;
  Timer? _scrollHintTimer;

  @override
  void initState() {
    super.initState();
    _feedScroll.addListener(_updateScrollChrome);
    _scrollHintTimer = Timer(const Duration(seconds: 4), _hideScrollHint);
  }

  @override
  void dispose() {
    _scrollHintTimer?.cancel();
    _feedScroll.dispose();
    super.dispose();
  }

  void _updateScrollChrome() {
    final offset = _feedScroll.offset;
    final atTop = offset <= 1;
    // Measure a reversal from the furthest offset reached in that direction.
    if (_bottomMenuVisible
        ? offset < _menuScrollAnchor
        : offset > _menuScrollAnchor) {
      _menuScrollAnchor = offset;
    }
    final distance = offset - _menuScrollAnchor;
    final bottomMenuVisible =
        atTop ||
        (_bottomMenuVisible
            ? distance < _menuDirectionThreshold
            : distance <= -_menuDirectionThreshold);
    if (_bottomMenuVisible != bottomMenuVisible) _menuScrollAnchor = offset;
    if (_atTop != atTop || _bottomMenuVisible != bottomMenuVisible) {
      setState(() {
        _atTop = atTop;
        _bottomMenuVisible = bottomMenuVisible;
      });
    }
    if (!atTop) _hideScrollHint();
  }

  void _hideScrollHint() {
    _scrollHintTimer?.cancel();
    if (_showScrollHint) setState(() => _showScrollHint = false);
  }

  void _selectTab(_Tab tab) {
    if (_tab == tab) {
      if (tab == _Tab.home) {
        _feedScroll.animateTo(
          0,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOutCubic,
        );
      }
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() {
      _tab = tab;
      if (tab == _Tab.home) {
        _bottomMenuVisible = true;
        _menuScrollAnchor = _feedScroll.offset;
      }
    });
  }

  void _scrollToDiscover() {
    _hideScrollHint();
    final section = _discoverKey.currentContext;
    if (section != null) {
      Scrollable.ensureVisible(
        section,
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _pickLocation() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Choose your area', style: sectionTitle),
              const SizedBox(height: 12),
              for (final area in [
                'Phnom Penh',
                'BKK 1',
                'Toul Kork',
                'Tonle Bassac',
              ])
                ListTile(
                  leading: const Icon(Icons.place_outlined),
                  title: Text(area),
                  trailing: area == _location
                      ? const Icon(Icons.check_rounded, color: violet)
                      : null,
                  onTap: () {
                    setState(() => _location = area);
                    Navigator.pop(sheetContext);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _openSearch() {
    _hideScrollHint();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => FractionallySizedBox(
        heightFactor: 0.94,
        child: _DiscoverySearch(onOpen: _openDiscovery),
      ),
    );
  }

  void _showDetail({
    required String title,
    required String description,
    required IconData icon,
    String? image,
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 0, 22, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (image != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: AspectRatio(aspectRatio: 2, child: LocalPhoto(image)),
                )
              else
                Align(
                  alignment: Alignment.centerLeft,
                  child: Icon(icon, size: 34, color: violet),
                ),
              const SizedBox(height: 16),
              Text(title, style: sectionTitle.copyWith(fontSize: 25)),
              const SizedBox(height: 6),
              Text(
                description,
                style: const TextStyle(
                  color: muted,
                  fontSize: 15,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openService(Service service) {
    if (service.name == 'All services') {
      _selectTab(_Tab.explore);
      return;
    }
    _showDetail(
      title: service.name,
      description: service.description,
      icon: service.icon,
    );
  }

  void _openPromotion(Promotion promotion) {
    _showDetail(
      title: promotion.title.replaceAll('\n', ' '),
      description: promotion.description,
      icon: Icons.local_offer_outlined,
      image: promotion.image,
    );
  }

  void _openDiscovery(Discovery discovery) {
    _showDetail(
      title: discovery.name,
      description:
          '${discovery.category} · ${discovery.distance}\n${discovery.rating} stars · ${discovery.offer}',
      icon: Icons.place_outlined,
      image: discovery.image,
    );
  }

  Widget _buildHome(double bottomMenuInset) {
    return CustomScrollView(
      key: const ValueKey('home-scroll'),
      controller: _feedScroll,
      physics: const ClampingScrollPhysics(),
      semanticChildCount: discoveries.length,
      slivers: [
        SliverToBoxAdapter(
          child: HomeHeader(
            location: _location,
            onLocation: _pickLocation,
            onSearch: _openSearch,
            onScan: () => _showDetail(
              title: 'Scan a code',
              description: 'The scanner is unavailable in this offline demo.',
              icon: Icons.qr_code_scanner_rounded,
            ),
            onRewards: () => _showDetail(
              title: 'Morrow Rewards',
              description:
                  'Browse member offers from local shops and restaurants.',
              icon: Icons.stars_rounded,
            ),
          ),
        ),
        SliverToBoxAdapter(child: ServiceGrid(onOpen: _openService)),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(15, 10, 15, 44),
          sliver: SliverToBoxAdapter(
            child: Align(
              alignment: Alignment.centerLeft,
              child: PaymentShortcut(onTap: () => _selectTab(_Tab.wallet)),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: PromotionCarousel(onOpen: _openPromotion),
              ),
              Positioned(
                bottom: 6,
                left: 0,
                right: 0,
                child: Center(
                  child: IgnorePointer(
                    ignoring: !_showScrollHint,
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 180),
                      opacity: _showScrollHint ? 1 : 0,
                      child: FilledButton.icon(
                        onPressed: _scrollToDiscover,
                        icon: const Icon(
                          Icons.arrow_downward_rounded,
                          size: 18,
                        ),
                        label: const Text('Scroll for more'),
                        style: FilledButton.styleFrom(
                          backgroundColor: plum,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(key: _discoverKey, height: 1)),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(15, 0, 15, 16 + bottomMenuInset),
          sliver: DiscoveryGrid(onOpen: _openDiscovery),
        ),
      ],
    );
  }

  Widget _buildTab() {
    switch (_tab) {
      case _Tab.home:
        return const SizedBox.shrink();
      case _Tab.explore:
        return ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          children: [
            const Text('Explore', style: sectionTitle),
            const SizedBox(height: 12),
            for (final service in servicePages.expand((page) => page))
              if (service.name != 'All services')
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: ServiceIcon(service: service),
                  title: Text(service.name),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _openService(service),
                ),
          ],
        );
      case _Tab.wallet:
        return const _TabPlaceholder(
          icon: Icons.account_balance_wallet_outlined,
          title: 'Your wallet',
          message: 'Available balance',
          balance: '0 KHR',
        );
      case _Tab.activity:
        return const _TabPlaceholder(
          icon: Icons.receipt_long_outlined,
          title: 'Your activity',
          message: 'Recent rides and orders will appear here.',
        );
      case _Tab.inbox:
        return const _TabPlaceholder(
          icon: Icons.chat_bubble_outline_rounded,
          title: 'Your inbox',
          message: 'You’re all caught up.',
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final darkHeader = _tab == _Tab.home && _atTop;
    final bottomMenuVisible = _tab != _Tab.home || _bottomMenuVisible;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value:
          (darkHeader ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark)
              .copyWith(
                statusBarColor: Colors.transparent,
                systemNavigationBarColor: bottomMenuVisible
                    ? Colors.white
                    : Colors.transparent,
                systemNavigationBarIconBrightness: Brightness.dark,
              ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Scaffold(
            extendBody: true,
            body: Builder(
              builder: (context) {
                final padding = MediaQuery.paddingOf(context);
                return Column(
                  children: [
                    ColoredBox(
                      color: darkHeader ? plum : paper,
                      child: SizedBox(
                        width: double.infinity,
                        height: padding.top,
                      ),
                    ),
                    Expanded(
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Offstage(
                            offstage: _tab != _Tab.home,
                            child: TickerMode(
                              enabled: _tab == _Tab.home,
                              child: _buildHome(padding.bottom),
                            ),
                          ),
                          if (_tab != _Tab.home)
                            Padding(
                              padding: EdgeInsets.only(bottom: padding.bottom),
                              child: _buildTab(),
                            ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
            bottomNavigationBar: ClipRect(
              child: AnimatedSlide(
                offset: bottomMenuVisible ? Offset.zero : const Offset(0, 1),
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                child: IgnorePointer(
                  ignoring: !bottomMenuVisible,
                  child: ExcludeFocus(
                    excluding: !bottomMenuVisible,
                    child: ExcludeSemantics(
                      excluding: !bottomMenuVisible,
                      child: _BottomBar(selected: _tab, onSelect: _selectTab),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.selected, required this.onSelect});

  final _Tab selected;
  final ValueChanged<_Tab> onSelect;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: line)),
        ),
        child: SafeArea(
          top: false,
          minimum: const EdgeInsets.fromLTRB(9, 4, 9, 4),
          child: Row(
            children: [
              for (final tab in _Tab.values)
                Expanded(
                  child: Semantics(
                    button: true,
                    selected: selected == tab,
                    child: InkWell(
                      onTap: () => onSelect(tab),
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              width: 48,
                              height: 28,
                              decoration: BoxDecoration(
                                color: selected == tab
                                    ? const Color(0xFFEDE4FC)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Badge(
                                  isLabelVisible: tab == _Tab.inbox,
                                  smallSize: 6,
                                  offset: const Offset(2, -1),
                                  backgroundColor: const Color(0xFFE08A59),
                                  child: Icon(
                                    selected == tab
                                        ? tab.selectedIcon
                                        : tab.icon,
                                    size: 21,
                                    color: selected == tab ? violet : muted,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              tab.label,
                              maxLines: 1,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: selected == tab
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: selected == tab ? violet : muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabPlaceholder extends StatelessWidget {
  const _TabPlaceholder({
    required this.icon,
    required this.title,
    required this.message,
    this.balance,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? balance;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 36, color: violet),
            const SizedBox(height: 12),
            Text(title, style: sectionTitle),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: muted),
            ),
            if (balance != null) Text(balance!, style: sectionTitle),
          ],
        ),
      ),
    );
  }
}

class _DiscoverySearch extends StatefulWidget {
  const _DiscoverySearch({required this.onOpen});

  final ValueChanged<Discovery> onOpen;

  @override
  State<_DiscoverySearch> createState() => _DiscoverySearchState();
}

class _DiscoverySearchState extends State<_DiscoverySearch> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final results = discoveries
        .where(
          (item) =>
              '${item.name} ${item.category}'.toLowerCase().contains(_query),
        )
        .toList();

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Search nearby', style: sectionTitle),
          const SizedBox(height: 12),
          TextField(
            autofocus: true,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Try coffee or groceries',
              prefixIcon: const Icon(Icons.search_rounded),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onChanged: (value) =>
                setState(() => _query = value.trim().toLowerCase()),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: results.isEmpty
                ? const Center(child: Text('No matches nearby.'))
                : ListView.builder(
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      final item = results[index];
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(item.name),
                        subtitle: Text(item.category),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () {
                          Navigator.pop(context);
                          widget.onOpen(item);
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
