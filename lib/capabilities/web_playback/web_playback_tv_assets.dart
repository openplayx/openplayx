// Shared hosted/packaged TV presentation of the LAN player. Compatible with
// Chromium 79 (webOS 6.x) / Chromium 85 (Tizen 6.5). No source credentials.
const webPlaybackTvCss = r'''
html.tv{color-scheme:dark;--bg:#101419;--panel:#202730;--text:#f5f5f7;--muted:#a7abb4;--line:#343b44;--accent:#ff9f0a;--onaccent:#101419;--soft:#202730}
.tv body{width:1280px;font-size:18px;background:radial-gradient(ellipse at 85% 0,rgba(75,89,105,.2),transparent 60%),var(--bg)}
.tv header{padding:20px 48px 12px;min-height:88px;background:transparent;border:0}.tv .brand{font-size:24px;font-weight:700}.tv .logo{display:none}.tv .tag{border:0;font-size:14px}.tv main{max-width:none;padding:24px 48px 48px}.tv h1{font-size:42px;line-height:1.15;letter-spacing:-1px}.tv h2{font-size:24px;font-weight:600}.tv button,.tv input{min-height:56px;padding:12px 18px;border-radius:16px}.tv button{transition:transform .16s,background .16s,box-shadow .16s}.tv button:focus,.tv input:focus,.tv a:focus{outline:3px solid var(--text);outline-offset:3px}.tv button:focus{transform:scale(1.035);box-shadow:0 10px 32px #0006}.tv .eyebrow{font-size:13px}.tv #pair{max-width:520px;margin:50px auto}.tv #pair-form{gap:12px}.tv #code{font-size:28px}.tv #search{max-width:240px}.tv .heading{margin-bottom:28px}.tv .heading h1{font-size:28px}.tv .heading p,.tv .heading .eyebrow{display:none}.tv #grid{display:grid;grid-auto-flow:column;grid-auto-columns:176px;grid-template-columns:none;gap:24px;overflow-x:auto;padding:8px 8px 24px;margin:0 -8px;scrollbar-width:none}.tv #grid::-webkit-scrollbar,.tv .tv-watching::-webkit-scrollbar{display:none}.tv .cover{height:264px;border-radius:16px;padding:18px;background:linear-gradient(145deg,var(--panel),var(--bg))}.tv .cover::after{display:none}.tv .cover img{position:absolute;top:0;right:0;bottom:0;left:0;width:100%;height:100%;object-fit:cover}.tv .cover-mark{font-size:40px;color:var(--muted)}.tv .media{border-radius:16px;min-height:0;padding:0;align-self:start}.tv .media:focus{background:transparent}.tv .media strong{font-size:20px;font-weight:500;white-space:nowrap;text-overflow:ellipsis;overflow:hidden;text-align:center}.tv .file{font-size:16px;white-space:nowrap;text-overflow:ellipsis;overflow:hidden;text-align:center}.tv .resume{font-size:15px;text-align:center}.tv footer{font-size:14px}.tv .format{font-size:13px}.tv #more{margin-top:24px}.tv #empty{padding:100px 0;text-align:center}.tv .tv-shelf-title{margin:0 0 16px;font-size:24px;font-weight:600}.tv .tv-watching{display:flex;overflow-x:auto;padding:8px 8px 24px;margin:0 -8px 24px}.tv .tv-watching .media{flex:0 0 300px;margin-right:24px}.tv .tv-watching .cover{height:169px}.tv .tv-featured{position:relative;overflow:hidden;background:linear-gradient(120deg,var(--panel),var(--bg));border-radius:16px;min-height:340px;margin-bottom:36px;padding:40px;display:flex;align-items:center}.tv .tv-featured img,.tv .tv-detail-art{position:absolute;top:0;right:0;bottom:0;left:0;width:100%;height:100%;object-fit:cover}.tv .tv-featured::after{content:'';position:absolute;top:0;right:0;bottom:0;left:0;background:linear-gradient(90deg,var(--bg),transparent)}.tv .tv-featured-info{position:relative;z-index:1;max-width:520px}.tv .tv-featured h1{margin:14px 0 18px}.tv .tv-featured p{font-size:18px;line-height:1.5;max-height:81px;overflow:hidden}.tv .tv-featured .eyebrow{color:var(--accent)}
.tv .tv-detail{position:fixed;top:0;right:0;bottom:0;left:0;z-index:8;overflow-y:auto;background:var(--bg);padding:32px 48px 48px}.tv .tv-detail-art{height:620px;mask-image:linear-gradient(#fff 60%,transparent);-webkit-mask-image:linear-gradient(#fff 60%,transparent)}.tv .tv-detail-art img{width:100%;height:100%;object-fit:cover}.tv .tv-detail-scrim{position:absolute;top:0;right:0;bottom:0;left:0;min-height:720px;background:linear-gradient(90deg,var(--bg),transparent)}.tv .tv-detail-content{position:relative;z-index:1}.tv .tv-detail-info{max-width:550px;margin-top:70px}.tv .tv-detail h1{font-size:48px;margin-bottom:22px}.tv .tv-detail p{font-size:18px;line-height:1.5;max-height:108px;overflow:hidden}.tv .tv-detail-facts{color:var(--muted);margin-bottom:18px}.tv .tv-detail-play{width:250px;margin-top:12px}.tv .tv-detail-file{color:var(--muted);margin-top:64px}.tv.detail-open{overflow:hidden}.tv.detail-open:not(.playing) body>header,.tv.detail-open:not(.playing) body>main,.tv.detail-open:not(.playing) body>footer{visibility:hidden}.tv.detail-open .tv-detail{visibility:visible}
.tv.playing{overflow:hidden}.tv.playing #player{position:fixed;top:0;right:0;bottom:0;left:0;z-index:10;border:0;border-radius:0;background:#000;padding:32px 48px;display:flex;flex-direction:column}.tv.playing header,.tv.playing .heading,.tv.playing #grid,.tv.playing #more,.tv.playing #empty,.tv.playing footer,.tv.playing .tv-featured,.tv.playing .tv-watching,.tv.playing .tv-shelf-title{display:none!important}.tv.playing video{flex:1;min-height:0;width:100%;max-height:none;object-fit:contain}.tv .player-foot{font-size:16px}.tv.playing #message{position:fixed;bottom:150px;left:48px;right:48px;z-index:11;background:var(--panel)}.tv.playing #message:empty{display:none}.tv-controls{display:flex;align-items:center;margin-top:20px}.tv-controls button{margin-right:16px}.tv-controls #tv-seek{flex:1;text-align:center}.tv-exit{position:fixed;top:0;right:0;bottom:0;left:0;background:rgba(0,0,0,.94);z-index:30;display:flex;align-items:center;justify-content:center}.tv-exit section{padding:48px;background:var(--panel);border-radius:16px;max-width:800px}.tv-exit button{margin:24px 24px 0 0}
@media(prefers-reduced-motion:reduce){.tv button{transition:none}.tv button:focus{transform:none}}
/* Theme backgrounds shared with the native clients. */
html[data-opx-theme] body{background-color:var(--bg);background-image:var(--backdrop,none);background-attachment:fixed;min-height:100vh}#opx-theme{font:inherit;color:var(--text);background:var(--panel);border:1px solid var(--line);border-radius:8px;padding:8px;max-width:180px}#opx-theme:focus{outline:3px solid var(--text);outline-offset:3px}

html[data-opx-theme] input::placeholder{color:var(--muted);opacity:1}
html[data-opx-theme] button:disabled{background:var(--panel);color:var(--muted);border-color:var(--line);cursor:not-allowed}
html.tv #opx-theme{min-height:56px;padding:12px 18px;font-size:18px}


/* BEGIN GENERATED THEME TOKENS */
/* Generated from theme/catalog.json. Run node tool/generate_themes.mjs; do not edit. */
html[data-opx-theme="dark"]{color-scheme:dark;--opx-theme-background:#101010;--opx-theme-panel:#202020;--opx-theme-border:#303030;--opx-theme-foreground:#f5f5f5;--opx-theme-muted:#b8b8b8;--opx-theme-primary:#67d9bd;--opx-theme-primary-foreground:#082f28;--opx-theme-destructive:#ff8a8a;--opx-theme-destructive-foreground:#450a0a;--opx-theme-success:#86efac;--opx-theme-success-surface:#14532d;--opx-theme-warning:#fde047;--opx-theme-warning-surface:#713f12;--opx-theme-info:#93c5fd;--opx-theme-info-surface:#1e3a8a;--opx-theme-backdrop:none;}
html[data-opx-theme="light"]{color-scheme:light;--opx-theme-background:#ffffff;--opx-theme-panel:#f4f4f5;--opx-theme-border:#e4e4e7;--opx-theme-foreground:#18181b;--opx-theme-muted:#62626c;--opx-theme-primary:#116953;--opx-theme-primary-foreground:#ffffff;--opx-theme-destructive:#b91c1c;--opx-theme-destructive-foreground:#ffffff;--opx-theme-success:#166534;--opx-theme-success-surface:#dcfce7;--opx-theme-warning:#854d0e;--opx-theme-warning-surface:#fef9c3;--opx-theme-info:#1e40af;--opx-theme-info-surface:#dbeafe;--opx-theme-backdrop:none;}
html[data-opx-theme="appletv"]{color-scheme:light;--opx-theme-background:#eef2f7;--opx-theme-panel:#ffffff;--opx-theme-border:#dce2e9;--opx-theme-foreground:#1c2028;--opx-theme-muted:#586271;--opx-theme-primary:#165dba;--opx-theme-primary-foreground:#ffffff;--opx-theme-destructive:#b91c1c;--opx-theme-destructive-foreground:#ffffff;--opx-theme-success:#166534;--opx-theme-success-surface:#dcfce7;--opx-theme-warning:#854d0e;--opx-theme-warning-surface:#fef9c3;--opx-theme-info:#1e40af;--opx-theme-info-surface:#dbeafe;--opx-theme-backdrop:linear-gradient(135deg,#edf3fa,#f6f7fa,#edf0f5);}
html[data-opx-theme="blueradiance"]{color-scheme:dark;--opx-theme-background:#033361;--opx-theme-panel:#011432;--opx-theme-border:#28557a;--opx-theme-foreground:#eeeeee;--opx-theme-muted:#bbcfe3;--opx-theme-primary:#65d5fa;--opx-theme-primary-foreground:#082f28;--opx-theme-destructive:#ff8a8a;--opx-theme-destructive-foreground:#450a0a;--opx-theme-success:#86efac;--opx-theme-success-surface:#14532d;--opx-theme-warning:#fde047;--opx-theme-warning-surface:#713f12;--opx-theme-info:#93c5fd;--opx-theme-info-surface:#1e3a8a;--opx-theme-backdrop:linear-gradient(135deg,#011432,#033361,#141a3a);}
html[data-opx-theme="purplehaze"]{color-scheme:dark;--opx-theme-background:#230c33;--opx-theme-panel:#30133f;--opx-theme-border:#674375;--opx-theme-foreground:#f8f8fe;--opx-theme-muted:#d0badb;--opx-theme-primary:#48c3c8;--opx-theme-primary-foreground:#082f28;--opx-theme-destructive:#ff8a8a;--opx-theme-destructive-foreground:#450a0a;--opx-theme-success:#86efac;--opx-theme-success-surface:#14532d;--opx-theme-warning:#fde047;--opx-theme-warning-surface:#713f12;--opx-theme-info:#93c5fd;--opx-theme-info-surface:#1e3a8a;--opx-theme-backdrop:linear-gradient(135deg,#000420,#230c33,#2b052b,#06256f);}
html[data-opx-theme="wmc"]{color-scheme:dark;--opx-theme-background:#071b42;--opx-theme-panel:#0b285b;--opx-theme-border:#345786;--opx-theme-foreground:#f5f7ff;--opx-theme-muted:#bbcde8;--opx-theme-primary:#78d5ff;--opx-theme-primary-foreground:#082f28;--opx-theme-destructive:#ff8a8a;--opx-theme-destructive-foreground:#450a0a;--opx-theme-success:#86efac;--opx-theme-success-surface:#14532d;--opx-theme-warning:#fde047;--opx-theme-warning-surface:#713f12;--opx-theme-info:#93c5fd;--opx-theme-info-surface:#1e3a8a;--opx-theme-backdrop:linear-gradient(135deg,#071b42,#154b85,#071b42);}
html[data-opx-theme]{--bg:var(--opx-theme-background);--panel:var(--opx-theme-panel);--text:var(--opx-theme-foreground);--muted:var(--opx-theme-muted);--line:var(--opx-theme-border);--accent:var(--opx-theme-primary);--onaccent:var(--opx-theme-primary-foreground);--soft:var(--opx-theme-panel);--backdrop:var(--opx-theme-backdrop);}
/* END GENERATED THEME TOKENS */
''';

