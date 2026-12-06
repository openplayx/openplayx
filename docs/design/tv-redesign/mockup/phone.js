// iPhone screens (390×844 pt, landscape player 844×390). Conventions from the iPhone Apple TV app
// reconstruction (learn-app i01–i21): full-bleed hero, large titles, floating glass tab bar with a
// separate search button, glass circle controls in the player, "…" menu with sub-menus.
Object.assign(I, {
  x:'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round"><path d="M6 6l12 12M18 6 6 18"/></svg>',
  back:'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round"><path d="m15 5-7 7 7 7"/></svg>',
  down:'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round"><path d="m6 9 6 6 6-6"/></svg>',
  more:'<svg viewBox="0 0 24 24" fill="currentColor"><circle cx="5.5" cy="12" r="2"/><circle cx="12" cy="12" r="2"/><circle cx="18.5" cy="12" r="2"/></svg>',
  pip:'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="5" width="18" height="14" rx="2.5"/><rect x="12" y="11" width="6.5" height="5" rx="1" fill="currentColor"/></svg>',
  airplay:'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M7 17H5a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2v9a2 2 0 0 1-2 2h-2"/><path d="m12 15 5 6H7z" fill="currentColor"/></svg>',
  vol:'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 9.5v5h3.5L12 18V6L7.5 9.5z" fill="currentColor"/><path d="M15.5 9q2 3 0 6M18 6.5q4.5 5.5 0 11"/></svg>',
  pause:'<svg viewBox="0 0 24 24" fill="currentColor"><rect x="6" y="4.5" width="4" height="15" rx="1.2"/><rect x="14" y="4.5" width="4" height="15" rx="1.2"/></svg>',
  r10:'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M5 12a7 7 0 1 0 2.3-5.2"/><path d="M7 3v4h4" stroke-linecap="round"/><text x="12" y="15.2" font-size="7.5" font-weight="700" text-anchor="middle" fill="currentColor" stroke="none" font-family="-apple-system">10</text></svg>',
  f10:'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M19 12a7 7 0 1 1-2.3-5.2"/><path d="M17 3v4h-4" stroke-linecap="round"/><text x="12" y="15.2" font-size="7.5" font-weight="700" text-anchor="middle" fill="currentColor" stroke="none" font-family="-apple-system">10</text></svg>',
  mic:'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="9" y="3" width="6" height="11" rx="3"/><path d="M5.5 11a6.5 6.5 0 0 0 13 0M12 17.5V21"/></svg>',
  up:'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round"><path d="M12 19V5M6 11l6-6 6 6"/></svg>',
  sync:'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 8a8 8 0 0 0-14.6-2M4 16a8 8 0 0 0 14.6 2"/><path d="M5 2v4h4M19 22v-4h-4"/></svg>',
  qr:'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3.5" y="3.5" width="6.5" height="6.5" rx="1"/><rect x="14" y="3.5" width="6.5" height="6.5" rx="1"/><rect x="3.5" y="14" width="6.5" height="6.5" rx="1"/><path d="M14 14h3v3h-3zM18 18h2.5v2.5H18z" fill="currentColor"/></svg>',
  server:'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3.5" y="4" width="17" height="7" rx="2"/><rect x="3.5" y="13" width="17" height="7" rx="2"/><path d="M7 7.5h.01M7 16.5h.01" stroke-linecap="round" stroke-width="3"/></svg>',
  cloud:'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M7 18a4.5 4.5 0 0 1-.6-9A6 6 0 0 1 18 8.5 4.8 4.8 0 0 1 17.5 18z"/></svg>',
  dl:'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M12 4v11M7 10.5l5 5 5-5M5 20h14"/></svg>',
  jelly:'<svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 3c-2.6 0-9.5 12.6-8.2 15.2 1.3 2.6 15.1 2.6 16.4 0C21.5 15.6 14.6 3 12 3zm0 5.4c1.6 0 4.7 6 4 7.3-.6 1.3-7.4 1.3-8 0-.7-1.3 2.4-7.3 4-7.3z"/></svg>',
  user:'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="8.5" r="4"/><path d="M4.5 20.5a7.5 7.5 0 0 1 15 0"/></svg>',
  spark:'<svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 2.5l1.9 5.6 5.6 1.9-5.6 1.9L12 17.5l-1.9-5.6L4.5 10l5.6-1.9zM18.5 15l.9 2.6 2.6.9-2.6.9-.9 2.6-.9-2.6-2.6-.9 2.6-.9z"/></svg>',
  palette:'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 3a9 9 0 1 0 0 18c1.2 0 1.8-.9 1.4-2-.5-1.3.4-2.5 1.8-2.5H18a3 3 0 0 0 3-3C21 7.6 17 3 12 3z"/><circle cx="7.5" cy="11" r="1.2" fill="currentColor"/><circle cx="10.5" cy="7.2" r="1.2" fill="currentColor"/><circle cx="15" cy="7.5" r="1.2" fill="currentColor"/></svg>',
  info2:'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="9"/><path d="M12 11v6M12 7.2v.6"/></svg>',
  plusc:'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"><path d="M12 6v12M6 12h12"/></svg>',
});
const sz=(svg,n,extra='')=>svg.replace('<svg',`<svg style="width:${n}px;height:${n}px;${extra}"`);
const statusBar=(t='9:41')=>`<div class="sb"><span>${t}</span><span class="r"><svg width="18" height="12" viewBox="0 0 18 12" fill="#fff"><rect x="0" y="8" width="3" height="4" rx="1"/><rect x="5" y="5.5" width="3" height="6.5" rx="1"/><rect x="10" y="3" width="3" height="9" rx="1"/><rect x="15" y="0" width="3" height="12" rx="1"/></svg><svg width="17" height="12" viewBox="0 0 17 12" fill="#fff"><path d="M8.5 2.2c2.4 0 4.6.9 6.3 2.5l1.2-1.3A10.5 10.5 0 0 0 8.5.4 10.5 10.5 0 0 0 1 3.4l1.2 1.3a9 9 0 0 1 6.3-2.5zm0 3.5c1.4 0 2.8.5 3.8 1.5l1.2-1.3a7.2 7.2 0 0 0-10 0l1.2 1.3c1-1 2.4-1.5 3.8-1.5zm0 3.4L6.5 11 8.5 12l2-1z"/></svg><span class="bat"><i></i></span></span></div>`;
const tabBar=(on)=>`<div class="tabbar"><div class="tabs gl">${[['首页',I.home],['来源',I.folder],['问问',I.chat],['设置',I.gear]].map(([l,ic])=>`<div class="t${l===on?' on':''}">${ic}${l}</div>`).join('')}</div><div class="s gc gl">${sz(I.search,22)}</div></div>`;
const cwCard=(i,x,y,w,h,label,p,extra='')=>`<div class="c" style="left:${x}px;top:${y}px;width:${w}px;height:${h}px;background-image:url(${A}still${i}.jpg);${extra}"><div class="cap">${sz(I.play,11)}<span class="pg" style="width:28px"><i style="width:${p}%"></i></span>${label}</div></div>`;
const posterC=(i,x,y,w,h,r=8)=>`<div class="c" style="left:${x}px;top:${y}px;width:${w}px;height:${h}px;background-image:url(${A}poster${i}.jpg);border-radius:${r}px"></div>`;
const chevR=sz(I.chev,13);

