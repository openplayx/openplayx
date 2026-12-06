// Renders each mockup screen to PNG with the same Chrome used for the review page.
import {chromium} from 'playwright';
const base = process.argv[2] || 'http://127.0.0.1:8766/mockup/screen.html';
const all = {
  tv:['home-hero','home-rows','sidebar','detail','detail-episodes','player','sources','phone','desktop'],
  phone:['phone-home','phone-home-rows','phone-detail','phone-player','phone-player-options','phone-player-menu','phone-sources','phone-ask','phone-settings'],
  desktop:['desktop-home','desktop-detail','desktop-player','desktop-sources','desktop-ask','desktop-settings'],
};
const screens = (process.env.SETS || 'tv,phone,desktop').split(',').flatMap(k => all[k]);
const sizes = {phone:[390,844,3], desktop:[1440,900,2]};
for (const s of all.phone) sizes[s] = s.includes('player') ? [844,390,3] : [390,844,3];
for (const s of all.desktop) sizes[s] = [1440,900,2];
const b = await chromium.launch({channel:'chrome'});
const errs=[];
for (const s of screens) {
  const [w,h,dpr]=sizes[s]||[1920,1080,1];
  const p = await b.newPage({viewport:{width:w,height:h},deviceScaleFactor:dpr});
  p.on('pageerror',e=>errs.push(e.message));
  await p.goto(`${base}#${s}`); await p.reload();
  await p.waitForFunction(()=>document.documentElement.dataset.ready==='1');
  await p.screenshot({path:`renders/${s}.png`});
  await p.close();
}
await b.close(); console.log('rendered', screens.length, errs);
