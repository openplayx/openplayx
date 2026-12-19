// Self-contained, same-origin assets. No CDN, source credentials or inline
// scripts: the HTTP boundary applies a restrictive Content Security Policy.
const webPlaybackHtml = r'''<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><meta name="color-scheme" content="light dark"><title>OpenPlayX</title><link rel="stylesheet" href="/app.css"><script src="/app.js" defer></script></head>
<body><header><a href="/" class="brand"><span class="logo">▶</span>OpenPlayX</a><span class="tag" data-i="lan"></span><button id="logout" hidden data-i="disconnect"></button></header>
<main><section id="pair"><div class="eyebrow" data-i="webPlayer"></div><h1 data-i="pairTitle"></h1><p data-i="pairHelp"></p><form id="pair-form"><label for="device" data-i="device"></label><input id="device" maxlength="80" required autocomplete="off"><label for="code" data-i="code"></label><input id="code" inputmode="numeric" pattern="[0-9]{6}" maxlength="6" required autocomplete="one-time-code"><button class="primary" type="submit" data-i="connect"></button></form></section>
<div id="library" hidden><div class="heading"><div><h1 data-i="library"></h1><p data-i="directHelp"></p></div><form id="search-form"><label class="sr" for="search" data-i="search"></label><input id="search" maxlength="200"><button data-i="search"></button></form></div>
<section id="player" hidden><div class="player-heading"><h2 id="playing-title"></h2><button id="close-player" data-i="close"></button></div><video id="video" controls playsinline preload="metadata"></video><div class="player-foot"><span data-i="direct"></span><span id="play-status" role="status"></span></div></section>
<p id="empty" hidden data-i="empty"></p><div id="grid"></div><button id="more" hidden data-i="more"></button></div>
<p id="message" role="status" aria-live="polite"></p></main><footer data-i="keepOpen"></footer></body></html>''';

const webPlaybackCss = r'''
:root{--bg:#13151b;--panel:#1d2028;--text:#eceef4;--muted:#a6aebf;--line:#343a48;--accent:#b5a5ff;--onaccent:#19152d;--soft:#302943} @supports(color:light-dark(white,black)){:root{color-scheme:light dark;--bg:light-dark(#f7f8fb,#13151b);--panel:light-dark(#fff,#1d2028);--text:light-dark(#232b3a,#eceef4);--muted:light-dark(#697386,#a6aebf);--line:light-dark(#e3e6ef,#343a48);--accent:light-dark(#6652d8,#b5a5ff);--onaccent:light-dark(#fff,#19152d);--soft:light-dark(#edeafb,#302943)}}*{box-sizing:border-box}body{margin:0;font:14px/1.6 system-ui,-apple-system,"PingFang SC",sans-serif;color:var(--text);background:var(--bg)}[hidden]{display:none!important}header{display:flex;gap:20px;align-items:center;background:var(--panel);border-bottom:1px solid var(--line);padding:20px max(24px,calc((100vw - 1100px)/2))}.brand{display:flex;gap:10px;align-items:center;color:inherit;text-decoration:none;font-size:20px;font-weight:600;letter-spacing:-.6px}.logo{background:var(--accent);color:var(--onaccent);border-radius:10px;padding:0 9px;font-size:19px}.tag{font-size:11px;border:1px solid var(--line);border-radius:30px;padding:3px 10px;color:var(--muted)}#logout{margin-inline-start:auto}main{max-width:1100px;margin:auto;padding:40px 24px}h1{font-size:30px;letter-spacing:-1px;font-weight:600;margin:6px 0 10px}h2{font-size:18px;font-weight:500;margin:0}p{color:var(--muted);margin:0 0 20px}.eyebrow{font-size:10px;letter-spacing:2px;color:var(--muted)}button,input{font:inherit}button{border:1px solid var(--line);background:var(--panel);color:var(--text);padding:9px 15px;border-radius:8px;cursor:pointer;min-height:42px}button:hover{border-color:var(--accent)}button:disabled{opacity:.5;cursor:wait}button.primary{background:var(--accent);color:var(--onaccent);border-color:var(--accent)}input{background:var(--panel);border:1px solid var(--line);color:var(--text);border-radius:8px;padding:11px 13px;min-width:0;width:100%}input:focus-visible,button:focus-visible,a:focus-visible{outline:2px solid var(--accent);outline-offset:3px}#pair{max-width:400px;margin:50px auto}#pair-form{display:grid;gap:9px}#pair-form label{margin-top:10px}#pair-form button{margin-top:15px}#code{letter-spacing:8px;font-size:22px}.heading{display:flex;justify-content:space-between;gap:20px;align-items:center;flex-wrap:wrap;margin-bottom:24px}#search-form{display:flex;gap:8px;max-width:100%}#search{max-width:210px}#grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(190px,1fr));gap:22px}.media{border:0;text-align:start;background:none;padding:0;min-width:0;color:var(--text)}.cover{height:160px;background:var(--soft);border-radius:11px;padding:20px;display:flex;flex-direction:column;justify-content:space-between;overflow:hidden;position:relative}.cover::after{content:'';position:absolute;inset-inline-end:-40px;bottom:-70px;width:180px;height:220px;background:var(--accent);opacity:.1;transform:rotate(30deg);border-radius:45px}.cover-mark{font-size:32px;color:var(--accent)}.format{font-size:10px;letter-spacing:2px;color:var(--muted)}.media strong{display:block;font-size:14px;font-weight:500;margin:10px 0 3px;overflow-wrap:anywhere}.file{font-size:11px;color:var(--muted);display:block;overflow-wrap:anywhere}.resume{display:block;font-size:11px;margin-top:6px;color:var(--accent)}#more{display:block;margin:28px auto}#player{background:var(--panel);border:1px solid var(--line);border-radius:12px;padding:16px;margin:0 0 30px}.player-heading,.player-foot{display:flex;justify-content:space-between;align-items:center;gap:15px}.player-heading{margin-bottom:14px}video{width:100%;max-height:65vh;background:#000;display:block;border-radius:6px}.player-foot{font-size:11px;color:var(--muted);margin-top:12px;flex-wrap:wrap}#message{margin-top:22px;color:var(--accent)}footer{text-align:center;color:var(--muted);font-size:11px;margin:30px 20px}.sr{position:absolute;width:1px;height:1px;overflow:hidden;clip-path:inset(50%)}@media(max-width:550px){header{padding:16px;gap:10px}.brand{font-size:18px}.tag{display:none}main{padding:25px 16px}#grid{grid-template-columns:repeat(2,minmax(0,1fr));gap:16px}.cover{height:145px}#pair{margin:25px auto}.player-heading{align-items:start}h1{font-size:26px}}
''';

