import 'package:material_ui/material_ui.dart';

import 'home_content.dart';

const sectionTitle = TextStyle(
  fontSize: 22,
  fontWeight: FontWeight.w800,
  letterSpacing: -0.65,
  height: 1.15,
);

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.location,
    required this.onLocation,
    required this.onSearch,
    required this.onScan,
    required this.onRewards,
  });

  final String location;
  final VoidCallback onLocation;
  final VoidCallback onSearch;
  final VoidCallback onScan;
  final VoidCallback onRewards;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: plum,
      child: Ink(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [plum, Color(0xFF20152F)],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(13, 9, 13, 13),
          child: Row(
            children: [
              _HeaderAction(
                icon: Icons.qr_code_scanner_rounded,
                label: 'Scan a code',
                color: const Color(0xFF533C6B),
                onTap: onScan,
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Material(
                  color: const Color(0xFFFAF6FD),
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    key: const ValueKey('home-search'),
                    onTap: onSearch,
                    borderRadius: BorderRadius.circular(12),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.search_rounded, size: 20, color: violet),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Search food or places',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 14, color: muted),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 9),
              _HeaderAction(
                icon: Icons.star_rounded,
                label: 'Morrow Rewards',
                color: const Color(0xFFFFD178),
                foreground: plum,
                onTap: onRewards,
              ),
              const SizedBox(width: 5),
              _HeaderAction(
                icon: Icons.person_rounded,
                label: 'Change area · $location',
                color: const Color(0xFFBBE9DB),
                foreground: const Color(0xFF214F4C),
                onTap: onLocation,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderAction extends StatelessWidget {
  const _HeaderAction({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.color,
    this.foreground = Colors.white,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: label,
      child: InkResponse(
        onTap: onTap,
        radius: 22,
        child: SizedBox.square(
          dimension: 44,
          child: Center(
            child: Ink(
              width: 39,
              height: 39,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withValues(alpha: 0.17)),
              ),
              child: Icon(icon, color: foreground, size: 22),
            ),
          ),
        ),
      ),
    );
  }
}

class ServiceGrid extends StatefulWidget {
  const ServiceGrid({super.key, required this.onOpen});

  final ValueChanged<Service> onOpen;

  @override
  State<ServiceGrid> createState() => _ServiceGridState();
}

const _serviceArtworkSize = 46.0;
const _serviceLabelGap = 5.0;
const _serviceButtonPadding = EdgeInsets.symmetric(horizontal: 3, vertical: 2);
const _serviceLabelStyle = TextStyle(
  fontSize: 12,
  fontWeight: FontWeight.w600,
  height: 1.15,
);

class _ServiceGridState extends State<ServiceGrid> {
  final _pages = PageController();
  int _page = 0;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 13, bottom: 4),
      child: LayoutBuilder(
        builder: (context, constraints) {
          const columns = 4;
          const rows = 2;
          const rowGap = 10.0;
          const pageInset = EdgeInsets.symmetric(horizontal: 14);
          final textSize = MediaQuery.textScalerOf(context)
              .scale(_serviceLabelStyle.fontSize!);
          final maxLines = textSize > 14 || constraints.maxWidth < 320 ? 2 : 1;
          final rowHeight =
              _serviceArtworkSize +
              _serviceLabelGap +
              textSize * _serviceLabelStyle.height! * maxLines +
              _serviceButtonPadding.vertical +
              2;

          return Column(
            children: [
              SizedBox(
                height: rowHeight * rows + rowGap,
                child: PageView.builder(
                  key: const ValueKey('services-carousel'),
                  controller: _pages,
                  onPageChanged: (page) => setState(() => _page = page),
                  itemCount: servicePages.length,
                  itemBuilder: (context, page) {
                    final services = servicePages[page];
                    return Padding(
                      padding: pageInset,
                      child: Column(
                        spacing: rowGap,
                        children: [
                          for (var row = 0; row < rows; row++)
                            SizedBox(
                              height: rowHeight,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  for (
                                    var column = 0;
                                    column < columns;
                                    column++
                                  )
                                    Expanded(
                                      child:
                                          row * columns + column <
                                              services.length
                                          ? _ServiceButton(
                                              service:
                                                  services[row * columns +
                                                      column],
                                              maxLines: maxLines,
                                              onOpen: widget.onOpen,
                                            )
                                          : const SizedBox.shrink(),
                                    ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              _PageDots(
                count: servicePages.length,
                selected: _page,
                controller: _pages,
                label: 'Services page',
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ServiceButton extends StatelessWidget {
  const _ServiceButton({
    required this.service,
    required this.maxLines,
    required this.onOpen,
  });

  final Service service;
  final int maxLines;
  final ValueChanged<Service> onOpen;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onOpen(service),
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: _serviceButtonPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ServiceIcon(service: service),
            const SizedBox(height: _serviceLabelGap),
            Flexible(
              child: Text(
                service.name,
                maxLines: maxLines,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: _serviceLabelStyle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ServiceIcon extends StatelessWidget {
  const ServiceIcon({super.key, required this.service});

  final Service service;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/services/${service.artwork}.webp',
      width: _serviceArtworkSize,
      height: _serviceArtworkSize,
      fit: BoxFit.contain,
      excludeFromSemantics: true,
    );
  }
}

class PaymentShortcut extends StatelessWidget {
  const PaymentShortcut({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
      side: const BorderSide(color: line),
    );
    return Material(
      color: Colors.white,
      shape: shape,
      child: InkWell(
        onTap: onTap,
        customBorder: shape,
        child: const Padding(
          padding: EdgeInsets.fromLTRB(13, 9, 10, 9),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('View', style: TextStyle(fontSize: 12, color: muted)),
                  SizedBox(height: 1),
                  Text(
                    'ABA Pay',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                  ),
                ],
              ),
              SizedBox(width: 13),
              DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF7951AE), plum],
                  ),
                ),
                child: SizedBox.square(
                  dimension: 29,
                  child: Icon(
                    Icons.bolt_rounded,
                    color: Color(0xFFE6F4B1),
                    size: 19,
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

class PromotionCarousel extends StatefulWidget {
  const PromotionCarousel({super.key, required this.onOpen});

  final ValueChanged<Promotion> onOpen;

  @override
  State<PromotionCarousel> createState() => _PromotionCarouselState();
}

class _PromotionCarouselState extends State<PromotionCarousel> {
  final _pages = PageController(viewportFraction: 0.90);

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textScale = MediaQuery.textScalerOf(context).scale(24) / 24;

    return SizedBox(
      height: 245 + (textScale - 1).clamp(0, 2) * 108,
      child: PageView.builder(
        key: const ValueKey('promotion-carousel'),
        controller: _pages,
        allowImplicitScrolling: true,
        itemCount: promotions.length,
        itemBuilder: (context, index) {
          final promotion = promotions[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  child: InkWell(
                    onTap: () => widget.onOpen(promotion),
                    borderRadius: BorderRadius.circular(10),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 11),
                      child: Row(
                        children: [
                          Flexible(
                            child: Text(promotion.section, style: sectionTitle),
                          ),
                          const SizedBox(width: 6),
                          const Icon(
                            Icons.chevron_right_rounded,
                            size: 20,
                            color: violet,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: _PromotionCard(
                    promotion: promotion,
                    onOpen: widget.onOpen,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 9),
                  child: Text(
                    promotion.caption,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13, color: muted),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _PromotionCard extends StatelessWidget {
  const _PromotionCard({required this.promotion, required this.onOpen});

  final Promotion promotion;
  final ValueChanged<Promotion> onOpen;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: promotion.color,
      borderRadius: BorderRadius.circular(21),
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, constraints) => Stack(
          fit: StackFit.expand,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: SizedBox(
                width: constraints.maxWidth * 0.61,
                height: double.infinity,
                child: LocalPhoto(promotion.image),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    promotion.color,
                    promotion.color,
                    promotion.color.withValues(alpha: 0.62),
                    promotion.color.withValues(alpha: 0),
                  ],
                  stops: const [0, 0.37, 0.54, 0.83],
                ),
              ),
            ),
            InkWell(
              onTap: () => onOpen(promotion),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(15, 10, 8, 10),
                  child: SizedBox(
                    width: constraints.maxWidth * 0.63,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          promotion.category,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Color(0xFFE6F4B1),
                            fontSize: 9,
                            letterSpacing: 1.15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Flexible(
                          child: Text(
                            promotion.title,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              height: 1.03,
                              letterSpacing: -0.75,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        const SizedBox(height: 9),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(9, 5, 7, 5),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Flexible(
                                  child: Text(
                                    promotion.action,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: plum,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(
                                  Icons.arrow_outward_rounded,
                                  color: plum,
                                  size: 12,
                                ),
                              ],
                            ),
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
    );
  }
}

class _PageDots extends StatelessWidget {
  const _PageDots({
    required this.count,
    required this.selected,
    required this.controller,
    required this.label,
  });

  final int count;
  final int selected;
  final PageController controller;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var index = 0; index < count; index++)
          Semantics(
            button: true,
            selected: index == selected,
            label: '$label ${index + 1} of $count',
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => controller.animateToPage(
                index,
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOutCubic,
              ),
              child: SizedBox(
                width: 23,
                height: 22,
                child: Center(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: selected == index ? 17 : 5,
                    height: 5,
                    decoration: BoxDecoration(
                      color: selected == index
                          ? violet
                          : const Color(0xFFDCD1E4),
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class DiscoveryGrid extends StatelessWidget {
  const DiscoveryGrid({super.key, required this.onOpen});

  final ValueChanged<Discovery> onOpen;

  @override
  Widget build(BuildContext context) {
    return SliverCrossAxisGroup(
      slivers: [
        for (var column = 0; column < 2; column++)
          SliverPadding(
            padding: EdgeInsets.only(
              left: column == 0 ? 0 : 5,
              right: column == 0 ? 5 : 0,
            ),
            sliver: SliverList.builder(
              addSemanticIndexes: false,
              itemCount: (discoveries.length + 1 - column) ~/ 2,
              itemBuilder: (context, index) {
                final itemIndex = index * 2 + column;
                return IndexedSemantics(
                  index: itemIndex,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _DiscoveryCard(
                      discovery: discoveries[itemIndex],
                      onOpen: onOpen,
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}

class _DiscoveryCard extends StatelessWidget {
  const _DiscoveryCard({required this.discovery, required this.onOpen});

  final Discovery discovery;
  final ValueChanged<Discovery> onOpen;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(17),
        side: const BorderSide(color: line),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => onOpen(discovery),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: discovery.imageHeight,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  LocalPhoto(discovery.image),
                  Positioned(
                    left: 9,
                    bottom: 9,
                    right: 9,
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: const Color(0xFFF4D8A2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 5,
                          ),
                          child: Text(
                            discovery.offer,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: plum,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    discovery.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    discovery.category,
                    style: const TextStyle(fontSize: 11, color: muted),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 6,
                    children: [
                      Icon(
                        Icons.star_rounded,
                        color: Colors.amber.shade800,
                        size: 15,
                        semanticLabel: 'Rating',
                      ),
                      Text(
                        discovery.rating,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        discovery.distance,
                        style: const TextStyle(fontSize: 11, color: muted),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LocalPhoto extends StatelessWidget {
  const LocalPhoto(this.name, {super.key});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/home/$name.webp',
      fit: BoxFit.cover,
      excludeFromSemantics: true,
    );
  }
}
