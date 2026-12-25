const fs = require('fs');
const html = fs.readFileSync(process.argv[2], 'utf8');
const a = html.indexOf("const STOP_HYPO"), b = html.indexOf("/* ---------- Effet sur la glycémie");
const code = "const S={settings:{easier:{}}};const fmtDur=s=>s+'s';" + html.slice(a, b) + "\nmodule.exports={allVoicePhrases,voiceHash};";
const m = {exports:{}}; new Function('module', code)(m);
const list = m.exports.allVoicePhrases().map(t => ({ h: m.exports.voiceHash(t), t }));
const hs = new Set(list.map(x => x.h)); if (hs.size !== list.length) throw new Error('collision');
fs.writeFileSync(process.argv[3], JSON.stringify(list, null, 1));
console.log(list.length, 'phrases');