const webPlaybackJs = r'''
'use strict';
(()=>{
const language=navigator.language.toLowerCase();
const base=language.split('-')[0];
const extraLocales={
  "es": {
    "webPlayer": "Reproducción web",
    "lan": "Red local",
    "disconnect": "Desconectar",
    "pairTitle": "Conecta con tu biblioteca",
    "pairHelp": "Activa la reproducción web en la aplicación de escritorio e introduce el código.",
    "device": "Nombre del dispositivo",
    "code": "Código de vinculación de 6 dígitos",
    "connect": "Conectar con la biblioteca",
    "library": "Medios compartidos",
    "directHelp": "Se reproduce en calidad original. Los formatos compatibles dependen del navegador.",
    "search": "Buscar",
    "close": "Cerrar el reproductor",
    "direct": "Calidad original",
    "empty": "Aún no hay contenido compartido. En la aplicación de escritorio, elige las carpetas que quieres compartir y escanéalas.",
    "more": "Cargar más",
    "keepOpen": "Mantén OpenPlayX abierto y sigue conectado a la misma red local.",
    "resume": "Continuar",
    "play": "Reproducir",
    "pairing_required": "Vuelve a vincular este dispositivo.",
    "invalid_pairing_code": "El código de vinculación es incorrecto o ha caducado.",
    "pairing_rate_limited": "Demasiados intentos. Vuelve a intentarlo en un minuto.",
    "device_limit": "Se alcanzó el límite de dispositivos. Reinicia la reproducción web en la aplicación de escritorio.",
    "media_unavailable": "No se pudo abrir este contenido. Comprueba su conexión en la aplicación de escritorio.",
    "session_ended": "La reproducción terminó o el contenido dejó de compartirse.",
    "not_shared": "Este contenido ya no se comparte.",
    "unsupported": "El navegador no puede reproducir este formato y la reproducción web no puede convertirlo. Prueba otro archivo o usa la aplicación OpenPlayX.",
    "source_requires_gateway": "Esta fuente aún no permite reproducir contenido en el navegador.",
    "offline": "No se pudo conectar. Comprueba la red y confirma que la reproducción web esté activada.",
    "progressError": "No se pudo sincronizar el progreso. Reintentando…",
    "saved": "Progreso de reproducción guardado",
    "connected": "Conectado",
    "invalid_request": "Solicitud no válida.",
    "busy": "Servicio ocupado. Vuelve a intentarlo en unos instantes.",
    "playback_limit": "Hay demasiadas reproducciones simultáneas.",
    "session_replaced": "La reproducción pasó a otro contenido.",
    "tablet": "Tableta",
    "phone": "Teléfono",
    "browser": "Navegador"
  },
  "fr": {
    "webPlayer": "Lecture web",
    "lan": "Réseau local",
    "disconnect": "Se déconnecter",
    "pairTitle": "Connectez-vous à votre bibliothèque",
    "pairHelp": "Activez la lecture web dans l’application de bureau, puis saisissez le code.",
    "device": "Nom de l’appareil",
    "code": "Code d’association à 6 chiffres",
    "connect": "Se connecter à la bibliothèque",
    "library": "Médias partagés",
    "directHelp": "Lecture en qualité d’origine. Les formats pris en charge varient selon le navigateur.",
    "search": "Rechercher",
    "close": "Fermer le lecteur",
    "direct": "Qualité d’origine",
    "empty": "Aucun média partagé pour le moment. Dans l’application de bureau, sélectionnez les dossiers à partager et analysez-les.",
    "more": "Afficher plus",
    "keepOpen": "Laissez OpenPlayX ouvert et restez sur le même réseau local.",
    "resume": "Reprendre",
    "play": "Lire",
    "pairing_required": "Associez à nouveau cet appareil.",
    "invalid_pairing_code": "Le code d’association est incorrect ou a expiré.",
    "pairing_rate_limited": "Trop de tentatives. Réessayez dans une minute.",
    "device_limit": "La limite d’appareils est atteinte. Redémarrez la lecture web dans l’application de bureau.",
    "media_unavailable": "Impossible d’ouvrir ce média. Vérifiez sa connexion dans l’application de bureau.",
    "session_ended": "La lecture est terminée ou ce média n’est plus partagé.",
    "not_shared": "Ce média n’est plus partagé.",
    "unsupported": "Le navigateur ne peut pas lire ce format et la lecture web ne peut pas le convertir. Essayez un autre fichier ou utilisez l’application OpenPlayX.",
    "source_requires_gateway": "Cette source ne prend pas encore en charge la lecture dans le navigateur.",
    "offline": "Connexion impossible. Vérifiez le réseau et assurez-vous que la lecture web est activée.",
    "progressError": "Impossible de synchroniser la progression. Nouvelle tentative…",
    "saved": "Progression de lecture enregistrée",
    "connected": "Connecté",
    "invalid_request": "Requête non valide.",
    "busy": "Service occupé. Réessayez dans un instant.",
    "playback_limit": "Trop de lectures simultanées.",
    "session_replaced": "La lecture est passée à un autre média.",
    "tablet": "Tablette",
    "phone": "Téléphone",
    "browser": "Navigateur"
  },
  "de": {
    "webPlayer": "Webwiedergabe",
    "lan": "Lokales Netzwerk",
    "disconnect": "Verbindung trennen",
    "pairTitle": "Mit der Mediathek verbinden",
    "pairHelp": "Aktivieren Sie die Webwiedergabe in der Desktop-App und geben Sie den Code ein.",
    "device": "Gerätename",
    "code": "6-stelliger Kopplungscode",
    "connect": "Mit der Mediathek verbinden",
    "library": "Freigegebene Medien",
    "directHelp": "Wiedergabe in Originalqualität. Die unterstützten Formate hängen vom Browser ab.",
    "search": "Suchen",
    "close": "Player schließen",
    "direct": "Originalqualität",
    "empty": "Noch keine Medien freigegeben. Wählen Sie in der Desktop-App Ordner zur Freigabe aus und scannen Sie sie.",
    "more": "Mehr laden",
    "keepOpen": "Lassen Sie OpenPlayX geöffnet und bleiben Sie mit demselben lokalen Netzwerk verbunden.",
    "resume": "Fortsetzen",
    "play": "Abspielen",
    "pairing_required": "Koppeln Sie dieses Gerät erneut.",
    "invalid_pairing_code": "Der Kopplungscode ist falsch oder abgelaufen.",
    "pairing_rate_limited": "Zu viele Versuche. Versuchen Sie es in einer Minute erneut.",
    "device_limit": "Die Höchstzahl der Geräte ist erreicht. Starten Sie die Webwiedergabe in der Desktop-App neu.",
    "media_unavailable": "Dieses Medium konnte nicht geöffnet werden. Prüfen Sie die Verbindung zur Quelle in der Desktop-App.",
    "session_ended": "Die Wiedergabe ist beendet oder dieses Medium ist nicht mehr freigegeben.",
    "not_shared": "Dieses Medium ist nicht mehr freigegeben.",
    "unsupported": "Der Browser kann dieses Format nicht abspielen. Die Webwiedergabe kann es nicht umwandeln. Versuchen Sie es mit einer anderen Datei oder verwenden Sie die OpenPlayX-App.",
    "source_requires_gateway": "Diese Quelle unterstützt die Wiedergabe im Browser noch nicht.",
    "offline": "Die Verbindung konnte nicht hergestellt werden. Prüfen Sie das Netzwerk und ob die Webwiedergabe aktiviert ist.",
    "progressError": "Der Wiedergabefortschritt konnte nicht synchronisiert werden. Neuer Versuch…",
    "saved": "Wiedergabefortschritt gespeichert",
    "connected": "Verbunden",
    "invalid_request": "Ungültige Anfrage.",
    "busy": "Der Dienst ist ausgelastet. Versuchen Sie es in Kürze erneut.",
    "playback_limit": "Zu viele gleichzeitige Wiedergaben.",
    "session_replaced": "Die Wiedergabe wurde auf ein anderes Medium umgestellt.",
    "tablet": "Tablet",
    "phone": "Smartphone",
    "browser": "Browser"
  },
  "ja": {
    "webPlayer": "Web再生",
    "lan": "ローカルネットワーク",
    "disconnect": "接続を解除",
    "pairTitle": "ライブラリに接続",
    "pairHelp": "デスクトップアプリでWeb再生を有効にし、コードを入力してください。",
    "device": "デバイス名",
    "code": "6桁のペアリングコード",
    "connect": "ライブラリに接続",
    "library": "共有メディア",
    "directHelp": "元の画質で再生します。対応形式はブラウザーによって異なります。",
    "search": "検索",
    "close": "プレーヤーを閉じる",
    "direct": "元の画質",
    "empty": "共有メディアはまだありません。デスクトップアプリで共有するフォルダーを選び、スキャンしてください。",
    "more": "さらに表示",
    "keepOpen": "OpenPlayXを起動したまま、同じローカルネットワークに接続してください。",
    "resume": "続きから再生",
    "play": "再生",
    "pairing_required": "このデバイスを再度ペアリングしてください。",
    "invalid_pairing_code": "ペアリングコードが無効か、有効期限が切れています。",
    "pairing_rate_limited": "試行回数が多すぎます。1分後にもう一度お試しください。",
    "device_limit": "デバイス数が上限に達しました。デスクトップアプリでWeb再生を再起動してください。",
    "media_unavailable": "メディアを開けませんでした。デスクトップアプリでソースへの接続を確認してください。",
    "session_ended": "再生が終了したか、このメディアの共有が解除されました。",
    "not_shared": "このメディアの共有が解除されました。",
    "unsupported": "ブラウザーはこの形式を再生できず、Web再生では変換できません。別のファイルを試すか、OpenPlayXアプリを使ってください。",
    "source_requires_gateway": "このソースはまだブラウザーでの再生に対応していません。",
    "offline": "接続できませんでした。ネットワークを確認し、Web再生が有効になっているか確認してください。",
    "progressError": "再生位置を同期できませんでした。再試行しています…",
    "saved": "再生位置を保存しました",
    "connected": "接続済み",
    "invalid_request": "リクエストが無効です。",
    "busy": "サービスが混み合っています。しばらくしてからもう一度お試しください。",
    "playback_limit": "同時再生数が上限に達しました。",
    "session_replaced": "別のメディアの再生に切り替わりました。",
    "tablet": "タブレット",
    "phone": "スマートフォン",
    "browser": "ブラウザー"
  },
  "pt": {
    "webPlayer": "Reprodução web",
    "lan": "Rede local",
    "disconnect": "Desconectar",
    "pairTitle": "Conecte-se à sua biblioteca",
    "pairHelp": "Ative a reprodução web no aplicativo para computador e digite o código.",
    "device": "Nome do dispositivo",
    "code": "Código de pareamento de 6 dígitos",
    "connect": "Conectar à biblioteca",
    "library": "Mídias compartilhadas",
    "directHelp": "A reprodução é feita na qualidade original. Os formatos compatíveis variam conforme o navegador.",
    "search": "Buscar",
    "close": "Fechar reprodutor",
    "direct": "Qualidade original",
    "empty": "Ainda não há mídia compartilhada. No app para computador, selecione as pastas que deseja compartilhar e faça uma busca nelas.",
    "more": "Carregar mais",
    "keepOpen": "Mantenha o OpenPlayX aberto e permaneça na mesma rede local.",
    "resume": "Continuar",
    "play": "Reproduzir",
    "pairing_required": "Pareie este dispositivo novamente.",
    "invalid_pairing_code": "O código de pareamento está incorreto ou expirou.",
    "pairing_rate_limited": "Muitas tentativas. Tente novamente em um minuto.",
    "device_limit": "O limite de dispositivos foi atingido. Reinicie a reprodução web no app para computador.",
    "media_unavailable": "Não foi possível abrir esta mídia. Verifique a conexão com a fonte no app para computador.",
    "session_ended": "A reprodução terminou ou esta mídia deixou de ser compartilhada.",
    "not_shared": "Esta mídia deixou de ser compartilhada.",
    "unsupported": "O navegador não consegue reproduzir este formato, e a reprodução web não consegue convertê-lo. Tente outro arquivo ou use o app OpenPlayX.",
    "source_requires_gateway": "Esta fonte ainda não é compatível com a reprodução no navegador.",
    "offline": "Não foi possível conectar. Verifique a rede e confirme se a reprodução web está ativada.",
    "progressError": "Não foi possível sincronizar o progresso. Tentando novamente…",
    "saved": "Progresso da reprodução salvo",
    "connected": "Conectado",
    "invalid_request": "Solicitação inválida.",
    "busy": "Serviço ocupado. Tente novamente em instantes.",
    "playback_limit": "Há muitas reproduções simultâneas.",
    "session_replaced": "A reprodução mudou para outro item.",
    "tablet": "Tablet",
    "phone": "Celular",
    "browser": "Navegador"
  },
  "hi": {
    "webPlayer": "वेब प्लेबैक",
    "lan": "स्थानीय नेटवर्क",
    "disconnect": "डिस्कनेक्ट करें",
    "pairTitle": "अपनी लाइब्रेरी से जुड़ें",
    "pairHelp": "डेस्कटॉप ऐप में वेब प्लेबैक चालू करें, फिर कोड डालें।",
    "device": "डिवाइस का नाम",
    "code": "6 अंकों का पेयरिंग कोड",
    "connect": "लाइब्रेरी से जुड़ें",
    "library": "साझा मीडिया",
    "directHelp": "मीडिया मूल गुणवत्ता में चलता है। उपलब्ध फ़ॉर्मैट ब्राउज़र पर निर्भर हैं।",
    "search": "खोजें",
    "close": "प्लेयर बंद करें",
    "direct": "मूल गुणवत्ता",
    "empty": "अभी कोई मीडिया साझा नहीं है। डेस्कटॉप ऐप में साझा करने के लिए फ़ोल्डर चुनें और उन्हें स्कैन करें।",
    "more": "और लोड करें",
    "keepOpen": "OpenPlayX खुला रखें और उसी स्थानीय नेटवर्क से जुड़े रहें।",
    "resume": "जारी रखें",
    "play": "चलाएँ",
    "pairing_required": "इस डिवाइस को फिर से पेयर करें।",
    "invalid_pairing_code": "पेयरिंग कोड गलत है या उसकी समय-सीमा समाप्त हो गई है।",
    "pairing_rate_limited": "बहुत ज़्यादा कोशिशें हुईं। एक मिनट बाद फिर कोशिश करें।",
    "device_limit": "डिवाइस की सीमा पूरी हो गई है। डेस्कटॉप ऐप में वेब प्लेबैक फिर से शुरू करें।",
    "media_unavailable": "यह मीडिया नहीं खुल सका। डेस्कटॉप ऐप में इसके स्रोत का कनेक्शन जाँचें।",
    "session_ended": "प्लेबैक खत्म हो गया या यह मीडिया अब साझा नहीं है।",
    "not_shared": "यह मीडिया अब साझा नहीं है।",
    "unsupported": "ब्राउज़र यह फ़ॉर्मैट नहीं चला सकता और वेब प्लेबैक इसे बदल नहीं सकता। कोई दूसरी फ़ाइल आज़माएँ या OpenPlayX ऐप इस्तेमाल करें।",
    "source_requires_gateway": "यह स्रोत अभी ब्राउज़र में प्लेबैक के लिए उपलब्ध नहीं है।",
    "offline": "कनेक्ट नहीं हो सका। नेटवर्क जाँचें और पक्का करें कि वेब प्लेबैक चालू है।",
    "progressError": "प्लेबैक की प्रगति सिंक नहीं हो सकी। फिर कोशिश की जा रही है…",
    "saved": "प्लेबैक की प्रगति सेव हो गई",
    "connected": "कनेक्ट हो गया",
    "invalid_request": "अमान्य अनुरोध।",
    "busy": "सेवा व्यस्त है। थोड़ी देर में फिर कोशिश करें।",
    "playback_limit": "एक साथ बहुत सारे वीडियो चल रहे हैं।",
    "session_replaced": "अब दूसरा मीडिया चल रहा है।",
    "tablet": "टैबलेट",
    "phone": "फ़ोन",
    "browser": "ब्राउज़र"
  },
  "ar": {
    "webPlayer": "التشغيل عبر الويب",
    "lan": "الشبكة المحلية",
    "disconnect": "قطع الاتصال",
    "pairTitle": "اتصل بمكتبتك",
    "pairHelp": "فعّل التشغيل عبر الويب في تطبيق سطح المكتب، ثم أدخل الرمز.",
    "device": "اسم الجهاز",
    "code": "رمز إقران من 6 أرقام",
    "connect": "الاتصال بالمكتبة",
    "library": "الوسائط المشتركة",
    "directHelp": "يتم التشغيل بالجودة الأصلية. تختلف التنسيقات المدعومة حسب المتصفح.",
    "search": "بحث",
    "close": "إغلاق المشغّل",
    "direct": "الجودة الأصلية",
    "empty": "لا توجد وسائط مشتركة بعد. اختر المجلدات المراد مشاركتها في تطبيق سطح المكتب وافحصها.",
    "more": "تحميل المزيد",
    "keepOpen": "أبقِ OpenPlayX مفتوحًا وابقَ متصلًا بالشبكة المحلية نفسها.",
    "resume": "استئناف",
    "play": "تشغيل",
    "pairing_required": "أعِد إقران هذا الجهاز.",
    "invalid_pairing_code": "رمز الإقران غير صحيح أو انتهت صلاحيته.",
    "pairing_rate_limited": "محاولات كثيرة جدًا. أعِد المحاولة بعد دقيقة.",
    "device_limit": "بلغت الحد الأقصى للأجهزة. أعِد تشغيل ميزة التشغيل عبر الويب من تطبيق سطح المكتب.",
    "media_unavailable": "تعذّر فتح هذه الوسائط. تحقّق من الاتصال بالمصدر في تطبيق سطح المكتب.",
    "session_ended": "انتهى التشغيل أو توقفت مشاركة هذه الوسائط.",
    "not_shared": "توقفت مشاركة هذه الوسائط.",
    "unsupported": "يتعذّر على المتصفح تشغيل هذا التنسيق، ولا يمكن لميزة التشغيل عبر الويب تحويله. جرّب ملفًا آخر أو استخدم تطبيق OpenPlayX.",
    "source_requires_gateway": "لا يدعم هذا المصدر التشغيل في المتصفح بعد.",
    "offline": "تعذّر الاتصال. تحقّق من الشبكة وتأكّد من تفعيل التشغيل عبر الويب.",
    "progressError": "تعذّرت مزامنة تقدّم التشغيل. جارٍ إعادة المحاولة…",
    "saved": "حُفظ تقدّم التشغيل",
    "connected": "متصل",
    "invalid_request": "الطلب غير صالح.",
    "busy": "الخدمة مشغولة. حاول مرة أخرى بعد قليل.",
    "playback_limit": "هناك عمليات تشغيل متزامنة أكثر من الحد المسموح.",
    "session_replaced": "انتقل التشغيل إلى عنصر آخر.",
    "tablet": "جهاز لوحي",
    "phone": "هاتف",
    "browser": "متصفح"
  },
  "ru": {
    "webPlayer": "Веб-плеер",
    "lan": "Локальная сеть",
    "disconnect": "Отключиться",
    "pairTitle": "Подключитесь к медиатеке",
    "pairHelp": "Включите веб-воспроизведение в приложении на компьютере, затем введите код.",
    "device": "Название устройства",
    "code": "6-значный код сопряжения",
    "connect": "Подключиться к медиатеке",
    "library": "Общие медиафайлы",
    "directHelp": "Воспроизведение в исходном качестве. Поддержка форматов зависит от браузера.",
    "search": "Поиск",
    "close": "Закрыть плеер",
    "direct": "Исходное качество",
    "empty": "Общих медиафайлов пока нет. Выберите папки для общего доступа в приложении на компьютере и просканируйте их.",
    "more": "Загрузить ещё",
    "keepOpen": "Не закрывайте OpenPlayX и оставайтесь в той же локальной сети.",
    "resume": "Продолжить",
    "play": "Воспроизвести",
    "pairing_required": "Подключите это устройство заново.",
    "invalid_pairing_code": "Код сопряжения неверен или срок его действия истёк.",
    "pairing_rate_limited": "Слишком много попыток. Повторите через минуту.",
    "device_limit": "Достигнут лимит устройств. Перезапустите веб-воспроизведение в приложении на компьютере.",
    "media_unavailable": "Не удалось открыть медиафайл. Проверьте подключение к источнику в приложении на компьютере.",
    "session_ended": "Воспроизведение завершилось или общий доступ к файлу закрыт.",
    "not_shared": "Общий доступ к этому файлу закрыт.",
    "unsupported": "Браузер не поддерживает этот формат, а веб-плеер не может его преобразовать. Попробуйте другой файл или откройте его в приложении OpenPlayX.",
    "source_requires_gateway": "Этот источник пока не поддерживает воспроизведение в браузере.",
    "offline": "Не удалось подключиться. Проверьте сеть и убедитесь, что веб-воспроизведение включено.",
    "progressError": "Не удалось синхронизировать позицию воспроизведения. Повторяем…",
    "saved": "Позиция воспроизведения сохранена",
    "connected": "Подключено",
    "invalid_request": "Недопустимый запрос.",
    "busy": "Сервис занят. Попробуйте чуть позже.",
    "playback_limit": "Слишком много одновременных воспроизведений.",
    "session_replaced": "Воспроизведение переключилось на другой файл.",
    "tablet": "Планшет",
    "phone": "Телефон",
    "browser": "Браузер"
  }
};
const zh=language.startsWith('zh');
const hant=zh&&(language.includes('-hant')||(!language.includes('-hans')&&/^zh-(tw|hk|mo)(-|$)/.test(language)));
const strings=Object.hasOwn(extraLocales,base)?extraLocales[base]:hant?{
webPlayer:'Web 播放',lan:'區域網路',disconnect:'中斷連線',pairTitle:'連線至你的媒體庫',pairHelp:'在電腦上開啟 Web 播放服務，再輸入配對碼。',device:'裝置名稱',code:'6 位配對碼',connect:'連線至媒體庫',library:'分享的媒體',directHelp:'以原畫質播放，格式支援依瀏覽器而異。',search:'搜尋',close:'關閉播放',direct:'原畫質',empty:'還沒有分享的媒體。請在電腦版 App 裡選擇要分享的資料夾，並完成掃描。',more:'載入更多',keepOpen:'保持 OpenPlayX 執行，並連線至同一區域網路。',resume:'繼續觀看',play:'播放',pairing_required:'請重新配對。',invalid_pairing_code:'配對碼不正確或已過期。',pairing_rate_limited:'嘗試次數過多，請一分鐘後重試。',device_limit:'裝置已達上限，請在電腦上重新啟動 Web 播放。',media_unavailable:'無法開啟媒體。請在電腦上檢查媒體來源連線。',session_ended:'播放已結束，或媒體已停止分享。',not_shared:'此媒體已停止分享。',unsupported:'瀏覽器無法播放這個格式，Web 播放也無法轉檔。請換個檔案或用 OpenPlayX App 播放。',source_requires_gateway:'此資料來源暫不支援瀏覽器播放。',offline:'連不上 Web 播放。請檢查網路，並確認電腦上的服務已開啟。',progressError:'進度同步失敗，正在重試…',saved:'播放進度已同步',connected:'已連線',invalid_request:'請求無效。',busy:'服務繁忙，請稍後重試。',playback_limit:'同時播放的數量已達上限。',session_replaced:'已切換到另一個播放項目。',tablet:'平板電腦',phone:'手機',browser:'瀏覽器'
}:zh?{
webPlayer:'Web 播放',lan:'局域网',disconnect:'断开连接',pairTitle:'连接到你的媒体库',pairHelp:'在电脑上开启 Web 播放服务，再输入配对码。',device:'设备名称',code:'6 位配对码',connect:'连接媒体库',library:'共享媒体',directHelp:'以原画质播放，支持的格式因浏览器而异。',search:'搜索',close:'关闭播放',direct:'原画质',empty:'还没有共享媒体。请在电脑版 App 里选择要共享的文件夹，并完成扫描。',more:'加载更多',keepOpen:'保持 OpenPlayX 运行，并连接到同一局域网。',resume:'继续观看',play:'播放',pairing_required:'请重新配对。',invalid_pairing_code:'配对码不正确或已过期。',pairing_rate_limited:'尝试次数过多，请一分钟后重试。',device_limit:'设备已达上限，请在电脑上重启 Web 播放。',media_unavailable:'无法打开媒体，请在电脑上检查媒体源连接。',session_ended:'播放已结束，或媒体已停止共享。',not_shared:'此媒体已停止分享。',unsupported:'浏览器播不了这个格式，Web 播放也不能转码。请换个文件或用 OpenPlayX App 播放。',source_requires_gateway:'此数据源暂不支持浏览器播放。',offline:'连不上 Web 播放。请检查网络，并确认电脑上的服务已开启。',progressError:'进度同步失败，正在重试…',saved:'播放进度已同步',connected:'已连接',invalid_request:'请求无效。',busy:'服务繁忙，请稍后重试。',playback_limit:'同时播放的数量已达上限。',session_replaced:'已切换到另一个播放项目。',tablet:'平板电脑',phone:'手机',browser:'浏览器'
}:{webPlayer:'Web playback',lan:'Local network',disconnect:'Disconnect',pairTitle:'Connect to your library',pairHelp:'Turn on Web playback in the desktop app, then enter the code.',device:'Device name',code:'6-digit pairing code',connect:'Connect to library',library:'Shared media',directHelp:'Plays in original quality. Supported formats vary by browser.',search:'Search',close:'Close player',direct:'Original quality',empty:'No shared media yet. In the desktop app, select folders to share and scan them.',more:'Load more',keepOpen:'Keep OpenPlayX running and stay on the same local network.',resume:'Resume',play:'Play',pairing_required:'Please pair this device again.',invalid_pairing_code:'The pairing code is incorrect or expired.',pairing_rate_limited:'Too many attempts. Try again in one minute.',device_limit:'Device limit reached. Restart Web playback in the desktop app.',media_unavailable:'Couldn’t open this media. Check its connection in the desktop app.',session_ended:'Playback ended or this media is no longer shared.',not_shared:'This media is no longer shared.',unsupported:'This browser can’t play the format, and Web playback can’t convert it. Try another file or use the OpenPlayX app.',source_requires_gateway:'This source does not support browser playback yet.',offline:'Couldn’t connect. Check your network and make sure Web playback is on.',progressError:'Progress sync failed. Retrying…',saved:'Playback progress saved',connected:'Connected',invalid_request:'Invalid request.',busy:'Service busy. Try again shortly.',playback_limit:'Too many streams are playing.',session_replaced:'Playback switched to another item.',tablet:'Tablet',phone:'Phone',browser:'Browser'};
const $=id=>document.getElementById(id),video=$('video');
document.documentElement.lang=zh?(hant?'zh-Hant':'zh-Hans'):Object.hasOwn(extraLocales,base)?(base==='pt'?'pt-BR':base):'en';
document.documentElement.dir=base==='ar'?'rtl':'ltr';
$('code').dir='ltr';
document.querySelectorAll('[data-i]').forEach(n=>n.textContent=strings[n.dataset.i]);
$('device').value=(/iPad|Tablet/i.test(navigator.userAgent)?strings.tablet:/Mobi|iPhone/i.test(navigator.userAgent)?strings.phone:strings.browser)+' · '+(/Firefox/i.test(navigator.userAgent)?'Firefox':/Edg\//.test(navigator.userAgent)?'Edge':/Chrome/i.test(navigator.userAgent)?'Chrome':'Safari');
let current=null,serial=0,next=null,search='',syncing=false,listing=0;
const message=(text='')=>$('message').textContent=text;
function authenticated(ok){$('pair').hidden=ok;$('library').hidden=!ok;$('logout').hidden=!ok;}
async function api(path,method='GET',body,keepalive=false){
 let response;
 const headers=method==='GET'?{}:{'Content-Type':'application/json','X-OpenPlayX':'1'};
 try{response=await fetch(path,{method,headers,body:body===undefined?undefined:JSON.stringify(body),credentials:'same-origin',cache:'no-store',keepalive});}catch{throw Error(strings.offline);}
 const data=await response.json();
 if(!response.ok){if(response.status===401){authenticated(false);await closePlayer(false);}throw Error(strings[data.error]||strings.media_unavailable);}
 return data;
}
function clock(ms){const t=Math.floor(ms/1000);return Math.floor(t/3600)+':'+String(Math.floor(t/60)%60).padStart(2,'0')+':'+String(t%60).padStart(2,'0');}
async function load(append=false){
 const request=++listing;const offset=append?next:0;
 $('more').disabled=true;
 try{const data=await api('/api/library?offset='+offset+'&search='+encodeURIComponent(search));if(request!==listing)return;if(!append)$('grid').textContent='';
 for(const item of data.items){const button=document.createElement('button');button.className='media';button.type='button';const cover=document.createElement('div');cover.className='cover';const mark=document.createElement('span');mark.className='cover-mark';mark.textContent='▷';const format=document.createElement('span');format.className='format';format.textContent=item.name.split('.').pop().toUpperCase();cover.append(mark,format);const title=document.createElement('strong');title.textContent=item.title;const name=document.createElement('span');name.className='file';name.textContent=item.name;button.append(cover,title,name);if(item.positionMs>0){const resume=document.createElement('span');resume.className='resume';resume.textContent=strings.resume+' · '+clock(item.positionMs);button.append(resume);}button.onclick=()=>void play(item);$('grid').append(button);}
 next=data.nextOffset;$('more').hidden=next===null;$('empty').hidden=$('grid').children.length>0;message();
 }catch(e){message(e.message);}finally{$('more').disabled=false;}
}
async function progress(completed=false,keepalive=false){
 if(!current||!Number.isFinite(video.duration)||video.duration<=0||syncing)return;
 syncing=true;const id=current.id;
 try{await api('/api/playback/'+id+'/progress','POST',{positionMs:Math.round(Math.min(video.currentTime,video.duration)*1000),durationMs:Math.round(video.duration*1000),completed},keepalive);$('play-status').textContent=strings.saved;}
 catch(e){if(!current||current.id!==id)return;if(e.message===strings.session_ended){await closePlayer(false);message(e.message);}else $('play-status').textContent=strings.progressError;}
 finally{syncing=false;}
}
async function closePlayer(save=true){
 ++serial;
 const old=current;
 if(save&&old)await progress(video.ended);
 current=null;video.pause();video.removeAttribute('src');video.load();$('player').hidden=true;
 if(old)try{await api('/api/playback/'+old.id,'DELETE');}catch{}
}
async function play(item){
 await closePlayer();const request=++serial;message();
 try{const data=await api('/api/playback','POST',{id:item.id});if(request!==serial){await api('/api/playback/'+data.id,'DELETE');return;}current=data;$('playing-title').textContent=data.title;$('play-status').textContent='';$('player').hidden=false;
 video.onloadedmetadata=()=>{if(current&&current.id===data.id&&data.positionMs>0&&data.positionMs/1000<video.duration-3)video.currentTime=data.positionMs/1000;};
 video.src=data.url;try{await video.play();}catch(e){if(e.name!=='NotAllowedError'&&e.name!=='AbortError')message(strings.unsupported);}$('player').scrollIntoView({behavior:'smooth',block:'nearest'});
 }catch(e){message(e.message);}
}
video.onerror=()=>{if(current)message(strings.unsupported);};
video.onpause=()=>{if(current)void progress();};video.onended=()=>void progress(true);
$('pair-form').onsubmit=async e=>{e.preventDefault();const button=$('pair-form').querySelector('button');button.disabled=true;try{await api('/api/pair','POST',{code:$('code').value,device:$('device').value});authenticated(true);$('code').value='';await load();}catch(e){message(e.message);}finally{button.disabled=false;}};
$('logout').onclick=async()=>{try{await closePlayer();await api('/api/logout','POST',{});authenticated(false);message();}catch(e){message(e.message);}};
$('search-form').onsubmit=e=>{e.preventDefault();search=$('search').value;void load();};$('more').onclick=()=>void load(true);$('close-player').onclick=()=>void closePlayer();
setInterval(()=>{if(current)void progress();},10000);
window.addEventListener('pagehide',()=>{void progress(video.ended,true);});
(async()=>{try{await api('/api/session');authenticated(true);await load();}catch(e){authenticated(false);if(e.message!==strings.pairing_required)message(e.message);}})();
})();
''';
