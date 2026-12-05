import 'package:flutter/widgets.dart';

import '../../../capabilities/artwork/artwork_service.dart';
import '../../../core/capabilities/metadata_capability.dart';
import '../metadata_artwork.dart';

/// Shared profile identity, decoding and caching. Layouts own the surrounding
/// shape, size and fallback appearance.
class PersonPortrait extends StatelessWidget {
  const PersonPortrait({
    super.key,
    required this.service,
    required this.profile,
    required this.placeholder,
  });

  final ArtworkService service;
  final String? profile;
  final Widget placeholder;

  @override
  Widget build(BuildContext context) {
    final uri = profile == null ? null : Uri.tryParse(profile!);
    if (uri == null) return placeholder;
    return MetadataArtwork(
      service: service,
      artwork: ArtworkDescriptor(
        id: 'tmdb:profile:${uri.path.split('/').last}',
        type: 'profile',
        remote: uri,
      ),
      alignment: const Alignment(0, -.4),
      cacheWidth: 240,
      placeholder: placeholder,
    );
  }
}
