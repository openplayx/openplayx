/* Shared browser theme engine. Catalog and entry points are generated. */
(function () {
  'use strict';
  var config = /* THEME_CATALOG */ null;
  var root = document.documentElement;
  var mq = window.matchMedia('(prefers-color-scheme: dark)');
  var chosen = null, listeners = [], names = {};
  Object.keys(config.themes).forEach(function (id) { names[id] = config.themes[id].label; });
  function valid(id) { return Object.prototype.hasOwnProperty.call(names, id); }
  function pref() {
    if (chosen) return chosen;
    try { var q = new URLSearchParams(location.search).get('theme'); if (valid(q)) return q; } catch (_) {}
    try { var saved = localStorage.getItem('opx-theme'); if (valid(saved)) return saved; } catch (_) {}
    return config.default;
  }
  function snapshot() {
    var preference = pref();
    var resolved = preference === config.system.id ? config.system[mq.matches ? 'dark' : 'light'] : preference;
    return {preference: preference, resolved: resolved, brightness: config.themes[resolved].brightness};
  }
  function refresh() {
    var state = snapshot(), zh = /^zh/i.test(root.lang || '');
    document.querySelectorAll('[data-theme-toggle]').forEach(function (node) {
      var select = node;
      if (node.tagName !== 'SELECT') {
        select = document.createElement('select');
        select.className = node.className + ' opx-theme-select';
        select.setAttribute('data-theme-toggle', '');
        node.replaceWith(select);
      }
      var signature = state.preference + '|' + (root.lang || '');
      if (select.getAttribute('data-theme-state') !== signature) {
        select.textContent = '';
        Object.keys(names).forEach(function (id) {
          var option = document.createElement('option');
          option.value = id;
          option.textContent = id === config.system.id && zh ? (root.lang === 'zh-Hant' ? '跟隨系統' : '跟随系统') : names[id];
          select.appendChild(option);
        });
        select.setAttribute('data-theme-state', signature);
      }
      select.value = state.preference;
      var label = (zh ? '主题：' : 'Theme: ') + names[state.preference];
      select.setAttribute('aria-label', label);
      select.title = label;
    });
  }
  function apply() {
    var state = snapshot();
    root.classList.toggle('dark', state.brightness === 'dark');
    root.setAttribute('data-theme-preference', state.preference);
    root.setAttribute('data-opx-theme', state.resolved);
    refresh();
    listeners.slice().forEach(function (listener) { listener(state); });
  }
  function set(id) {
    chosen = valid(id) ? id : config.default;
    try { localStorage.setItem('opx-theme', chosen); } catch (_) {}
    apply();
  }
  window.opxTheme = {
    get: pref, set: set, snapshot: snapshot, refresh: refresh, themes: names,
    subscribe: function (listener) {
      listeners.push(listener); listener(snapshot());
      return function () { listeners = listeners.filter(function (item) { return item !== listener; }); };
    },
    cycle: function () { var ids = Object.keys(names); set(ids[(ids.indexOf(pref()) + 1) % ids.length]); }
  };
  document.addEventListener('change', function (event) {
    if (event.target.matches('[data-theme-toggle]')) set(event.target.value);
  });
  document.addEventListener('DOMContentLoaded', refresh);
  document.addEventListener('opx:langchange', refresh);
  window.addEventListener('storage', function (event) {
    if (event.key === 'opx-theme' || event.key === null) { chosen = null; apply(); }
  });
  if (mq.addEventListener) mq.addEventListener('change', apply);
  else if (mq.addListener) mq.addListener(apply);
  apply();
})();
