import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const canvasColor = Color(0xFFF4F1EA);
    const surfaceColor = Color(0xFFFFFCF7);
    const primaryText = Color(0xFF1E2430);
    const secondaryText = Color(0xFF67707D);
    const accentColor = Color(0xFF2E6A57);

    final theme = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: canvasColor,
      colorScheme: ColorScheme.fromSeed(
        seedColor: accentColor,
        brightness: Brightness.light,
        surface: surfaceColor,
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: primaryText,
        ),
        titleMedium: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: primaryText,
        ),
        bodyLarge: TextStyle(fontSize: 15, height: 1.5, color: secondaryText),
        bodyMedium: TextStyle(fontSize: 13, height: 1.4, color: secondaryText),
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: theme,
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF06080C), Color(0xFF101722), Color(0xFF1B2936)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 920),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.88),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: const Color(0xFFD8D1C6)),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x1A1B2430),
                        blurRadius: 40,
                        offset: Offset(0, 20),
                      ),
                    ],
                  ),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final isCompact = constraints.maxWidth < 720;

                      return Padding(
                        padding: EdgeInsets.all(isCompact ? 24 : 36),
                        child: isCompact
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _ProfileIntro(theme: theme, isCompact: true),
                                  const SizedBox(height: 28),
                                  const _DetailsPanel(),
                                ],
                              )
                            : Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 6,
                                    child: _ProfileIntro(
                                      theme: theme,
                                      isCompact: false,
                                    ),
                                  ),
                                  const SizedBox(width: 28),
                                  const Expanded(
                                    flex: 4,
                                    child: _DetailsPanel(),
                                  ),
                                ],
                              ),
                      );
                    },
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

class _ProfileIntro extends StatelessWidget {
  const _ProfileIntro({required this.theme, required this.isCompact});

  final ThemeData theme;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 16,
          runSpacing: 16,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: const Color(0xFFE3DDD1),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: const Color(0xFFD8D1C6)),
              ),
              clipBehavior: Clip.antiAlias,
              child: Image.asset(
                'assets/Profile.jpg',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                    child: Icon(
                      Icons.person_rounded,
                      size: 38,
                      color: Color(0xFF7C8694),
                    ),
                  );
                },
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0x142E6A57),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'Software Engineering Student',
                    style: TextStyle(
                      color: Color(0xFF2E6A57),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Muhammad Ismail Azim',
                  style: theme.textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Selangor, Malaysia',
                  style: TextStyle(fontSize: 15, color: Color(0xFF67707D)),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 28),
        const Text(
          'The best way to predict the future is to invent it.',
          style: TextStyle(fontSize: 17, height: 1.6, color: Color(0xFF36404D)),
        ),
        const SizedBox(height: 32),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: const Color(0xFFF7F4EE),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: const Color(0xFFE3DDD1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('About Me', style: theme.textTheme.titleMedium),
              const SizedBox(height: 14),
              const Text(
                'I am a passionate software engineering student with a strong interest in mobile app development and user experience design. I enjoy creating intuitive and visually appealing applications that solve real-world problems. With a solid foundation in programming languages such as Dart and Java, I am eager to contribute my skills to innovative projects and continue learning in the ever-evolving tech landscape.',
                style: TextStyle(
                  fontSize: 15,
                  height: 1.7,
                  color: Color(0xFF58616E),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: isCompact ? 0 : 20),
      ],
    );
  }
}

class _DetailsPanel extends StatelessWidget {
  const _DetailsPanel();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFFCFAF6),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2DBD0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Profile Details', style: theme.textTheme.titleMedium),
          const SizedBox(height: 20),
          const _DetailRow(
            icon: Icons.cake_outlined,
            label: 'Date of birth',
            value: '30 Jan 2004',
          ),
          const SizedBox(height: 18),
          const _ContactRow(),
          const SizedBox(height: 24),
          const _FavoriteMusicSection(),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0x142E6A57),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: const Color(0xFF2E6A57), size: 20),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF7C8694),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E2430),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0x142E6A57),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(
            Icons.contact_mail_outlined,
            color: Color(0xFF2E6A57),
            size: 20,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Contact',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF7C8694),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: const [
                  _ContactIcon(
                    icon: Icons.mail_outline_rounded,
                    label: 'Email',
                    value: 'Ismail.azim05@gmail.com',
                  ),
                  SizedBox(width: 10),
                  _ContactIcon(
                    icon: Icons.call_outlined,
                    label: 'Phone',
                    value: '+60 17-283 9015',
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'Hold to copy',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF7C8694),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FavoriteMusicSection extends StatelessWidget {
  const _FavoriteMusicSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Favorite Music',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xFF7C8694),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFE3DDD1)),
          ),
          child: const Column(
            children: [
              _SongTile(
                index: '01',
                title: 'Waste Of Time',
                artist: 'Oh Well',
                albumArtAsset: 'assets/albums/Well.jfif',
                youtubeUrl:
                    'https://music.youtube.com/watch?v=i7CK10XrpAo&si=VAlrkXxTlCglGLKN',
              ),
              Divider(height: 1, color: Color(0xFFF0EBE3)),
              _SongTile(
                index: '02',
                title: 'How Did They Know',
                artist: 'Kilu',
                albumArtAsset: 'assets/albums/Kilu.png',
                youtubeUrl:
                    'https://music.youtube.com/watch?v=Ofzr6Ol5T6M&si=SN45KdtgRAC82rRN',
              ),
              Divider(height: 1, color: Color(0xFFF0EBE3)),
              _SongTile(
                index: '03',
                title: 'Swim',
                artist: 'Chase Atlantic',
                albumArtAsset: 'assets/albums/Chase.jfif',
                youtubeUrl:
                    'https://music.youtube.com/watch?v=ykP640XEjSQ&si=zPGE0cThyZNk5_Bk',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SongTile extends StatelessWidget {
  const _SongTile({
    required this.index,
    required this.title,
    required this.artist,
    required this.albumArtAsset,
    required this.youtubeUrl,
  });

  final String index;
  final String title;
  final String artist;
  final String albumArtAsset;
  final String youtubeUrl;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _openSong(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  albumArtAsset,
                  width: 48,
                  height: 48,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 48,
                      height: 48,
                      color: const Color(0x142E6A57),
                      alignment: Alignment.center,
                      child: Text(
                        index,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF2E6A57),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1E2430),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      artist,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF7C8694),
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.open_in_new_rounded,
                size: 18,
                color: Color(0xFF2E6A57),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openSong(BuildContext context) async {
    final uri = Uri.parse(youtubeUrl);
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);

    if (!context.mounted || opened) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Could not open YouTube link.')),
    );
  }
}

class _ContactIcon extends StatelessWidget {
  const _ContactIcon({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Text(label),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onLongPress: () => _copyValue(context),
                  child: Text(
                    value,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1E2430),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Hold to copy',
                  style: TextStyle(fontSize: 12, color: Color(0xFF7C8694)),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Close'),
              ),
            ],
          ),
        ),
        onLongPress: () => _copyValue(context),
        child: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFE3DDD1)),
          ),
          child: Icon(icon, color: const Color(0xFF2E6A57), size: 20),
        ),
      ),
    );
  }

  Future<void> _copyValue(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: value));

    if (!context.mounted) {
      return;
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('$label copied to clipboard')));
  }
}
