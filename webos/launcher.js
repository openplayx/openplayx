
// BEGIN GENERATED THEME RUNTIME
// Generated from theme/catalog.json. Run node tool/generate_themes.mjs; do not edit.
/* Shared browser theme engine. Catalog and entry points are generated. */
(function () {
  'use strict';
  var config = {"default":"dark","system":{"id":"system","label":"System","light":"light","dark":"dark"},"themes":{"dark":{"label":"Dark","brightness":"dark"},"light":{"label":"Light","brightness":"light"},"appletv":{"label":"Apple TV","brightness":"light"},"blueradiance":{"label":"Blue Radiance","brightness":"dark"},"purplehaze":{"label":"Purple Haze","brightness":"dark"},"wmc":{"label":"WMC","brightness":"dark"},"system":{"label":"System","brightness":"system"}}};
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

/* Player and TV launcher mount the same theme selector in their own shell. */
(function () {
  var select = document.createElement('select');
  select.id = 'opx-theme';
  select.setAttribute('data-theme-toggle', '');
  (document.querySelector('header') || document.querySelector('main')).appendChild(select);
  window.opxTheme.refresh();
})();
// END GENERATED THEME RUNTIME

'use strict';
(()=>{
// Shared launcher; the Tizen builder supplies data-platform="tizen".
function resizeCanvas(){document.documentElement.style.zoom=String(innerWidth/1280);}
resizeCanvas();window.addEventListener('resize',resizeCanvas);
const samsung=document.documentElement.dataset.platform==='tizen';
const storageKey=samsung?'opx.tizen.server':'opx.webos.server';
const zh=navigator.language.toLowerCase().indexOf('zh')===0;
const labels=zh?{help:'在电脑端打开 OpenPlayX → 设置 → Web 播放，开启服务并选择分享的媒体库。输入显示的局域网地址，然后使用配对码连接。',address:'电脑端服务地址',open:'连接媒体库',note:'需要 webOS 6.0 或更新版本。电脑端需保持运行。仅支持电视可直接解码的媒体格式。',exit:'退出',exitTitle:'退出 OpenPlayX？',cancel:'取消',error:'请输入电脑端显示的 HTTP 局域网 IPv4 地址，例如 http://192.168.1.10:8090。'}:{help:'On your computer, open OpenPlayX → Settings → Web playback. Enable the service and select library folders to share. Enter the LAN address shown there, then use its pairing code.',address:'Desktop service address',open:'Connect to library',note:'Requires webOS 6.0 or later. Keep the desktop app running. Only formats supported by your TV can play directly.',exit:'Exit',exitTitle:'Exit OpenPlayX?',cancel:'Cancel',error:'Enter the HTTP private IPv4 address shown in the desktop app, such as http://192.168.1.10:8090.'};
if(samsung){labels.note=zh?'需要 Tizen 6.5 或更新版本。电脑端需保持运行。仅支持电视可直接解码的媒体格式。':'Requires Tizen 6.5 or later. Keep the desktop app running. Only formats supported by your TV can play directly.';document.querySelector('h1 small').textContent='Samsung TV';}
const $=id=>document.getElementById(id);
document.documentElement.lang=zh?'zh':'en';
for(const pair of [['help','help'],['address-label','address'],['open','open'],['note','note'],['exit','exit'],['exit-title','exitTitle'],['cancel','cancel'],['confirm','exit']])$(pair[0]).textContent=labels[pair[1]];
let saved='';try{saved=localStorage.getItem(storageKey)||'';}catch{}
$('address').value=saved;
(saved?$('open'):$('address')).focus();
function parseAddress(value){
 const u=new URL(value.trim());
 const parts=u.hostname.split('.').map(Number);
 if(u.protocol!=='http:'||u.username||u.password||u.pathname!=='/'||u.search||u.hash||parts.length!==4||parts.some(n=>!Number.isInteger(n)||n<0||n>255)||!(parts[0]===10||parts[0]===172&&parts[1]>=16&&parts[1]<=31||parts[0]===192&&parts[1]===168))throw Error('address');
 return u.origin;
}
$('connect').addEventListener('submit',e=>{e.preventDefault();try{const address=parseAddress($('address').value);try{localStorage.setItem(storageKey,address);}catch{}location.replace(samsung?'player.html':address+'/?tv=1&theme='+encodeURIComponent($('opx-theme').value));}catch{$('message').textContent=labels.error;$('address').focus();}});
function dismiss(){$('exit-dialog').hidden=true;$('exit').focus();}
function showExit(){$('exit-dialog').hidden=false;$('cancel').focus();}
$('exit').onclick=showExit;$('cancel').onclick=dismiss;$('confirm').onclick=()=>{try{if(samsung&&window.tizen&&tizen.application){tizen.application.getCurrentApplication().exit();return;}}catch{}window.close();};
window.addEventListener('keydown',e=>{
 const key=e.key&&e.key!=='Unidentified'?e.key:({13:'Enter',37:'ArrowLeft',38:'ArrowUp',39:'ArrowRight',40:'ArrowDown'})[e.keyCode];
 if(e.keyCode===461||e.keyCode===10009||key==='Escape'){e.preventDefault();if(!e.repeat){if($('exit-dialog').hidden)showExit();else dismiss();}return;}
 const nodes=$('exit-dialog').hidden?[$('address'),$('open'),$('exit'),$('opx-theme')]:[$('cancel'),$('confirm')];
 if(document.activeElement.tagName==='SELECT'&&key!=='Tab')return;
 if(key==='Tab'||key==='ArrowUp'||key==='ArrowDown'||(document.activeElement.tagName!=='INPUT'&&(key==='ArrowLeft'||key==='ArrowRight'))){e.preventDefault();const direction=e.shiftKey||key==='ArrowUp'||key==='ArrowLeft'?-1:1;nodes[(nodes.indexOf(document.activeElement)+direction+nodes.length)%nodes.length].focus();}
 if(key==='Enter'&&document.activeElement.tagName==='BUTTON'&&e.repeat)e.preventDefault();
});
})();
