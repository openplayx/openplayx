// The shared LAN player assets are also packaged by the TV APPs. Enable the
// APP theme only for those runtimes; ordinary browser playback stays unchanged.
(function () {
  var platform = document.documentElement.getAttribute('data-platform');
  var installedTv = window.opxTvClient || platform === 'webos' || platform === 'tizen' || /Web0S|webOS|NetCast|Tizen/i.test(navigator.userAgent);
  if (!installedTv) return;
  /* THEME_RUNTIME */
})();
