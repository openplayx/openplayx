// Desktop screens (Mac window 1440×900 pt). Conventions from the Mac Apple TV app reconstruction
// (learn-app m01–m20): full-height sidebar flush with the window edge (rounded only where the window
// corner is, straight divider on the right), search as the first item, edge-to-edge hero in the content
// area, rows below; player as a full-window overlay with glass pills and popover menus.
const tl=`<div class="tl"><i style="background:#ff5f57"></i><i style="background:#febc2e"></i><i style="background:#28c840"></i></div>`;
const sidebar=(on)=>`<div class="side">
 <div class="it">${I.search}搜索<span class="kbd">⌘K</span></div>
 ${[['首页',I.home],['电影',I.film],['剧集',I.tvs]].map(([l,ic])=>`<div class="it${l===on?' on':''}">${ic}${l}</div>`).join('')}
 <div class="hd">来源</div>
 ${[['家庭 NAS',I.server,'#30d158'],['Jellyfin',I.jelly,'#30d158'],['阿里云盘',I.cloud,'#ff9f0a'],['本机下载',I.dl,'']].map(([l,ic,c])=>`<div class="it${l===on?' on':''}">${ic}${l}${c?`<span class="dotc" style="background:${c}"></span>`:''}</div>`).join('')}
 <div class="it${on==='来源'?' on':''}" style="color:#9a9aa0">${I.plusc.replace('currentColor','#9a9aa0')}管理来源</div>
 <div class="hd">OpenPlayX</div>
 ${[['问问',I.chat],['设置',I.gear]].map(([l,ic])=>`<div class="it${l===on?' on':''}">${ic}${l}</div>`).join('')}
 <div style="position:absolute;left:14px;right:14px;bottom:14px;display:flex;align-items:center;gap:10px;font-size:13px"><span class="gc" style="width:30px;height:30px;background:linear-gradient(135deg,#ff9f0a,#ff375f);font-weight:800">Z</span><div><div style="font-weight:600">平台账户</div><div style="font-size:11px;color:#8e8e93">家庭空间 · 已同步</div></div></div>
</div>`;
const mcw=(i,x,y,w,h,label,p,hov)=>`<div class="mcard${hov?' hov':''}" style="left:${x}px;top:${y}px;width:${w}px;height:${h}px;background-image:url(${A}still${i}.jpg)"><div class="cap">${sz(I.play,12)}<span class="pg" style="width:34px;height:4px"><i style="width:${p}%"></i></span>${label}</div></div>`;

