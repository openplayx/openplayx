/* Player and TV launcher mount the same theme selector in their own shell. */
(function () {
  var select = document.createElement('select');
  select.id = 'opx-theme';
  select.setAttribute('data-theme-toggle', '');
  (document.querySelector('header') || document.querySelector('main')).appendChild(select);
  window.opxTheme.refresh();
})();