Object.assign(screens,{
'phone-home':()=>`<div class="ph">
 ${statusBar()}
 <div class="abs" style="left:0;top:0;width:390px;height:540px;overflow:hidden"><div class="bg" style="background-image:url(${A}backdrop4.jpg);background-position:58% center"></div>
  <div class="bg" style="background:linear-gradient(180deg,rgba(0,0,0,.45) 0%,transparent 22%,transparent 46%,rgba(0,0,0,.6) 74%,#000 100%)"></div></div>
 <div class="abs" style="left:20px;top:58px" class="lt"><span class="lt">首页</span></div>
 <div class="abs gc gl" style="right:18px;top:62px;width:36px;height:36px">${sz(I.user,19)}</div>
 <div class="abs" style="left:0;right:0;top:332px;text-align:center">
  <div style="font-size:11px;font-weight:700;letter-spacing:.06em;color:#ffffffc0">片库精选 · 随机</div>
  <img src="${A}logo4.png" style="display:block;height:70px;margin:10px auto 8px">
  <div style="font-size:13px;color:#d8d8dc">电影 · 冒险 · 2024 · 1 小时 58 分 · <b style="border:1px solid #fff9;border-radius:3px;padding:0 3px;font-size:10px">4K</b></div>
  <div style="display:flex;gap:10px;justify-content:center;margin-top:16px"><span class="pill w" style="height:46px;width:200px;font-size:17px">${sz(I.play,17)}播放</span><span class="gc gl" style="width:46px;height:46px">${sz(I.info,22)}</span></div>
  <div class="dt" style="justify-content:center;margin-top:16px"><i></i><i class="on"></i><i></i><i></i><i></i></div>
 </div>
 <div class="abs sec" style="left:20px;top:556px">继续观看${I.chev}</div>
 ${cwCard(1,20,590,272,153,'还剩 52 分钟',35)}${cwCard(2,302,590,272,153,'S1 · E3',60)}
 <div class="abs" style="left:0;right:0;bottom:0;height:130px;background:linear-gradient(0deg,#000 30%,transparent)"></div>
 ${tabBar('首页')}
</div>`,
'phone-home-rows':()=>`<div class="ph" style="background:#000">
 <div class="abs sec" style="left:20px;top:112px">最近添加${I.chev}</div>
 ${[0,1,2,3].map(j=>posterC((j+2)%8,20+j*124,146,114,171)).join('')}
 <div class="abs sec" style="left:20px;top:340px">剧集${I.chev}</div>
 ${[0,1].map(j=>`<div class="c" style="left:${20+j*282}px;top:374px;width:270px;height:152px;background-image:url(${A}backdrop${(j+1)%8}.jpg)"><img src="${A}logo${(j+1)%8}.png" style="position:absolute;left:12px;bottom:12px;height:34px"></div>`).join('')}
 <div class="abs sec" style="left:20px;top:548px">按来源浏览</div>
 ${[['家庭 NAS','1,284',I.server,'#3a6df0'],['Jellyfin','326',I.jelly,'#8a4df5'],['阿里云盘','812',I.cloud,'#ff7a1a']].map(([l,n,ic,c],j)=>`<div class="abs" style="left:${20+j*122}px;top:582px;width:112px;height:112px;border-radius:18px;background:linear-gradient(150deg,${c},${c}88);padding:12px;display:flex;flex-direction:column;justify-content:space-between">${sz(ic,26)}<div><div style="font-size:14px;font-weight:700">${l}</div><div style="font-size:11px;color:#ffffffc0">${n} 个视频</div></div></div>`).join('')}
 <div class="abs" style="left:0;top:0;right:0;height:104px;background:linear-gradient(180deg,rgba(0,0,0,.92) 60%,rgba(0,0,0,0))"></div>
 ${statusBar()}
 <div class="abs" style="left:0;right:0;top:58px;text-align:center;font-size:17px;font-weight:600">首页</div>
 <div class="abs gc gl" style="right:18px;top:52px;width:36px;height:36px">${sz(I.user,19)}</div>
 <div class="abs" style="left:0;right:0;bottom:0;height:130px;background:linear-gradient(0deg,#000 30%,transparent)"></div>
 ${tabBar('首页')}
</div>`,
'phone-detail':()=>`<div class="ph">
 <div class="abs" style="left:0;top:0;width:390px;height:470px;overflow:hidden"><div class="bg" style="background-image:url(${A}backdrop1.jpg);background-position:40% center"></div><div class="bg" style="background:linear-gradient(180deg,rgba(0,0,0,.35),transparent 25%,transparent 45%,#000 100%)"></div></div>
 ${statusBar()}
 <div class="abs gc gl" style="left:16px;top:54px;width:40px;height:40px">${sz(I.back,20)}</div>
 <div class="abs gc gl" style="right:16px;top:54px;width:40px;height:40px">${sz(I.more,20)}</div>
 <div class="abs" style="left:0;right:0;top:300px;text-align:center"><img src="${A}logo1.png" style="height:80px"><div style="font-size:13px;color:#d0d0d4;margin-top:6px">剧集 · 悬疑 · 2025 · 2 季 · ★ 8.6</div></div>
 <div class="abs" style="left:20px;right:20px;top:428px"><span class="pill w" style="height:50px;width:100%;font-size:17px">${sz(I.play,17)}继续播放 S1 · E3</span>
  <div style="display:flex;align-items:center;gap:10px;margin-top:10px;font-size:12px;color:#a0a0a6;justify-content:center"><span class="pg" style="width:90px"><i style="width:40%"></i></span>还剩 38 分钟</div></div>
 <div class="abs" style="left:20px;right:20px;top:526px;display:flex;justify-content:space-around">${[['版本',I.layers,'4K HDR'],['同步记录',I.sync,''],['字幕',I.sub,'中文'],['来源',I.folder,'NAS']].map(([l,ic,v])=>`<div style="text-align:center;width:76px"><span class="gc" style="width:46px;height:46px;background:#ffffff1a">${sz(ic,21)}</span><div style="font-size:11px;margin-top:5px">${l}</div><div style="font-size:10px;color:#8e8e93">${v}</div></div>`).join('')}</div>
 <p class="abs" style="left:20px;right:20px;top:628px;font-size:14px;line-height:1.45;color:#c4c4c8">风暴季来临前，灯塔看守人收到一封寄往二十年前的信。北岸小镇的每个人，似乎都在守着同一个秘密。<b style="color:#fff">更多</b></p>
 <div class="abs" style="left:20px;top:708px;display:flex;align-items:center;gap:6px;font-size:20px;font-weight:700">第 1 季${sz(I.down,16,'opacity:.7')}</div>
 ${[0,1].map(j=>`<div class="c" style="left:${20+j*232}px;top:744px;width:220px;height:124px;background-image:url(${A}ep${j}.jpg)">${j===0?'<div class="cap"><span class="pg" style="width:200px"><i style="width:100%"></i></span></div>':''}</div>`).join('')}
</div>`,
'phone-player':()=>`<div class="ph land">
 <div class="bg" style="background-image:url(${A}backdrop2.jpg)"></div>
 <div class="bg" style="background:linear-gradient(180deg,rgba(0,0,0,.5),transparent 28%,transparent 60%,rgba(0,0,0,.7))"></div>
 <div class="abs gc gl" style="left:56px;top:18px;width:40px;height:40px">${sz(I.x,18)}</div>
 <div class="abs gl" style="left:104px;top:18px;height:40px;border-radius:20px;display:flex;align-items:center;gap:22px;padding:0 18px">${sz(I.pip,20)}${sz(I.airplay,20)}</div>
 <div class="abs gc gl" style="right:56px;top:18px;width:40px;height:40px">${sz(I.vol,20)}</div>
 <div class="abs" style="left:0;right:0;top:158px;display:flex;justify-content:center;align-items:center;gap:44px">
  <span class="gc gl" style="width:56px;height:56px">${sz(I.r10,30)}</span><span class="gc gl" style="width:76px;height:76px">${sz(I.pause,34)}</span><span class="gc gl" style="width:56px;height:56px">${sz(I.f10,30)}</span></div>
 <div class="abs" style="left:58px;top:282px"><div style="font-size:12px;color:#d0d0d4">电影 · 家庭 NAS · 4K HDR</div><div style="font-size:20px;font-weight:700">夜航者</div></div>
 <div class="abs gc gl" style="right:56px;top:286px;width:38px;height:38px">${sz(I.more,20)}</div>
 <div class="abs gl" style="left:56px;right:56px;top:334px;height:36px;border-radius:18px;display:flex;align-items:center;gap:12px;padding:0 16px;font-size:12px;font-variant-numeric:tabular-nums"><span>51:06</span><span class="pg" style="flex:1;height:5px"><i style="width:42%"></i></span><span style="color:#c8c8cc">-1:10:52</span></div>
</div>`,
'phone-player-menu':()=>`<div class="ph land">
 <div class="bg" style="background-image:url(${A}backdrop2.jpg);filter:brightness(.75)"></div>
 <div class="bg" style="background:linear-gradient(180deg,rgba(0,0,0,.5),transparent 28%,transparent 60%,rgba(0,0,0,.7))"></div>
 <div class="abs gc gl" style="left:56px;top:18px;width:40px;height:40px">${sz(I.x,18)}</div>
 <div class="abs gl" style="left:104px;top:18px;height:40px;border-radius:20px;display:flex;align-items:center;gap:22px;padding:0 18px">${sz(I.pip,20)}${sz(I.airplay,20)}</div>
 <div class="abs" style="left:58px;top:282px"><div style="font-size:12px;color:#d0d0d4">电影 · 家庭 NAS · 4K HDR</div><div style="font-size:20px;font-weight:700">夜航者</div></div>
 <div class="abs gl" style="left:56px;right:56px;top:334px;height:36px;border-radius:18px;display:flex;align-items:center;gap:12px;padding:0 16px;font-size:12px"><span>51:06</span><span class="pg" style="flex:1;height:5px"><i style="width:42%"></i></span><span style="color:#c8c8cc">-1:10:52</span></div>
 <div class="menu gl-dark" style="right:56px;top:24px;width:300px">
  <div class="mh2">${sz(I.sub,19)}字幕<span style="margin-left:auto">${sz(I.down,16)}</span></div>
  <div class="mi2"><span class="k">✓</span>中文（简体） · 内嵌</div>
  <div class="mi2" style="background:#ffffff1a"><span class="k"></span>English · SRT</div>
  <div class="mi2"><span class="k"></span>关闭</div>
  <div class="sep"></div>
  <div class="mi2"><span class="k"></span>在线搜索字幕<span class="v">${chevR}</span></div>
  <div class="mi2"><span class="k"></span>样式与时间偏移<span class="v">${chevR}</span></div>
 </div>
</div>`,
'phone-player-options':()=>`<div class="ph land">
 <div class="bg" style="background-image:url(${A}backdrop2.jpg);filter:brightness(.75)"></div>
 <div class="bg" style="background:linear-gradient(180deg,rgba(0,0,0,.5),transparent 28%,transparent 60%,rgba(0,0,0,.7))"></div>
 <div class="abs gc gl" style="left:56px;top:18px;width:40px;height:40px">${sz(I.x,18)}</div>
 <div class="abs" style="left:58px;top:282px"><div style="font-size:12px;color:#d0d0d4">电影 · 家庭 NAS · 4K HDR</div><div style="font-size:20px;font-weight:700">夜航者</div></div>
 <div class="abs gl" style="left:56px;right:56px;top:334px;height:36px;border-radius:18px;display:flex;align-items:center;gap:12px;padding:0 16px;font-size:12px"><span>51:06</span><span class="pg" style="flex:1;height:5px"><i style="width:42%"></i></span><span style="color:#c8c8cc">-1:10:52</span></div>
 <div class="menu gl-dark" style="right:56px;top:40px;width:280px">
  ${[['倍速',I.speed,'1×'],['音频',I.audio,'英语 5.1'],['字幕',I.sub,'中文'],['版本',I.layers,'4K HDR'],['画面',I.pip,'自适应']].map(([l,ic,v])=>`<div class="mi2">${sz(ic,19)}${l}<span class="v">${v} ${chevR}</span></div>`).join('')}
 </div>
 <div class="abs gc" style="right:56px;top:286px;width:38px;height:38px;background:#f5f5f7;color:#111">${sz(I.more,20)}</div>
</div>`,
'phone-sources':()=>`<div class="ph" style="background:#000">
 ${statusBar()}
 <div class="abs lt" style="left:20px;top:96px">来源</div>
 <div class="abs gc gl" style="right:18px;top:54px;width:36px;height:36px">${sz(I.plusc,20)}</div>
 <div class="abs" style="left:16px;right:16px;top:156px">
  <div class="grp">${[['家庭 NAS','SMB · 1,284 个视频',I.server,'#3a6df0','已连接'],['Jellyfin','2 个媒体库 · 326 个视频',I.jelly,'#8a4df5','已连接'],['阿里云盘','扫描中 · 62%',I.cloud,'#ff7a1a',''],['本机下载','18 个视频',I.dl,'#30b158','']].map(([l,s,ic,c,v],i)=>`<div class="row" style="min-height:64px"><span class="ico" style="background:${c}">${ic}</span><div><div>${l}</div><div class="sub" style="margin-top:2px">${s}</div>${i===2?'<div class="pg" style="width:150px;margin-top:6px;background:#ffffff26"><i style="width:62%;background:#ff9f0a"></i></div>':''}</div><span class="v">${v}${chevR}</span></div>`).join('')}</div>
  <div class="gh" style="margin-top:26px">添加</div>
  <div class="grp">${[['添加来源',I.plusc,'#ff9f0a','SMB · WebDAV · Jellyfin · 网盘'],['扫码连接电视或电脑',I.qr,'#636366','']].map(([l,ic,c,v])=>`<div class="row"><span class="ico" style="background:${c}">${ic}</span>${l}<span class="v">${chevR}</span></div>`).join('')}</div>
  <div class="gf">手机上添加的来源会通过空间同步到你的电视和电脑。</div>
  <div class="gh" style="margin-top:22px">片库</div>
  <div class="grp"><div class="row noi">重新扫描全部来源<span class="v">10 分钟前</span></div><div class="row noi">扫描的文件类型<span class="v">视频 · 字幕 ${chevR}</span></div></div>
 </div>
 <div class="abs" style="left:0;right:0;bottom:0;height:130px;background:linear-gradient(0deg,#000 30%,transparent)"></div>
 ${tabBar('来源')}
</div>`,
'phone-ask':()=>`<div class="ph" style="background:#000">
 ${statusBar()}
 <div class="abs lt" style="left:20px;top:96px">问问</div>
 <div class="abs gc gl" style="right:18px;top:54px;width:36px;height:36px">${sz(I.more,20)}</div>
 <div class="abs" style="right:16px;top:162px;max-width:270px;background:#3a3a3c;border-radius:20px 20px 6px 20px;padding:10px 14px;font-size:15px;line-height:1.4">今晚想看部悬疑片，两个小时以内</div>
 <div class="abs" style="left:16px;top:222px;width:330px;font-size:15px;line-height:1.5;color:#e8e8ec"><div style="display:flex;align-items:center;gap:6px;color:#ff9f0a;font-size:12px;font-weight:700;margin-bottom:6px">${sz(I.spark,14)}问问</div>你的片库里有 3 部符合：</div>
 ${[[1,'北岸灯塔','剧集 · 悬疑 · 每集 48 分钟','看到 S1·E3'],[6,'第七个冬天','电影 · 悬疑 · 1 小时 52 分','未看'],[2,'夜航者','电影 · 惊悚 · 2 小时','看过 42%']].map(([i,t,m,s],j)=>`<div class="abs" style="left:16px;right:16px;top:${290+j*96}px;height:86px;border-radius:16px;background:#1c1c1e;display:flex;align-items:center;gap:12px;padding:0 12px 0 8px"><div style="width:48px;height:70px;border-radius:7px;background:url(${A}poster${i}.jpg) center/cover;flex:none"></div><div style="flex:1;min-width:0"><div style="font-size:15px;font-weight:600">${t}</div><div class="sub">${m}</div><div style="font-size:12px;color:#ff9f0a;margin-top:2px">${s}</div></div><span class="gc" style="width:34px;height:34px;background:#f5f5f7;color:#111">${sz(I.play,15)}</span></div>`).join('')}
 <div class="abs" style="left:16px;top:584px;display:flex;gap:8px">${['只要电影','换一批','推荐给全家'].map(t=>`<span class="pill" style="height:32px;padding:0 14px;font-size:13px;background:#ffffff14;font-weight:500">${t}</span>`).join('')}</div>
 <div class="abs gl" style="left:16px;right:16px;bottom:100px;height:48px;border-radius:24px;display:flex;align-items:center;padding:0 6px 0 18px;color:#8e8e93;font-size:15px">问问片库、字幕或播放问题…<span style="margin-left:auto;display:flex;gap:6px"><span class="gc" style="width:36px;height:36px;color:#fff">${sz(I.mic,20)}</span><span class="gc" style="width:36px;height:36px;background:#ff9f0a;color:#fff">${sz(I.up,18)}</span></span></div>
 ${tabBar('问问')}
</div>`,
'phone-settings':()=>`<div class="ph" style="background:#000">
 ${statusBar()}
 <div class="abs lt" style="left:20px;top:96px">设置</div>
 <div class="abs" style="left:16px;right:16px;top:150px">
  <div class="grp"><div class="row" style="min-height:76px"><span class="gc" style="width:52px;height:52px;background:linear-gradient(135deg,#ff9f0a,#ff375f);font-weight:800;font-size:22px">Z</span><div><div style="font-size:18px;font-weight:600">平台账户</div><div class="sub">已登录 · 家庭空间 3 台设备</div></div><span class="v">${chevR}</span></div></div>
  <div class="gh" style="margin-top:22px">共享与同步</div>
  <div class="grp">
   <div class="row"><span class="ico" style="background:#30b158">${I.sync}</span>同步观看记录<span class="sw"></span></div>
   <div class="row"><span class="ico" style="background:#3a6df0">${I.folder}</span>同步来源<span class="sw"></span></div>
   <div class="row"><span class="ico" style="background:#636366">${I.user}</span>空间成员<span class="v">3 人 ${chevR}</span></div></div>
  <div class="gh" style="margin-top:22px">播放</div>
  <div class="grp">
   <div class="row"><span class="ico" style="background:#ff375f">${I.play}</span>播放内核<span class="v">自动 ${chevR}</span></div>
   <div class="row"><span class="ico" style="background:#8a4df5">${I.sub}</span>字幕语言<span class="v">中文 ${chevR}</span></div>
   <div class="row"><span class="ico" style="background:#ff7a1a">${I.speed}</span>跳过片头片尾<span class="sw off"></span></div></div>
  <div class="gh" style="margin-top:22px">通用</div>
  <div class="grp">
   <div class="row"><span class="ico" style="background:#5856d6">${I.palette}</span>外观<span class="v">跟随系统 ${chevR}</span></div>
   <div class="row"><span class="ico" style="background:#8e8e93">${I.info2}</span>关于<span class="v">${chevR}</span></div></div>
 </div>
 <div class="abs" style="left:0;right:0;bottom:0;height:130px;background:linear-gradient(0deg,#000 30%,transparent)"></div>
 ${tabBar('设置')}
</div>`,
});