Object.assign(screens,{
'desktop-home':()=>`<div class="mac">${tl}
 <div class="mc">
  <div class="abs" style="left:0;top:0;right:0;height:560px;overflow:hidden"><div class="bg" style="background-image:url(${A}backdrop5.jpg)"></div>
   <div class="bg" style="background:linear-gradient(90deg,rgba(0,0,0,.72),rgba(0,0,0,.25) 45%,transparent 65%),linear-gradient(0deg,#141416 0%,transparent 35%)"></div></div>
  <div class="abs" style="left:56px;top:250px;width:520px">
   <div style="font-size:12px;font-weight:700;letter-spacing:.06em;color:#ffffffc0">片库精选 · 随机</div>
   <img src="${A}logo5.png" style="display:block;height:96px;margin:12px 0 10px -4px">
   <div style="font-size:14px;color:#ddd;display:flex;gap:8px;align-items:center">剧集 · 科幻 · 2026 · 1 季 <b style="border:1px solid #fff9;border-radius:4px;padding:0 4px;font-size:10px">4K</b><b style="border:1px solid #fff9;border-radius:4px;padding:0 4px;font-size:10px">HDR</b> ★ 8.1</div>
   <p style="font-size:14px;line-height:1.55;color:#c8c8cd;margin-top:10px;width:470px">极地观测站失去联络的第四十天，一束极光把留守的六个人带到了另一个冬天。</p>
   <div style="display:flex;gap:10px;margin-top:20px"><span class="pill w mbtn">${sz(I.play,15)}播放</span><span class="pill gl mbtn">${sz(I.info,16)}详情</span><span class="gc gl" style="width:38px;height:38px">${sz(I.plusc,18)}</span></div>
   <div style="font-size:12px;color:#9a9aa0;margin-top:12px">来自 家庭 NAS · 每次启动随机抽取 5 部</div>
  </div>
  <div class="abs gc gl" style="left:16px;top:262px;width:36px;height:36px;opacity:.9">${sz(I.back,18)}</div>
  <div class="abs gc gl" style="right:16px;top:262px;width:36px;height:36px">${sz(I.chev,18)}</div>
  <div class="dt abs" style="right:56px;top:510px"><i></i><i></i><i class="on"></i><i></i><i></i></div>
  <div class="abs sec" style="left:56px;top:570px;font-size:19px">继续观看${I.chev}</div>
  ${[0,1,2,3].map(j=>mcw(j+2,56+j*286,606,270,152,['还剩 38 分钟','S1 · E4','还剩 1 小时','S2 · E2'][j],[30,70,20,55][j],j===1)).join('')}
  ${[0,1,2,3].map(j=>`<div class="abs" style="left:${56+j*286}px;top:766px;font-size:13px;font-weight:600">${['雾林','北岸灯塔','沙海','极光站'][j]}</div>`).join('')}
  <div class="abs sec" style="left:56px;top:808px;font-size:19px">最近添加${I.chev}</div>
  ${[0,1,2,3,4,5,6,7].map(j=>`<div class="mcard" style="left:${56+j*142}px;top:844px;width:128px;height:192px;background-image:url(${A}poster${j}.jpg)"></div>`).join('')}
 </div>
 ${sidebar('首页')}
</div>`,
'desktop-detail':()=>`<div class="mac">${tl}
 <div class="mc">
  <div class="abs" style="left:0;top:0;right:0;height:600px;overflow:hidden"><div class="bg" style="background-image:url(${A}backdrop1.jpg)"></div>
   <div class="bg" style="background:linear-gradient(90deg,rgba(0,0,0,.78),rgba(0,0,0,.3) 50%,transparent 70%),linear-gradient(0deg,#141416 0%,transparent 40%)"></div></div>
  <div class="abs gc gl" style="left:24px;top:16px;width:32px;height:32px">${sz(I.back,16)}</div>
  <div class="abs" style="left:56px;top:190px;width:560px">
   <img src="${A}logo1.png" style="display:block;height:104px;margin:0 0 12px -4px">
   <div style="font-size:14px;color:#ddd;display:flex;gap:8px;align-items:center">剧集 · 悬疑 · 2025 · 2 季 <b style="border:1px solid #fff9;border-radius:4px;padding:0 4px;font-size:10px">4K</b><b style="border:1px solid #fff9;border-radius:4px;padding:0 4px;font-size:10px">杜比视界</b><b style="border:1px solid #fff9;border-radius:4px;padding:0 4px;font-size:10px">CC</b> ★ 8.6</div>
   <p style="font-size:14px;line-height:1.55;color:#c8c8cd;margin-top:12px;width:500px">风暴季来临前，灯塔看守人收到一封寄往二十年前的信。北岸小镇的每个人，似乎都在守着同一个秘密。</p>
   <div style="display:flex;gap:10px;margin-top:22px;align-items:center"><span class="pill w mbtn" style="padding:0 22px">${sz(I.play,15)}继续播放 S1 · E3</span><span class="pill gl mbtn">${sz(I.layers,16)}版本 · 4K HDR ${sz(I.down,12)}</span><span class="gc gl" style="width:38px;height:38px">${sz(I.sync,17)}</span><span class="gc gl" style="width:38px;height:38px">${sz(I.more,17)}</span></div>
   <div style="display:flex;align-items:center;gap:10px;margin-top:12px;font-size:12px;color:#a0a0a6"><span class="pg" style="width:120px"><i style="width:40%"></i></span>第 3 集 · 还剩 38 分钟</div>
  </div>
  <div class="abs" style="right:40px;top:430px;width:300px;font-size:12.5px;line-height:1.7;color:#9a9aa0;text-align:right">主演 林初 · 周默 · 何远<br>导演 唐一舟<br>来源 家庭 NAS · Jellyfin（2 个版本）</div>
  <div class="abs" style="left:56px;top:552px;display:flex;gap:6px;align-items:center">${['第 1 季','第 2 季','花絮'].map((l,i)=>`<span class="pill" style="height:30px;padding:0 14px;font-size:13px;${i===0?'background:#f5f5f7;color:#111':'background:#ffffff14'}">${l}</span>`).join('')}<span style="margin-left:14px;font-size:12px;color:#8e8e93">8 集 · 已看 2 集</span></div>
  ${[0,1,2,3].map(j=>{const x=56+j*286;return `<div class="mcard${j===2?' hov':''}" style="left:${x}px;top:600px;width:270px;height:152px;background-image:url(${A}ep${j}.jpg)">${j<3?`<div class="cap" style="padding:20px 10px 8px"><span class="pg" style="width:250px;height:4px"><i style="width:${[100,100,40][j]}%"></i></span></div>`:''}${j===2?`<span class="gc" style="position:absolute;left:50%;top:50%;margin:-22px 0 0 -22px;width:44px;height:44px;background:#f5f5f7e6;color:#111">${sz(I.play,18)}</span>`:''}</div>
   <div class="abs" style="left:${x}px;top:762px;width:270px"><div style="font-size:11.5px;color:#8e8e93">第 ${j+1} 集 · ${[48,51,46,52][j]} 分钟</div><div style="font-size:14px;font-weight:600;margin:3px 0">${['风暴前夜','回信','第三盏灯','退潮'][j]}</div><div style="font-size:12px;line-height:1.45;color:#a6a6ab">${['看守人在旧档案里找到一封未寄出的信。','小镇邮局收到来自过去的地址。','灯塔第三层的灯在午夜自行亮起。','退潮后，海滩上露出一艘旧船的残骸。'][j]}</div></div>`}).join('')}
 </div>
 ${sidebar('剧集')}
</div>`,
'desktop-player':()=>`<div class="mac" style="background:#000">${tl}
 <div class="bg" style="background-image:url(${A}backdrop2.jpg)"></div>
 <div class="bg" style="background:linear-gradient(180deg,rgba(0,0,0,.55),transparent 18%,transparent 64%,rgba(0,0,0,.78))"></div>
 <div class="abs gl" style="left:20px;top:48px;height:36px;border-radius:18px;display:flex;align-items:center;gap:20px;padding:0 16px">${sz(I.pip,18)}${sz(I.airplay,18)}<svg style="width:18px;height:18px" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 9V4h5M20 9V4h-5M4 15v5h5M20 15v5h-5"/></svg></div>
 <div class="abs gl" style="right:20px;top:48px;height:36px;border-radius:18px;display:flex;align-items:center;gap:10px;padding:0 14px 0 16px"><span class="pg" style="width:120px;height:5px"><i style="width:70%"></i></span>${sz(I.vol,18)}</div>
 <div class="abs" style="left:0;right:0;top:400px;display:flex;justify-content:center;align-items:center;gap:56px">
  <span class="gc gl" style="width:64px;height:64px">${sz(I.r10,32)}</span><span class="gc gl" style="width:96px;height:96px">${sz(I.pause,40)}</span><span class="gc gl" style="width:64px;height:64px">${sz(I.f10,32)}</span></div>
 <div class="abs" style="left:24px;top:772px"><div style="font-size:12.5px;color:#d0d0d4">电影 · 家庭 NAS · 4K HDR · libmpv</div><div style="font-size:26px;font-weight:700;letter-spacing:-.01em">夜航者</div></div>
 <div class="abs gl" style="right:20px;top:784px;height:38px;border-radius:19px;display:flex;align-items:center;gap:6px;padding:0 6px">${[['sub',1],['audio'],['speed'],['layers']].map(([k,on])=>`<span class="gc" style="width:30px;height:30px;${on?'background:#f5f5f7;color:#111':''}">${sz(I[k],17)}</span>`).join('')}</div>
 <div class="abs gl" style="left:20px;right:20px;top:836px;height:38px;border-radius:19px;display:flex;align-items:center;gap:14px;padding:0 18px;font-size:12px;font-variant-numeric:tabular-nums"><span>51:06</span><span class="pg" style="flex:1;height:5px"><i style="width:42%"></i></span><span style="color:#c8c8cc">-1:10:52</span></div>
 <div class="menu gl-dark" style="right:20px;top:470px;width:300px">
  <div class="lb">字幕</div>
  <div class="mi2"><span class="k">✓</span>中文（简体） · 内嵌</div>
  <div class="mi2" style="background:#ffffff1a"><span class="k"></span>English · SRT</div>
  <div class="mi2"><span class="k"></span>关闭</div>
  <div class="sep"></div>
  <div class="mi2"><span class="k"></span>在线搜索字幕…<span class="v"><span class="kbd">⌘F</span></span></div>
  <div class="mi2"><span class="k"></span>样式与时间偏移<span class="v">${sz(I.chev,12)}</span></div>
 </div>
 <div class="abs" style="left:24px;top:880px;font-size:11px;color:#ffffff80">空格 暂停 · ←/→ 10 秒 · F 全屏 · S 字幕</div>
</div>`,
'desktop-sources':()=>`<div class="mac">${tl}
 <div class="mc" style="background:#141416">
  <div class="abs lt" style="left:56px;top:52px;font-size:30px">来源</div>
  <div class="abs" style="right:40px;top:58px;display:flex;gap:10px"><span class="pill gl mbtn" style="height:32px;font-size:13px">${sz(I.sync,14)}重新扫描</span><span class="pill w mbtn" style="height:32px;font-size:13px">${sz(I.plusc,14)}添加来源</span></div>
  ${[['家庭 NAS','SMB · nas.local/movie','1,284 个视频 · 2 TB',I.server,'#3a6df0','已连接','#30d158'],['Jellyfin','媒体服务器 · 2 个媒体库','326 个视频',I.jelly,'#8a4df5','已连接','#30d158'],['阿里云盘','网盘 · /影视','扫描中 812 / 1,310',I.cloud,'#ff7a1a','扫描中','#ff9f0a'],['本机下载','~/Movies','18 个视频',I.dl,'#30b158','本机','#8e8e93']].map(([l,t,n,ic,c,st,sc],i)=>{const x=56+(i%2)*566,y=120+Math.floor(i/2)*170;return `<div class="abs mgrp" style="left:${x}px;top:${y}px;width:550px;height:150px;padding:20px;${i===2?'box-shadow:inset 0 0 0 1px #ff9f0a66':''}"><div style="display:flex;gap:14px;align-items:center"><span class="ico" style="width:48px;height:48px;border-radius:12px;background:${c}">${sz(ic,26)}</span><div><div style="font-size:16px;font-weight:600">${l}</div><div style="font-size:12.5px;color:#9a9aa0">${t}</div></div><span style="margin-left:auto;display:flex;align-items:center;gap:6px;font-size:12px;color:#c8c8cc"><i style="width:7px;height:7px;border-radius:4px;background:${sc}"></i>${st}</span></div><div style="margin-top:22px;font-size:13px;color:#c8c8cc">${n}</div>${i===2?'<div class="pg" style="margin-top:10px;height:5px;background:#ffffff1a"><i style="width:62%;background:#ff9f0a"></i></div>':`<div style="margin-top:10px;font-size:12px;color:#8e8e93">上次扫描 ${['10 分钟前','1 小时前','','昨天'][i]}</div>`}</div>`}).join('')}
  <div class="abs" style="left:56px;top:470px;width:1116px;height:96px;border-radius:12px;border:1.5px dashed #ffffff2e;display:flex;align-items:center;gap:16px;padding:0 24px;color:#b0b0b6"><span class="gc" style="width:44px;height:44px;background:#ffffff12">${sz(I.plusc,22)}</span><div><div style="font-size:15px;color:#fff;font-weight:600">添加来源</div><div style="font-size:12.5px">SMB · WebDAV · NFS · Jellyfin / Emby / Plex · 阿里云盘 · 115 · 本地文件夹</div></div><span class="pill" style="margin-left:auto;height:30px;padding:0 14px;font-size:12.5px;background:#ffffff14">${sz(I.qr,14)}用手机扫码</span></div>
  <div class="abs" style="left:56px;top:600px;font-size:13px;font-weight:700;color:#8e8e93">扫描与刮削</div>
  <div class="abs mgrp" style="left:56px;top:626px;width:1116px">
   <div class="mrow">自动扫描新文件<span class="msw"></span></div>
   <div class="mrow">扫描的文件类型<span class="v"><span class="sel">视频 · 字幕 ${sz(I.down,11)}</span></span></div>
   <div class="mrow">元数据语言<span class="v"><span class="sel">简体中文 ${sz(I.down,11)}</span></span></div>
   <div class="mrow">未识别的文件<span class="v">23 个 ${sz(I.chev,12)}</span></div>
  </div>
 </div>
 ${sidebar('来源')}
</div>`,
'desktop-ask':()=>`<div class="mac">${tl}
 <div class="mc" style="background:#141416">
  <div class="abs" style="left:0;right:0;top:20px;text-align:center;font-size:13px;font-weight:600;color:#c8c8cc">问问</div>
  <div class="abs" style="left:calc(50% - 380px);width:760px;top:80px">
   <div style="display:flex;justify-content:flex-end"><div style="background:#3a3a3c;border-radius:18px 18px 6px 18px;padding:10px 16px;font-size:14px">今晚想看部悬疑片，两个小时以内</div></div>
   <div style="display:flex;align-items:center;gap:6px;color:#ff9f0a;font-size:12px;font-weight:700;margin:26px 0 8px">${sz(I.spark,14)}问问</div>
   <div style="font-size:14.5px;line-height:1.6;color:#e8e8ec">你的片库里有 3 部符合。按你最近的观看记录排序：</div>
   <div style="display:flex;gap:14px;margin-top:14px">${[[1,'北岸灯塔','剧集 · 每集 48 分钟','看到 S1·E3'],[6,'第七个冬天','电影 · 1 小时 52 分','未看'],[2,'夜航者','电影 · 2 小时','看过 42%']].map(([i,t,m,s])=>`<div class="mgrp" style="flex:1;padding:10px;display:flex;gap:12px;align-items:center"><div style="width:56px;height:84px;border-radius:7px;background:url(${A}poster${i}.jpg) center/cover;flex:none"></div><div style="flex:1;min-width:0"><div style="font-size:14px;font-weight:600">${t}</div><div style="font-size:12px;color:#9a9aa0">${m}</div><div style="font-size:12px;color:#ff9f0a;margin-top:3px">${s}</div><span class="pill w" style="height:26px;padding:0 12px;font-size:12px;margin-top:8px">${sz(I.play,11)}播放</span></div></div>`).join('')}</div>
   <div style="font-size:14.5px;line-height:1.6;color:#e8e8ec;margin-top:16px">《第七个冬天》在 家庭 NAS 和 Jellyfin 各有一个版本，默认会用 4K 版本播放。</div>
   <div style="display:flex;gap:8px;margin-top:16px">${['只要电影','换一批','找带中文字幕的'].map(t=>`<span class="pill" style="height:30px;padding:0 14px;font-size:12.5px;background:#ffffff12;font-weight:500">${t}</span>`).join('')}</div>
  </div>
  <div class="abs gl" style="left:calc(50% - 380px);width:760px;bottom:28px;height:52px;border-radius:26px;display:flex;align-items:center;padding:0 8px 0 20px;color:#8e8e93;font-size:14px">问问片库、字幕或播放问题…<span style="margin-left:auto;display:flex;gap:6px"><span class="gc" style="width:36px;height:36px;color:#fff">${sz(I.mic,19)}</span><span class="gc" style="width:36px;height:36px;background:#ff9f0a;color:#fff">${sz(I.up,17)}</span></span></div>
 </div>
 ${sidebar('问问')}
</div>`,
'desktop-settings':()=>`<div class="mac">${tl}
 <div class="mc" style="background:#141416">
  <div class="abs" style="left:40px;top:44px;width:210px">${[['账户与空间',I.user,'#636366',1],['共享与同步',I.sync,'#30b158'],['播放',I.play,'#ff375f'],['字幕与音频',I.sub,'#8a4df5'],['元数据',I.film,'#3a6df0'],['问问',I.spark,'#ff9f0a'],['外观',I.palette,'#5856d6'],['关于',I.info2,'#8e8e93']].map(([l,ic,c,on])=>`<div style="display:flex;align-items:center;gap:10px;height:34px;padding:0 8px;border-radius:8px;font-size:13.5px;${on?'background:#ffffff1a;font-weight:600':''}"><span class="ico" style="width:22px;height:22px;border-radius:6px;background:${c}">${sz(ic,13)}</span>${l}</div>`).join('')}</div>
  <div class="abs" style="left:290px;top:44px;width:760px">
   <div style="font-size:22px;font-weight:700;margin-bottom:18px">账户与空间</div>
   <div class="mgrp" style="padding:18px;display:flex;align-items:center;gap:16px"><span class="gc" style="width:56px;height:56px;background:linear-gradient(135deg,#ff9f0a,#ff375f);font-weight:800;font-size:24px">Z</span><div><div style="font-size:16px;font-weight:600">平台账户</div><div style="font-size:12.5px;color:#9a9aa0">已登录 · 标准版 · 下次续费 2027-01-06</div></div><span class="pill mbtn" style="margin-left:auto;height:30px;font-size:12.5px;background:#ffffff14">管理订阅</span></div>
   <div style="font-size:12px;font-weight:700;color:#8e8e93;margin:22px 0 8px 4px">空间 · 家庭</div>
   <div class="mgrp">
    <div class="mrow">成员<span class="v">3 人 ${sz(I.chev,12)}</span></div>
    <div class="mrow">设备<span class="v">客厅 Apple TV · iPhone · 这台 Mac ${sz(I.chev,12)}</span></div>
    <div class="mrow">同步观看记录<span class="msw"></span></div>
    <div class="mrow">同步来源与账号<span class="msw"></span></div>
    <div class="mrow">一起看（观影小组）<span class="msw off"></span></div>
   </div>
   <div style="font-size:12px;color:#8e8e93;margin:8px 4px">来源的账号密码端到端加密后同步，平台无法查看。</div>
   <div style="font-size:12px;font-weight:700;color:#8e8e93;margin:22px 0 8px 4px">中继连接</div>
   <div class="mgrp">
    <div class="mrow">在外网访问家里的来源<span class="msw"></span></div>
    <div class="mrow">当前节点<span class="v">自动 · 新加坡 32 ms</span></div>
    <div class="mrow">本月流量<span class="v">18.6 GB / 200 GB</span></div>
   </div>
  </div>
 </div>
 ${sidebar('设置')}
</div>`,
});
