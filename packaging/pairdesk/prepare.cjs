/* PairDesk, HK SOFTWARE · thehuzaifa.dev, 24 December 2026. GPL-3.0. */
const R=require('resedit'), fs=require('fs'), path=require('path'), assert=require('assert/strict');
const root=path.resolve(__dirname,'../..'), stage=path.resolve(process.argv[2]), app=path.join(stage,'resources/app');
const pkg=require(path.join(root,'windows/package.json'));
const files=fs.readdirSync(app,{recursive:true}).filter(f=>fs.statSync(path.join(app,f)).isFile());
for (const f of files) {
  if (!/^(shared|windows|web)[\/\\]/.test(f)) continue;
  const src=path.join(root,f);
  if (fs.existsSync(src)) fs.copyFileSync(src,path.join(app,f));
}
for (const f of ['README.md','THIRD_PARTY_NOTICES','LICENSE','PAIRDESK-NOTICE.md','UPSTREAM.md'])
 fs.copyFileSync(path.join(root,f),path.join(app,f));
const manifest=require(path.join(app,'package.json'));
assert.equal(pkg.version,manifest.version);
Object.assign(manifest,{productName:pkg.productName,description:pkg.description,author:'HK SOFTWARE · thehuzaifa.dev'});
fs.writeFileSync(path.join(app,'package.json'),JSON.stringify(manifest,null,2));
const input=path.join(stage,'TwinDesk.exe');
const pe=R.NtExecutable.from(fs.readFileSync(input));
const res=R.NtExecutableResource.from(pe);
const ico=R.Data.IconFile.from(fs.readFileSync(path.join(root,'windows/installer/icon.ico')));
const icons=R.Resource.IconGroupEntry.fromEntries(res.entries);
assert.equal(icons.length,1);
R.Resource.IconGroupEntry.replaceIconsForResource(res.entries,icons[0].id,icons[0].lang,ico.icons.map(x=>x.data));
const vi=R.Resource.VersionInfo.fromEntries(res.entries)[0];
const lang={lang:1033,codepage:1200};
vi.setStringValues(lang,{CompanyName:'HK SOFTWARE',FileDescription:'PairDesk',InternalName:'PairDesk',OriginalFilename:'PairDesk.exe',ProductName:'PairDesk',LegalCopyright:'PairDesk edition by HK SOFTWARE · thehuzaifa.dev | TwinDesk © 2026 inukaasith, GPL-3.0'});
vi.outputToResourceEntries(res.entries);
res.outputResource(pe);
const out=Buffer.from(pe.generate());
const check=R.NtExecutableResource.from(R.NtExecutable.from(out));
assert.equal(R.Resource.VersionInfo.fromEntries(check.entries)[0].getStringValues(lang).ProductName,'PairDesk');
assert.equal(R.Resource.IconGroupEntry.fromEntries(check.entries)[0].getIconItemsFromEntries(check.entries).length,7);
fs.writeFileSync(path.join(stage,'PairDesk.exe'),out);
fs.unlinkSync(input);
console.log('Verified PairDesk Windows resources, 7 icons and version data.');
const names=fs.readdirSync(stage,{recursive:true}).sort((a,b)=>b.length-a.length);
fs.writeFileSync(path.join(stage,'../uninstall-files.nsh'),names.map(n=>{
 assert(!/["$\n\r]/.test(n));
 return (fs.statSync(path.join(stage,n)).isDirectory()?'RMDir':'Delete')+' "$INSTDIR\\'+n.replaceAll('/','\\')+'"';
}).join('\n')+'\n');
