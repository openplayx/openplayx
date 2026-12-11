import 'dart:io';
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/capabilities/metadata_capability.dart';
import '../../core/capabilities/source_capability.dart';
import '../../capabilities/artwork/artwork_service.dart';
import '../shared/foundations/icons/app_icons.dart';

class MetadataArtwork extends StatefulWidget {
  const MetadataArtwork({
    super.key,
    required this.service,
    required this.artwork,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.cacheWidth = 600,
    this.placeholder,
    this.fadeIn = false,
  });
  final ArtworkService service;
  final ArtworkDescriptor artwork;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Alignment alignment;

  /// Maximum decode width in physical pixels, reduced to the display size.
  /// Null explicitly requests full resolution.
  final int? cacheWidth;

  /// Shown while loading and on failure; defaults to a movie icon.
  final Widget? placeholder;

  /// Cross-fades the image in once decoded instead of popping in.
  final bool fadeIn;
  @override
  State<MetadataArtwork> createState() => _MetadataArtworkState();
}

class _MetadataArtworkState extends State<MetadataArtwork> {
  late Future<File> _file;
  late ArtworkLoad _load;
  late String _cacheKey;
  File? _cachedFile;
  Timer? _retry;
  @override
  void initState() {
    super.initState();
    _cacheKey = widget.service.cacheKey(widget.artwork);
    _request();
  }

  @override
  void didUpdateWidget(covariant MetadataArtwork oldWidget) {
    super.didUpdateWidget(oldWidget);
    final nextKey = widget.service.cacheKey(widget.artwork);
    if (nextKey != _cacheKey || oldWidget.service != widget.service) {
      _cacheKey = nextKey;
      _load.release();
      _request();
    }
  }

  void _request() {
    _retry?.cancel();
    // Shelves are rebuilt as they scroll into view. A completed Future still
    // waits a frame in FutureBuilder, so seed it from disk to avoid flashing
    // the movie placeholder over artwork that is already cached.
    _cachedFile = widget.service.cachedFile(widget.artwork);
    final load = widget.service.acquire(widget.artwork);
    _load = load;
    _file = load.file;
    unawaited(
      _file.then<void>(
        (_) {},
        onError: (Object error, StackTrace _) {
          if (error is PluginException &&
              error.code == 'busy' &&
              mounted &&
              identical(_load, load)) {
            _retry = Timer(const Duration(milliseconds: 250), () {
              if (!mounted) return;
              _load.release();
              setState(_request);
            });
          }
        },
      ),
    );
  }

  Widget get _placeholder =>
      widget.placeholder ??
      SizedBox(
        width: widget.width,
        height: widget.height,
        child: Center(child: Icon(AppIcons.movie, size: 40)),
      );
  @override
  void dispose() {
    _retry?.cancel();
    _load.release();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final maximum = widget.cacheWidth;
      final logicalWidth = widget.width != null
          ? (constraints.hasBoundedWidth
                ? math.min(widget.width!, constraints.maxWidth)
                : widget.width)
          : (constraints.hasBoundedWidth ? constraints.maxWidth : null);
      final target = maximum == null || logicalWidth == null
          ? maximum
          : math.min(
              maximum,
              math.max(
                1,
                (logicalWidth * MediaQuery.devicePixelRatioOf(context) / 64)
                        .ceil() *
                    64,
              ),
            );
      return FutureBuilder<File>(
        // A different request must not inherit the previous artwork's data.
        key: ObjectKey(_file),
        future: _file,
        initialData: _cachedFile,
        builder: (_, snapshot) => snapshot.hasData
            ? Image.file(
                snapshot.data!,
                width: widget.width,
                height: widget.height,
                fit: widget.fit,
                alignment: widget.alignment,
                cacheWidth: target,
                errorBuilder: (_, _, _) => _placeholder,
                frameBuilder: widget.fadeIn
                    ? (_, child, frame, sync) => sync
                          ? child
                          : AnimatedOpacity(
                              opacity: frame == null ? 0 : 1,
                              duration: const Duration(milliseconds: 250),
                              child: child,
                            )
                    : null,
              )
            : _placeholder,
      );
    },
  );
}
