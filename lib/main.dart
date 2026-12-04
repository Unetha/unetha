import 'dart:ui';

import 'package:flutter/material.dart';

void main() => runApp(const GlassApp());

class GlassApp extends StatelessWidget {
  const GlassApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.transparent,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB7D9FF),
          brightness: Brightness.dark,
        ),
      ),
      home: const GlassHomePage(),
    );
  }
}

class GlassHomePage extends StatefulWidget {
  const GlassHomePage({super.key});

  @override
  State<GlassHomePage> createState() => _GlassHomePageState();
}

class _GlassHomePageState extends State<GlassHomePage> {
  int _selectedTab = 0;
  bool _focusMode = false;

  static const _apps = <_AppItem>[
    _AppItem('Photos', Icons.photo_rounded, Color(0xFFFFB7C5)),
    _AppItem('Camera', Icons.camera_alt_rounded, Color(0xFFB7D8FF)),
    _AppItem('Music', Icons.music_note_rounded, Color(0xFFD5B8FF)),
    _AppItem('Weather', Icons.wb_sunny_rounded, Color(0xFFFFD49A)),
    _AppItem('Notes', Icons.edit_note_rounded, Color(0xFFFFE5A8)),
    _AppItem('Settings', Icons.tune_rounded, Color(0xFFBDE9D2)),
    _AppItem('Files', Icons.folder_rounded, Color(0xFFB7D8FF)),
    _AppItem('Clock', Icons.access_time_rounded, Color(0xFFE0D4FF)),
  ];

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final time = TimeOfDay.fromDateTime(now).format(context);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const _Wallpaper(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 14, 22, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _GlassPill(
                        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
                        child: Row(
                          children: [
                            const Icon(Icons.wifi_rounded, size: 15),
                            const SizedBox(width: 7),
                            const Icon(Icons.battery_5_bar_rounded, size: 17),
                            const SizedBox(width: 6),
                            Text(time, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                      _GlassButton(
                        icon: _focusMode ? Icons.nightlight_round : Icons.brightness_5_rounded,
                        onTap: () => setState(() => _focusMode = !_focusMode),
                        tooltip: 'Toggle focus mood',
                      ),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    _selectedTab == 0 ? 'Good evening' : _tabTitle(_selectedTab),
                    style: const TextStyle(fontSize: 32, height: 1.1, fontWeight: FontWeight.w300, letterSpacing: -1.1),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    _selectedTab == 0 ? 'A little space, beautifully yours.' : 'Your glass space',
                    style: TextStyle(color: Colors.white.withValues(alpha: .72), fontSize: 13),
                  ),
                  const SizedBox(height: 24),
                  _GlassPill(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Row(
                      children: [
                        Icon(Icons.search_rounded, color: Colors.white.withValues(alpha: .8)),
                        const SizedBox(width: 10),
                        Text('Search', style: TextStyle(color: Colors.white.withValues(alpha: .78), fontSize: 14)),
                        const Spacer(),
                        Icon(Icons.mic_none_rounded, color: Colors.white.withValues(alpha: .8), size: 19),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),
                  const Text('Favourites', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: .2)),
                  const SizedBox(height: 15),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _apps.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      mainAxisSpacing: 18,
                      crossAxisSpacing: 12,
                      childAspectRatio: .78,
                    ),
                    itemBuilder: (context, index) {
                      final app = _apps[index];
                      return _AppTile(
                        item: app,
                        onTap: () => ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(SnackBar(
                            content: Text('${app.label} selected'),
                            duration: const Duration(milliseconds: 900),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: const Color(0xDD20242D),
                          )),
                      );
                    },
                  ),
                  const Spacer(),
                  _Dock(
                    selected: _selectedTab,
                    onSelect: (index) => setState(() => _selectedTab = index),
                  ),
                ],
              ),
            ),
          ),
          if (_focusMode)
            Positioned(
              left: 0, right: 0, bottom: 104,
              child: Center(
                child: _GlassPill(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  child: const Text('Focus mood on', style: TextStyle(fontSize: 11)),
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _tabTitle(int index) => const ['Home', 'Discover', 'Widgets', 'Profile'][index];
}

class _Wallpaper extends StatelessWidget {
  const _Wallpaper();

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF18283C), Color(0xFF46566D), Color(0xFF1A1D2B)],
              stops: [0, .48, 1],
            ),
          ),
        ),
        Positioned(top: -100, left: -75, child: _GlowOrb(size: 300, color: const Color(0xFF85BFFF).withValues(alpha: .38))),
        Positioned(top: 230, right: -115, child: _GlowOrb(size: 300, color: const Color(0xFFC6A5FF).withValues(alpha: .28))),
        Positioned(bottom: -170, left: 15, child: _GlowOrb(size: 360, color: const Color(0xFF6ED6D0).withValues(alpha: .2))),
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 34, sigmaY: 34),
          child: Container(color: Colors.black.withValues(alpha: .08)),
        ),
      ],
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.size, required this.color});
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(shape: BoxShape.circle, color: color),
  );
}

class _GlassPill extends StatelessWidget {
  const _GlassPill({required this.child, this.padding = const EdgeInsets.all(12)});
  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(28),
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .12),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: Colors.white.withValues(alpha: .25), width: 1),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.white.withValues(alpha: .17), Colors.white.withValues(alpha: .045)],
          ),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .12), blurRadius: 24, offset: const Offset(0, 12))],
        ),
        child: child,
      ),
    ),
  );
}

class _GlassButton extends StatelessWidget {
  const _GlassButton({required this.icon, required this.onTap, required this.tooltip});
  final IconData icon;
  final VoidCallback onTap;
  final String tooltip;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: tooltip,
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: _GlassPill(
          padding: const EdgeInsets.all(12),
          child: Icon(icon, size: 19),
        ),
      ),
    ),
  );
}

class _AppItem {
  const _AppItem(this.label, this.icon, this.tint);
  final String label;
  final IconData icon;
  final Color tint;
}

class _AppTile extends StatelessWidget {
  const _AppTile({required this.item, required this.onTap});
  final _AppItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Expanded(
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(23),
            onTap: onTap,
            child: _GlassPill(
              padding: const EdgeInsets.all(10),
              child: Center(
                child: Icon(item.icon, size: 27, color: item.tint),
              ),
            ),
          ),
        ),
      ),
      const SizedBox(height: 7),
      Text(item.label, maxLines: 1, overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w500)),
    ],
  );
}

class _Dock extends StatelessWidget {
  const _Dock({required this.selected, required this.onSelect});
  final int selected;
  final ValueChanged<int> onSelect;
  static const _icons = [Icons.apps_rounded, Icons.explore_rounded, Icons.widgets_rounded, Icons.person_rounded];

  @override
  Widget build(BuildContext context) => _GlassPill(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: List.generate(_icons.length, (index) {
        final active = selected == index;
        return GestureDetector(
          onTap: () => onSelect(index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 10),
            decoration: BoxDecoration(
              color: active ? Colors.white.withValues(alpha: .2) : Colors.transparent,
              borderRadius: BorderRadius.circular(18),
              border: active ? Border.all(color: Colors.white.withValues(alpha: .18)) : null,
            ),
            child: Icon(_icons[index], size: 21, color: Colors.white.withValues(alpha: active ? 1 : .7)),
          ),
        );
      }),
    ),
  );
}
