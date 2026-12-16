import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../data/sources/source_config.dart';
import '../../shared/foundations/icons/app_icons.dart';

/// A recognisable mark for each kind of source, so connections can be told
/// apart at a glance: service brand marks and a distinct
/// coloured symbol for each file protocol.
class SourceKindIcon extends StatelessWidget {
  const SourceKindIcon(this.kind, {super.key, this.size = 36});
  final SourceKind kind;
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final inner = size * 0.58;
    Widget glyph(IconData icon, Color darkColor, Color lightColor) =>
        Icon(icon, size: inner, color: dark ? darkColor : lightColor);
    final Widget mark = switch (kind) {
      SourceKind.plex => SvgPicture.asset(
        'assets/branding/plex.svg',
        width: inner,
        height: inner,
      ),
      SourceKind.jellyfin => SvgPicture.asset(
        'assets/branding/jellyfin.svg',
        width: inner,
        height: inner,
      ),
      SourceKind.emby => SvgPicture.asset(
        'assets/branding/emby.svg',
        width: inner,
        height: inner,
      ),
      SourceKind.smb => glyph(
        AppIcons.server,
        const Color(0xFF2F80ED),
        const Color(0xFF1D4ED8),
      ),
      SourceKind.local => glyph(
        AppIcons.folder,
        const Color(0xFFF59E0B),
        const Color(0xFFB45309),
      ),
      SourceKind.webdav => glyph(
        LucideIcons.globe,
        const Color(0xFF0EA5E9),
        const Color(0xFF0369A1),
      ),
      SourceKind.onedrive => SvgPicture.asset(
        'assets/branding/onedrive.svg',
        width: inner,
        height: inner,
      ),
      SourceKind.dropbox => SvgPicture.asset(
        'assets/branding/dropbox.svg',
        width: inner,
        height: inner,
      ),
      SourceKind.googledrive => SvgPicture.asset(
        'assets/branding/googledrive.svg',
        width: inner,
        height: inner,
      ),
      SourceKind.ftp => glyph(
        LucideIcons.hardDrive,
        const Color(0xFF8B5CF6),
        const Color(0xFF6D28D9),
      ),
      SourceKind.sftp => glyph(
        LucideIcons.terminal,
        const Color(0xFF10B981),
        const Color(0xFF047857),
      ),
      SourceKind.s3 => glyph(
        LucideIcons.database,
        const Color(0xFFF97316),
        const Color(0xFFC2410C),
      ),
      SourceKind.dlna => glyph(
        LucideIcons.cast,
        const Color(0xFFEC4899),
        const Color(0xFFBE185D),
      ),
    };
    final isLightPlex = !dark && kind == SourceKind.plex;
    return Semantics(
      label: kind.label,
      image: true,
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isLightPlex
              ? const Color(0xFF1F2328)
              : theme.colorScheme.muted,
          borderRadius: BorderRadius.circular(size * 0.25),
          border: !dark ? Border.all(color: theme.colorScheme.border) : null,
        ),
        child: mark,
      ),
    );
  }
}

/// Recognizable TMDB brand badge with crisp contrast in both light and dark
/// themes.
class TmdbBrandIcon extends StatelessWidget {
  const TmdbBrandIcon({super.key, this.size = 32});
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final dark = theme.brightness == Brightness.dark;
    return Semantics(
      label: 'TMDB',
      image: true,
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFF0D253F),
          borderRadius: BorderRadius.circular(size * 0.25),
          border: dark
              ? Border.all(
                  color: const Color(0xFF90CEA1).withValues(alpha: 0.35),
                )
              : null,
        ),
        child: ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) => const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF01B4E4), Color(0xFF90CEA1)],
          ).createShader(bounds),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: size * 0.1),
              child: Text(
                'TMDB',
                maxLines: 1,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: size * 0.3,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.4,
                  height: 1,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