const webPlaybackTvJs = r'''
'use strict';
(()=>{
const samsung=!!window.opxTvClient||/Tizen/i.test(navigator.userAgent)||new URLSearchParams(location.search).get('platform')==='tizen';
const tv=samsung||new URLSearchParams(location.search).get('tv')==='1'||/Web0S|webOS|NetCast/i.test(navigator.userAgent);
if(!tv)return;
const $=id=>document.getElementById(id),video=$('video');
const zh=document.documentElement.lang==='zh';
const text=zh?{toggle:'播放 / 暂停',seek:'进度',hint:'左右预览 · 确定跳转 · 返回取消',exit:'退出 OpenPlayX？',yes:'退出',no:'继续观看',stop:'停止播放',error:'此媒体当前无法跳转。'}:{toggle:'Play / Pause',seek:'Position',hint:'Left/right to preview · OK to seek · Back to cancel',exit:'Exit OpenPlayX?',yes:'Exit',no:'Keep watching',stop:'Stop playback',error:'Seeking is unavailable for this media.'};
document.documentElement.classList.add('tv');
$('device').value=samsung?'Samsung Tizen TV':/Web0S|webOS|NetCast/i.test(navigator.userAgent)?'LG webOS TV':'TV';
// Media keys require explicit registration in the Tizen application runtime.
if(samsung&&window.tizen&&tizen.tvinputdevice){
 const input=tizen.tvinputdevice;
 for(const name of ['MediaPlay','MediaPause','MediaPlayPause','MediaStop','MediaRewind','MediaFastForward']){try{input.registerKey(name);}catch{}}
}
// The brand link would drop ?tv=1 in a desktop TV preview.
document.querySelector('.brand').href=window.opxTvClient?'index.html':'/?tv=1'+(samsung?'&platform=tizen':'');
video.controls=false;video.tabIndex=-1;
const controls=document.createElement('div');controls.className='tv-controls';
function button(id,label){const b=document.createElement('button');b.type='button';b.id=id;b.textContent=label;return b;}
const toggle=button('tv-toggle',text.toggle),seek=button('tv-seek',text.seek),stop=button('tv-stop',text.stop);
seek.setAttribute('role','slider');seek.setAttribute('aria-label',text.seek);seek.setAttribute('aria-valuemin','0');seek.setAttribute('aria-valuemax','0');seek.setAttribute('aria-valuenow','0');
controls.append(toggle,seek,stop);$('player').append(controls);
const exit=document.createElement('div');exit.className='tv-exit';exit.hidden=true;exit.setAttribute('role','dialog');exit.setAttribute('aria-modal','true');exit.setAttribute('aria-labelledby','tv-exit-title');
const panel=document.createElement('section'),title=document.createElement('h2');title.id='tv-exit-title';title.textContent=text.exit;
const cancel=button('tv-exit-cancel',text.no),confirm=button('tv-exit-confirm',text.yes);panel.append(title,cancel,confirm);exit.append(panel);document.body.append(exit);
// Same 1280-wide design canvas as the native TV runners. Chromium 79 supports
// zoom; preserve the actual aspect ratio and native directional-key geometry.
function resizeCanvas(){document.documentElement.style.zoom=String(innerWidth/1280);}
resizeCanvas();window.addEventListener('resize',resizeCanvas);
const artworkUrls=new Set(),artworkCache=new Map();let artworkGeneration=0;
function clearArtwork(){artworkGeneration++;for(const url of artworkUrls)URL.revokeObjectURL(url);artworkUrls.clear();artworkCache.clear();}
async function artwork(node,item,type){
 if(!(type==='poster'?item.hasPoster:item.hasBackdrop))return;
 const generation=artworkGeneration,key=item.id+'/'+type;
 let pending=artworkCache.get(key);
 if(!pending){
  pending=(async()=>{
   const path='/api/artwork/'+encodeURIComponent(item.id)+'/'+type,native=window.opxTvClient;
   const url=native?native.address+path.replace('/api/','/tv-api/'):path;
   try{
    const response=await fetch(url,{headers:native?{'X-OpenPlayX-TV':'1',Authorization:'Bearer '+native.token}:{},credentials:native?'omit':'same-origin',cache:'no-store'});
    if(!response.ok)return null;
    const blob=await response.blob();if(generation!==artworkGeneration)return null;
    const src=URL.createObjectURL(blob);artworkUrls.add(src);return src;
   }catch{return null;}
  })();
  artworkCache.set(key,pending);
 }
 const src=await pending;
 if(src&&generation===artworkGeneration&&node.isConnected){const img=document.createElement('img');img.alt='';img.src=src;node.prepend(img);}
}
const detail=document.createElement('section');detail.className='tv-detail';detail.hidden=true;detail.setAttribute('role','dialog');detail.setAttribute('aria-modal','true');detail.setAttribute('aria-labelledby','tv-detail-title');document.body.append(detail);
let detailOrigin=null,detailPlay=null;
function closeDetail(){detail.hidden=true;detail.textContent='';document.documentElement.classList.remove('detail-open');focus(detailOrigin);detailPlay=null;}
function openDetail(selection){
 const item=selection.item;detailOrigin=selection.trigger;detailPlay=selection.play;detail.textContent='';
 const art=document.createElement('div');art.className='tv-detail-art';
 const scrim=document.createElement('div');scrim.className='tv-detail-scrim';
 const content=document.createElement('div');content.className='tv-detail-content';
 const back=button('tv-detail-back',zh?'返回':'Back');back.onclick=closeDetail;
 const info=document.createElement('div');info.className='tv-detail-info';
 const title=document.createElement('h1');title.id='tv-detail-title';title.textContent=item.title;
 const facts=document.createElement('div');facts.className='tv-detail-facts';facts.textContent=[item.year,item.name.split('.').pop().toUpperCase(),item.rating?'★ '+item.rating:''].filter(Boolean).join('    ·    ');
 const overview=document.createElement('p');overview.textContent=item.overview||'';
 const play=button('tv-detail-play',item.positionMs>0?(zh?'继续观看':'Continue watching'):(zh?'播放':'Play'));play.className='primary tv-detail-play';play.onclick=()=>{if(detailPlay)detailPlay();};
 const filename=document.createElement('div');filename.className='tv-detail-file';filename.textContent=item.name;
 info.append(title,facts,overview,play,filename);content.append(back,info);detail.append(art,scrim,content);detail.hidden=false;document.documentElement.classList.add('detail-open');artwork(art,item,'backdrop');focus(play);
}
document.addEventListener('opx:select',e=>{e.preventDefault();openDetail(e.detail);});
const featured=document.createElement('section');featured.className='tv-featured';featured.hidden=true;
const watchingTitle=document.createElement('h2');watchingTitle.className='tv-shelf-title';watchingTitle.textContent=zh?'继续观看':'Continue watching';watchingTitle.hidden=true;
const watching=document.createElement('div');watching.className='tv-watching';watching.hidden=true;
const libraryTitle=document.createElement('h2');libraryTitle.className='tv-shelf-title';libraryTitle.textContent=zh?'媒体库':'Library';libraryTitle.hidden=true;
$('grid').before(featured,watchingTitle,watching,libraryTitle);
let loadedItems=[];
document.addEventListener('opx:library',e=>{
 if(!e.detail.append){clearArtwork();loadedItems=[];watching.textContent='';}
 loadedItems=loadedItems.concat(e.detail.items||[]);
 const tiles=Array.from($('grid').children);
 (e.detail.items||[]).forEach((item,i)=>{const tile=tiles[tiles.length-(e.detail.items||[]).length+i];if(tile)artwork(tile.querySelector('.cover'),item,'poster');});
 const resume=loadedItems.filter(i=>i.positionMs>0);watching.textContent='';watching.hidden=watchingTitle.hidden=!resume.length;
 resume.forEach(item=>{const original=tiles[loadedItems.indexOf(item)];if(!original)return;const clone=original.cloneNode(true);clone.querySelectorAll('img').forEach(i=>i.remove());clone.onclick=()=>{original.focus();original.click();};watching.append(clone);artwork(clone.querySelector('.cover'),item,'backdrop');});
 featured.hidden=!!resume.length||!loadedItems.length;featured.textContent='';
 if(!featured.hidden){const item=loadedItems[0],info=document.createElement('div');info.className='tv-featured-info';const label=document.createElement('div');label.className='eyebrow';label.textContent=zh?'最近添加':'Recently added';const title=document.createElement('h1');title.textContent=item.title;const summary=document.createElement('p');summary.textContent=item.overview||'';const more=button('tv-home-featured',zh?'查看详情':'View details');more.className='primary';more.onclick=()=>{tiles[0].focus();tiles[0].click();};info.append(label,title,summary,more);featured.append(info);artwork(featured,item,'backdrop');}
 libraryTitle.hidden=!loadedItems.length;
});
document.addEventListener('opx:authenticated',e=>{if(!e.detail.ok){closeDetail();clearArtwork();}});

let origin=null,exitOrigin=null,preview=null;
function focus(node){if(node&&!node.disabled&&node.getClientRects().length){node.focus();node.scrollIntoView({block:'nearest',inline:'nearest'});}}
function candidates(){const root=!exit.hidden?exit:!$('player').hidden?$('player'):!detail.hidden?detail:document;return Array.from(root.querySelectorAll('button,input,select,a[href]')).filter(n=>!n.disabled&&n.tabIndex!==-1&&n.getClientRects().length);}
function first(){focus(candidates()[0]);}
function move(dx,dy){const nodes=candidates(),active=document.activeElement;if(!nodes.includes(active)){first();return;}const a=active.getBoundingClientRect(),ax=a.left+a.width/2,ay=a.top+a.height/2;let best=null,score=Infinity;
 for(const n of nodes){if(n===active)continue;const b=n.getBoundingClientRect(),x=b.left+b.width/2-ax,y=b.top+b.height/2-ay;const forward=dx?x*dx:y*dy;if(forward<=1)continue;const across=Math.abs(dx?y:x),value=forward+across*3;if(value<score){best=n;score=value;}}
 focus(best);
}
function seconds(value){const t=Math.floor(value||0);return Math.floor(t/60)+':'+String(t%60).padStart(2,'0');}
function update(){const duration=Number.isFinite(video.duration)?video.duration:0;const position=preview===null?video.currentTime:preview;seek.textContent=seconds(position)+' / '+seconds(duration)+(preview===null?'':' · '+text.hint);seek.setAttribute('aria-valuemax',String(Math.floor(duration)));seek.setAttribute('aria-valuenow',String(Math.floor(position||0)));seek.setAttribute('aria-valuetext',seek.textContent);toggle.setAttribute('aria-pressed',String(!video.paused));}
function change(delta){if(!Number.isFinite(video.duration)||video.duration<=0)return;preview=Math.max(0,Math.min(video.duration,(preview===null?video.currentTime:preview)+delta));update();}
function commit(){if(preview===null)return;try{video.currentTime=preview;}catch{$('message').textContent=text.error;}preview=null;update();}
function togglePlayback(){if($('player').hidden)return;if(video.paused)video.play().catch(()=>{$('message').textContent=zh?'无法播放此媒体。':'Unable to play this media.';});else video.pause();}
toggle.onclick=togglePlayback;seek.onclick=commit;stop.onclick=()=>$('close-player').click();
video.addEventListener('timeupdate',update);video.addEventListener('loadedmetadata',update);video.addEventListener('play',update);video.addEventListener('pause',update);
seek.addEventListener('blur',()=>{preview=null;update();});
function dismissExit(){exit.hidden=true;focus(exitOrigin);}
cancel.onclick=dismissExit;confirm.onclick=()=>{try{if(samsung&&window.tizen&&tizen.application){tizen.application.getCurrentApplication().exit();return;}}catch{}window.close();};
function back(){if(!exit.hidden){dismissExit();return;}if(preview!==null){preview=null;update();return;}if(!$('player').hidden){$('close-player').click();return;}if(!detail.hidden){closeDetail();return;}exitOrigin=document.activeElement;exit.hidden=false;focus(cancel);}
document.addEventListener('opx:authenticated',e=>focus(e.detail.ok?$('logout'):$('device')));
document.addEventListener('opx:library',()=>{if($('player').hidden&&(document.activeElement===document.body||document.activeElement===$('logout')||!document.activeElement.getClientRects().length))focus($('grid').querySelector('button')||$('search'));});
document.addEventListener('opx:player-opened',e=>{origin=e.detail.trigger;preview=null;document.documentElement.classList.add('playing');focus(toggle);update();});
document.addEventListener('opx:player-closed',()=>{document.documentElement.classList.remove('playing');preview=null;if(!$('pair').hidden)focus($('device'));else if(!detail.hidden)focus($('tv-detail-play'));else if(origin&&origin.isConnected)focus(origin);else first();origin=null;});
document.addEventListener('visibilitychange',()=>{if(document.hidden)video.pause();});
window.addEventListener('keydown',e=>{const code=e.keyCode;const key=e.key&&e.key!=='Unidentified'?e.key:({13:'Enter',37:'ArrowLeft',38:'ArrowUp',39:'ArrowRight',40:'ArrowDown'})[code];
 if(code===461||code===10009||key==='Escape'||(key==='Backspace'&&document.activeElement.tagName!=='INPUT')){e.preventDefault();if(!e.repeat)back();return;}
 const active=document.activeElement,isInput=active.tagName==='INPUT';
 if(key==='Tab'){e.preventDefault();const nodes=candidates(),i=nodes.indexOf(active);focus(nodes[(i+(e.shiftKey?-1:1)+nodes.length)%nodes.length]);return;}
 if((code===415||code===19||code===179||code===10252||code===413||code===412||code===417)&&!$('player').hidden){e.preventDefault();if(e.repeat)return;if(code===415)video.play().catch(()=>{});else if(code===19)video.pause();else if(code===413)$('close-player').click();else if(code===412||code===417){change(code===412?-10:10);commit();}else togglePlayback();return;}
 if(active.tagName==='SELECT'&&(key==='ArrowUp'||key==='ArrowDown'||key==='Enter'))return;
 if(active===seek&&(key==='ArrowLeft'||key==='ArrowRight')){e.preventDefault();change(key==='ArrowLeft'?-10:10);return;}
 if(key==='ArrowUp'||key==='ArrowDown'||(!isInput&&(key==='ArrowLeft'||key==='ArrowRight'))){e.preventDefault();move(key==='ArrowLeft'?-1:key==='ArrowRight'?1:0,key==='ArrowUp'?-1:key==='ArrowDown'?1:0);return;}
 if(key==='Enter'&&!isInput){e.preventDefault();if(!e.repeat&&candidates().includes(active))active.click();}
});
first();
})();
''';
