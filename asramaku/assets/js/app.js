
const $=s=>document.querySelector(s);
const esc=s=>String(s??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const CAP=2,TODAY='2026-12-02',NA='<span class="muted">Belum diisi.</span>';
const JAB=[['J01','Presiden'],['J03','Sekretaris'],['J04','Bendahara'],['J02','Koordinator Kementerian'],['J05','Anggota Kementerian']];
const STATUS=['Menunggu','Diproses','Selesai'];

let S={org:{},kem:[],bid:[],fas:[],rooms:[],members:[],complaints:[]},page='dashboard',selOrg='K05',fl='',docRef=null,st;
const nm=(L,id)=>(L.find(x=>x.id===id)||{}).nama||'-',occ=id=>S.members.filter(m=>m.kamar===id);
const jn=id=>(JAB.find(j=>j[0]===id)||[0,'-'])[1];
const nid=(L,p,pad)=>p+String(Math.max(0,...L.map(x=>parseInt(String(x.id).slice(p.length))||0))+1).padStart(pad,'0');
const fmt=d=>d?new Date(d+'T00:00:00').toLocaleDateString('id-ID',{day:'numeric',month:'long',year:'numeric'}):'-';
const titles={dashboard:'Dashboard',anggota:'Data Penghuni',pengaduan:'Pengaduan',org:'Data Master / Organisasi',bidang:'Data Master / Bidang',fasilitas:'Data Master / Fasilitas',kamar:'Kamar'};
const MASTER=['org','bidang','fasilitas'];
function toast(t){let el=$('#toast');el.textContent=t;el.classList.add('show');setTimeout(()=>el.classList.remove('show'),2800)}
function save(msg){toast(msg)}
const ENT={
members:{t:'Penghuni',list:()=>S.members,fields:()=>[
{k:'id',l:'ID Insan',req:1,ro:1,auto:()=>String(Math.max(0,...S.members.map(x=>+x.id))+1),h:'Unik, dibuat otomatis.'},
{k:'nama',l:'Nama Lengkap',req:1},{k:'tempat',l:'Tempat Lahir',req:1},{k:'tgl',l:'Tanggal Lahir',req:1,type:'date',max:TODAY},{k:'jurusan',l:'Jurusan',req:1},
{k:'kamar',l:'ID Kamar',req:1,opts:()=>S.rooms.map(r=>[r.id,r.id]),h:'Maks. '+CAP+' penghuni per kamar.'},
{k:'kem',l:'Kementerian',req:1,opts:()=>S.kem.map(x=>[x.id,x.nama]),h:'Tampil di Master › Organisasi.'},
{k:'jab',l:'Jabatan',req:1,opts:()=>JAB},{k:'bid',l:'Bidang',req:1,opts:()=>S.bid.map(x=>[x.id,x.nama])}],
validate:(d,o)=>{if(!o&&S.members.some(m=>m.id===d.id))return 'ID Insan sudah terdaftar';if(!(o&&o.kamar===d.kamar)&&occ(d.kamar).filter(m=>!o||m.id!==o.id).length>=CAP)return 'Kamar '+d.kamar+' sudah penuh ('+CAP+' penghuni)'}},
complaints:{t:'Pengaduan',list:()=>S.complaints,fields:()=>[
{k:'id',l:'ID Pengaduan',req:1,ro:1,auto:()=>nid(S.complaints,'P',0),h:'Dibuat otomatis.'},
{k:'tgl',l:'Tanggal Pengaduan',req:1,type:'date',max:TODAY,def:TODAY},{k:'desc',l:'Deskripsi Pengaduan',req:1,full:1},
{k:'kamar',l:'ID Kamar',req:1,opts:()=>S.rooms.map(r=>[r.id,r.id])},{k:'jenis',l:'Jenis Fasilitas',req:1,opts:()=>S.fas.map(f=>[f.id,f.nama])},
{k:'status',l:'Status',req:1,opts:()=>STATUS,def:'Menunggu'}]},
rooms:{t:'Kamar',list:()=>S.rooms,fields:()=>[
{k:'lantai',l:'Nomor Lantai',req:1,type:'number',roEdit:1,h:'ID Kamar = lantai.nomor (contoh 3.09). Tidak bisa diubah setelah dibuat.'},
{k:'nomor',l:'Nomor Kamar',req:1,type:'number',roEdit:1},{k:'ket',l:'Keterangan',full:1}],
mk:(d,o)=>({...d,id:o?o.id:d.lantai+'.'+String(d.nomor).padStart(2,'0')}),
validate:(d,o)=>{if(!(d.lantai>=1&&d.nomor>=1))return 'Lantai dan nomor kamar harus ≥ 1';if(!o&&S.rooms.some(r=>r.id===d.lantai+'.'+String(d.nomor).padStart(2,'0')))return 'Kamar tersebut sudah ada'},
del:r=>occ(r.id).length?'Kamar masih dihuni '+occ(r.id).length+' penghuni':S.complaints.some(c=>c.kamar===r.id)?'Kamar masih punya data pengaduan':''},
kem:{t:'Kementerian',list:()=>S.kem,fields:()=>[
{k:'id',l:'ID Kementerian',req:1,ro:1,auto:()=>nid(S.kem,'K',2)},{k:'nama',l:'Nama Kementerian',req:1},{k:'desc',l:'Deskripsi',area:1,full:1}],
del:r=>r.bph?'BPH Kabinet tidak dapat dihapus':S.members.some(m=>m.kem===r.id)?'Masih ada penghuni di kementerian ini':''},
bid:{t:'Bidang',list:()=>S.bid,fields:()=>[
{k:'id',l:'ID Bidang',req:1,ro:1,auto:()=>nid(S.bid,'A',2)},{k:'nama',l:'Nama Bidang',req:1},{k:'mentor',l:'Nama Mentor',req:1},{k:'desc',l:'Deskripsi Bidang',area:1,full:1}],
del:r=>S.members.some(m=>m.bid===r.id)?'Masih ada penghuni di bidang ini':''},
fas:{t:'Fasilitas',list:()=>S.fas,fields:()=>[
{k:'id',l:'ID Fasilitas',req:1,ro:1,auto:()=>nid(S.fas,'F',0)},{k:'nama',l:'Jenis Fasilitas',req:1},{k:'desc',l:'Deskripsi',area:1,full:1},{k:'foto',l:'Foto',type:'file',full:1,h:'Gambar otomatis dikecilkan.'}],
del:r=>S.complaints.some(c=>c.jenis===r.id)?'Masih dipakai oleh data pengaduan':''},
org:{t:'Informasi Organisasi',single:1,fields:()=>[{k:'nama',l:'Nama Organisasi',req:1,full:1},{k:'desc',l:'Deskripsi',area:1,full:1},{k:'visi',l:'Visi',area:1,full:1},{k:'misi',l:'Misi',area:1,full:1,h:'Satu poin per baris.'}]}};
function pickFoto(inp){let f=inp.files[0];if(!f)return;let r=new FileReader();r.onload=()=>{let im=new Image();im.onload=()=>{let w=Math.min(480,im.width),c=document.createElement('canvas');c.width=w;c.height=im.height*w/im.width;c.getContext('2d').drawImage(im,0,0,c.width,c.height);let u=c.toDataURL('image/jpeg',.7);$('#fotoval').value=u;$('#fotoprev').src=u;$('#fotoprev').style.display='block'};im.src=r.result};r.readAsDataURL(f)}
function openForm(e,id){if(!isAdmin()&&e!=='complaints'){toast('Hanya admin yang dapat mengubah data');return}const E=ENT[e],L=E.single?null:E.list(),old=E.single?S.org:(id!=null?L.find(r=>String(r.id)===String(id)):null),F=E.fields().filter(f=>isAdmin()||f.k!=='status'),isEdit=!!old;
$('#modtitle').textContent=(isEdit&&!E.single?'Edit ':E.single?'Edit ':'Tambah ')+E.t;
$('#modalbody').innerHTML=`<div class="field full"><div class="notice" style="margin:0"><span class="req">*</span> wajib diisi · <span class="opt">(opsional)</span> boleh dikosongkan</div></div>`+F.map(f=>{
let v=isEdit&&old[f.k]!==undefined?old[f.k]:(f.auto?f.auto():(f.def??'')),ro=f.ro||(f.roEdit&&isEdit)?'readonly':'',rq=f.req?'required':'',
lab=`<label>${f.l} ${f.req?'<span class="req">*</span>':'<span class="opt">(opsional)</span>'}</label>`,h=f.h?`<small class="hint">${f.h}</small>`:'',inp;
if(f.opts)inp=`<select name="${f.k}" ${rq}><option value="">— Pilih —</option>${f.opts().map(o=>{o=Array.isArray(o)?o:[o,o];return `<option value="${esc(o[0])}" ${String(v)===String(o[0])?'selected':''}>${esc(o[1])}</option>`}).join('')}</select>`;
else if(f.type==='file')inp=`<input type="file" accept="image/*" onchange="pickFoto(this)"><input type="hidden" id="fotoval" name="${f.k}" value="${esc(v)}"><img id="fotoprev" src="${esc(v)}" style="display:${v?'block':'none'};width:96px;height:96px;object-fit:cover;margin-top:8px;border-radius:10px">`;
else if(f.area)inp=`<textarea name="${f.k}" ${rq}>${esc(v)}</textarea>`;
else inp=`<input type="${f.type||'text'}" name="${f.k}" value="${esc(v)}" ${rq} ${ro} ${f.max?`max="${f.max}"`:''} ${f.type==='number'?'min="1"':''}>`;
return `<div class="field ${f.full?'full':''}">${lab}${inp}${h}</div>`}).join('');
$('#modalback').classList.add('show');
window.modalSubmit=()=>{const d=Object.fromEntries(new FormData($('#modalform')));F.forEach(f=>{if(typeof d[f.k]==='string'&&f.type!=='file')d[f.k]=d[f.k].trim();if(f.type==='number')d[f.k]=+d[f.k];if(f.req&&d[f.k]===''){d.__bad=f.l}});
if(d.__bad){toast(d.__bad+' wajib diisi');return}
const err=E.validate&&E.validate(d,isEdit?old:null);if(err){toast(err);return}
if(e==='complaints'&&!isAdmin()&&!isEdit)d.status='Menunggu';
const rec=E.mk?E.mk(d,isEdit?old:null):d;
if(E.single)Object.assign(S.org,rec);else if(isEdit)L[L.findIndex(r=>String(r.id)===String(id))]={...old,...rec};else L.push(rec);
closeModal();persist(e,rec,isEdit,E.single?'Informasi diperbarui':E.t+(isEdit?' diperbarui':' ditambahkan'))};
$('#modalform').onsubmit=ev=>{ev.preventDefault();window.modalSubmit()}}
function closeModal(){$('#modalback').classList.remove('show')}
function delRec(e,id){if(!isAdmin()){toast('Hanya admin yang dapat menghapus data');return}const E=ENT[e],L=E.list(),r=L.find(x=>String(x.id)===String(id));const err=E.del&&E.del(r);if(err){toast(err);return}
askConfirm('Hapus '+E.t.toLowerCase()+' "'+(r.nama||r.id)+'"? Tindakan ini tidak dapat dibatalkan.','Hapus',()=>{remove(e,id,E.t+' dihapus')})}
function resetData(){}
let cfCb=null;
function askConfirm(msg,label,cb){cfCb=cb;$('#cfmsg').textContent=msg;$('#cfok').textContent=label||'Ya';$('#cfback').classList.add('show')}
function cfClose(ok){$('#cfback').classList.remove('show');let c=cfCb;cfCb=null;if(ok&&c)c()}
function openPhoto(i){let f=S.fas.find(x=>x.id===i);if(!f||!f.foto)return;$('#lbimg').src=f.foto;$('#lbcap').textContent=f.nama;$('#lbback').classList.add('show')}
function closePhoto(){$('#lbback').classList.remove('show')}
document.addEventListener('keydown',e=>{if(e.key==='Escape'){closePhoto();cfClose(false);closeModal();$('#rmback').classList.remove('show')}});
const act=(e,id)=>!isAdmin()?'':`<div class="actions"><button class="linkbtn" onclick="openForm('${e}','${esc(id)}')">Edit</button><button class="linkbtn" style="color:#c34b55" onclick="delRec('${e}','${esc(id)}')">Hapus</button></div>`;
const head=(t,d,b='')=>`<div class="pagehead"><div><h1>${t}</h1><p>${d}</p></div>${b}</div>`;
const addBtn=(e,t)=>!(isAdmin()||e==='complaints')?'':`<button class="btn" onclick="openForm('${e}')">＋ ${t}</button>`;
const CONS=t=>!isAdmin()?'':`<div class="notice"><b>Keterangan isian (admin):</b> tanda <span class="req">*</span> = <b>wajib diisi</b>; <span class="opt">(opsional)</span> = boleh dikosongkan. ${t}</div>`;
const T=(h,rows,empty)=>`<div class="tablewrap"><table><thead><tr>${h.map(x=>`<th>${x}</th>`).join('')}</tr></thead><tbody>${rows.join('')||`<tr><td colspan="${h.length}" class="empty">${empty}</td></tr>`}</tbody></table></div>`;
function go(p){page=p;document.querySelectorAll('.nav button[data-page]').forEach(b=>b.classList.toggle('active',b.dataset.page===p));$('#masterbtn').classList.toggle('active',MASTER.includes(p));if(MASTER.includes(p)){$('#sub').classList.add('open');$('#caret').textContent='▴'}render()}
function render(){$('#crumb').textContent=titles[page];$('#view').innerHTML=({dashboard,anggota:membersPage,pengaduan:complaintsPage,kamar:roomsPage,org:orgPage,bidang:bidangPage,fasilitas:fasPage})[page]();let s=$('#search');if(s){s.oninput=filterTable;let f=$('#filter');if(f)f.onchange=filterTable}}
function dashboard(){let open=S.complaints.filter(x=>x.status!=='Selesai').length;
return `${head('Dashboard','Ringkasan informasi Asrama Kepemimpinan Putra IPB')}${isAdmin()?'':meCard()}<div class="stats" style="grid-template-columns:repeat(3,1fr)">
<div class="card"><div class="stat"><div><div class="label">Total Penghuni</div><div class="num">${S.members.length}</div></div><div class="symbol">♙</div></div><div class="foot">Data penghuni terdaftar</div></div>
<div class="card"><div class="stat"><div><div class="label">Total Kamar</div><div class="num">${S.rooms.length}</div></div><div class="symbol">▦</div></div><div class="foot">Kapasitas ${CAP} penghuni per kamar</div></div>
<div class="card"><div class="stat"><div><div class="label">Pengaduan Berjalan</div><div class="num">${open}</div></div><div class="symbol">▤</div></div><div class="foot">Menunggu atau diproses</div></div></div>
<div class="grid2"><div class="card"><h3>Penghuni per Bidang</h3>${S.bid.map(b=>{let n=S.members.filter(m=>m.bid===b.id).length;return `<div class="barrow" style="grid-template-columns:150px 1fr 28px"><span>${esc(b.nama)}</span><div class="bar"><i style="width:${S.members.length?n/S.members.length*100:0}%"></i></div><b>${n}</b></div>`}).join('')}</div>
<div class="card"><h3>Akses Cepat</h3><div class="quick">${isAdmin()?`<button onclick="openForm('members')"><span>＋</span><strong>Tambah Penghuni</strong><small class="muted">Input data baru</small></button>`:''}<button onclick="openForm('complaints')"><span>▤</span><strong>Tambah Pengaduan</strong><small class="muted">Catat laporan baru</small></button><button onclick="go('kamar')"><span>▦</span><strong>Data Kamar</strong><small class="muted">Kelola kamar</small></button><button onclick="go('org')"><span>⚙</span><strong>Data Master</strong><small class="muted">Organisasi, bidang, fasilitas</small></button></div></div></div>
<div class="card tablecard" style="margin-top:18px"><div class="tabletop"><h3>Pengaduan Terbaru</h3><button class="linkbtn" onclick="go('pengaduan')">Lihat semua →</button></div>${cTable([...S.complaints].sort((a,b)=>b.tgl.localeCompare(a.tgl)).slice(0,5),false)}</div>
<p class="muted" style="font-size:12px;margin-top:14px">Penyimpanan: ${'database MySQL'} </p>`}
function membersPage(){return `${head('Data Penghuni','Kelola informasi anggota Asrama Kepemimpinan Putra IPB',addBtn('members','Tambah Penghuni'))}${CONS('ID Insan unik dan otomatis. Kamar maksimal '+CAP+' penghuni. Kementerian, jabatan, dan bidang tampil di Data Master.')}<div class="card tablecard"><div class="tabletop"><h3>Daftar Penghuni</h3><div class="tools"><input class="search" id="search" placeholder="Cari nama, ID, atau jurusan..."><select id="filter" class="search" style="min-width:150px"><option value="">Semua bidang</option>${S.bid.map(b=>`<option value="${esc(b.id)}">${esc(b.nama)}</option>`).join('')}</select></div></div><div id="tbl">${mTable(S.members)}</div></div>`}
const mTable=rows=>T(['ID Insan','Nama','Tempat, Tanggal Lahir','Jurusan','ID Kamar','Bidang'].concat(isAdmin()?['Aksi']:[]),rows.map(m=>`<tr><td>${esc(m.id)}</td><td><b>${esc(m.nama)}</b></td><td>${esc(m.tempat)}, ${fmt(m.tgl)}</td><td>${esc(m.jurusan)}</td><td>${esc(m.kamar)}</td><td><span class="pill">${esc(nm(S.bid,m.bid))}</span></td>${isAdmin()?`<td>${act('members',m.id)}</td>`:''}</tr>`),'Data tidak ditemukan.');
function complaintsPage(){return `${head('Pengaduan','Catat dan pantau tindak lanjut pengaduan fasilitas',addBtn('complaints','Tambah Pengaduan'))}${CONS('ID pengaduan dibuat otomatis. Status awal: Menunggu.')}<div class="card tablecard"><div class="tabletop"><h3>Daftar Pengaduan</h3><div class="tools"><input class="search" id="search" placeholder="Cari ID atau deskripsi..."><select id="filter" class="search" style="min-width:130px"><option value="">Semua status</option>${STATUS.map(s=>`<option>${s}</option>`).join('')}</select></div></div><div id="tbl">${cTable(S.complaints,true)}</div></div>`}
const cTable=(rows,a)=>T(['ID','Tanggal Pengaduan','Deskripsi','ID Kamar','Jenis Fasilitas','Status'].concat(a&&isAdmin()?['Aksi']:[]),rows.map(c=>`<tr><td><b>${esc(c.id)}</b></td><td>${fmt(c.tgl)}</td><td>${esc(c.desc)}</td><td>${esc(c.kamar)}</td><td>${esc(nm(S.fas,c.jenis))}</td><td><span class="pill ${c.status==='Selesai'?'green':c.status==='Diproses'?'orange':'red'}">${esc(c.status)}</span></td>${a&&isAdmin()?`<td>${act('complaints',c.id)}</td>`:''}</tr>`),'Belum ada pengaduan.');
function filterTable(){let q=($('#search').value||'').toLowerCase(),f=$('#filter').value||'';
if(page==='anggota')$('#tbl').innerHTML=mTable(S.members.filter(m=>[m.id,m.nama,m.jurusan].join(' ').toLowerCase().includes(q)&&(!f||m.bid===f)));
else $('#tbl').innerHTML=cTable(S.complaints.filter(c=>[c.id,c.desc,c.kamar,nm(S.fas,c.jenis)].join(' ').toLowerCase().includes(q)&&(!f||c.status===f)),true)}
function roomsPage(){let fls=[...new Set(S.rooms.map(r=>r.lantai))].sort(),list=S.rooms.filter(r=>!fl||r.lantai==fl).sort((a,b)=>a.id.localeCompare(b.id,0,{numeric:true}));
return `${head('Data Kamar','Kelola kamar dan lihat keterisiannya',addBtn('rooms','Tambah Kamar'))}${CONS('Lantai dan nomor kamar wajib; keterangan opsional. Kapasitas tetap '+CAP+' penghuni. Kamar yang masih dihuni tidak dapat dihapus.')}<div class="mastertabs">${['',...fls].map(f=>`<button class="${String(fl)===String(f)?'active':''}" onclick="fl='${f}';render()">${f?'Lantai '+f:'Semua lantai'}</button>`).join('')}</div><div class="roomgrid">${list.map(r=>{let n=occ(r.id).length,full=n>=CAP;return `<div class="room"><div class="roomtop"><h3>${esc(r.id)}</h3><span class="pill ${full?'red':'green'}">${n>CAP?'Melebihi kapasitas':full?'Penuh':'Tersedia'}</span></div><div class="capacity">Kamar No. ${r.nomor} · Lantai ${r.lantai}${r.ket?' · '+esc(r.ket):''}</div><div class="bar"><i style="width:${Math.min(100,n/CAP*100)}%"></i></div><p><b>${n} dari ${CAP} penghuni</b></p><div class="actions" style="margin-top:12px"><button class="btn light small" onclick="showRoom('${esc(r.id)}')">Lihat Penghuni</button>${isAdmin()?`<button class="linkbtn" onclick="openForm('rooms','${esc(r.id)}')">Edit</button><button class="linkbtn" style="color:#c34b55" onclick="delRec('rooms','${esc(r.id)}')">Hapus</button>`:''}</div></div>`}).join('')||'<p class="empty">Belum ada kamar.</p>'}</div>`}
function showRoom(r){let n=occ(r);$('#rmtitle').textContent='Penghuni Kamar '+r+' ('+n.length+' dari '+CAP+')';$('#rmlist').innerHTML=n.length?n.map(m=>`<li><b>${esc(m.nama)}</b> <span class="muted">· ID ${esc(m.id)} · ${esc(m.jurusan)}</span></li>`).join(''):'<li class="muted">Belum ada penghuni.</li>';$('#rmback').classList.add('show')}
const byJab=k=>S.members.filter(m=>m.kem===k).sort((a,b)=>JAB.findIndex(j=>j[0]===a.jab)-JAB.findIndex(j=>j[0]===b.jab));
function orgPage(){let o=S.org,k=S.kem.find(x=>x.id===selOrg)||S.kem.find(x=>x.bph)||S.kem[0],kem=S.kem.filter(x=>!x.bph),bph=S.kem.find(x=>x.bph),l=byJab(k.id);
return `${head('Organisasi','Kelola data organisasi, kementerian, dan struktur kabinet',isAdmin()?`<button class="btn" onclick="openForm('org',1)">✎ Edit Informasi</button>`:'')}${CONS('Nama organisasi wajib; deskripsi, visi, dan misi opsional. Kementerian yang masih memiliki penghuni tidak dapat dihapus; BPH Kabinet tidak dapat dihapus.')}
<div class="card" style="margin-bottom:16px"><h3>${esc(o.nama)}</h3><p><b>Deskripsi:</b> ${o.desc?esc(o.desc):NA}</p><div class="grid2" style="grid-template-columns:1fr 1fr"><div><b>Visi</b><p>${o.visi?esc(o.visi):NA}</p></div><div><b>Misi</b>${o.misi?`<ol style="margin:6px 0 0;padding-left:18px">${o.misi.split('\n').filter(x=>x.trim()).map(x=>`<li>${esc(x)}</li>`).join('')}</ol>`:`<p>${NA}</p>`}</div></div></div>
<div class="card" style="margin-bottom:16px"><h3>Diagram Organogram</h3><div class="org"><div class="orgnode bph ${k.id===bph?.id?'on':''}" onclick="selOrg='${bph?.id}';render()">${esc(bph?.nama||'BPH Kabinet')}</div><div class="vline"></div><div class="orgrow">${kem.map(x=>`<div class="orgnode ${k.id===x.id?'on':''}" onclick="selOrg='${esc(x.id)}';render()">${esc(x.nama)}</div>`).join('')}</div></div><p class="muted" style="text-align:center;margin:12px 0 0;font-size:12px">Tekan salah satu kotak untuk melihat deskripsi dan daftar insan.</p></div>
<div class="card tablecard" style="margin-bottom:16px"><div class="tabletop"><div><h3>${esc(k.nama)}</h3><span>Deskripsi: ${k.desc?esc(k.desc):NA}</span></div><span class="pill">${l.length} insan</span></div>${T(['No.','Nama Insan','Jabatan'],l.map((m,i)=>`<tr><td>${i+1}</td><td><b>${esc(m.nama)}</b></td><td>${esc(jn(m.jab))}</td></tr>`),'Belum ada insan.')}</div>
${!isAdmin()?'':`<div class="card tablecard"><div class="tabletop"><h3>Kelola Kementerian</h3>${addBtn('kem','Tambah Kementerian')}</div>${T(['ID','Nama','Deskripsi','Insan','Aksi'],S.kem.map(x=>`<tr><td>${esc(x.id)}</td><td><b>${esc(x.nama)}</b></td><td>${x.desc?esc(x.desc):NA}</td><td>${S.members.filter(m=>m.kem===x.id).length}</td><td>${act('kem',x.id)}</td></tr>`),'Belum ada kementerian.')}</div>`}`}
function bidangPage(){return `${head('Bidang','Kelola bidang pembinaan, mentor, dan insan',addBtn('bid','Tambah Bidang'))}${CONS('Nama bidang dan mentor wajib; deskripsi opsional. Bidang yang masih memiliki penghuni tidak dapat dihapus.')}<div class="card" style="margin-bottom:16px"><h3>Deskripsi</h3><p style="margin:0">Asrama Kepemimpinan memiliki ${S.bid.length} bidang: ${S.bid.map(b=>esc(b.nama)).join(', ')}. Setiap bidang dibimbing oleh seorang mentor.</p></div><div class="fgrid">${S.bid.map(b=>{let l=S.members.filter(m=>m.bid===b.id);return `<div class="card"><h3>${esc(b.nama)}</h3><p>${b.desc?esc(b.desc):NA}</p><p><span class="muted">Mentor:</span> <b>${esc(b.mentor)}</b></p><p class="muted" style="margin-bottom:6px">Insan (${l.length}):</p><ul style="margin:0 0 12px;padding-left:18px;max-height:240px;overflow:auto">${l.map(m=>`<li>${esc(m.nama)}</li>`).join('')}</ul>${act('bid',b.id)}</div>`}).join('')}</div>`}
function fasPage(){return `${head('Fasilitas','Kelola daftar fasilitas, deskripsi, dan foto',addBtn('fas','Tambah Fasilitas'))}${CONS('Jenis fasilitas wajib; deskripsi dan foto opsional. Fasilitas yang dipakai data pengaduan tidak dapat dihapus. Klik foto untuk memperbesar.')}<div class="fgrid">${S.fas.map(f=>`<div class="card"><div class="fphoto ${f.foto?'zoom':''}" ${f.foto?`onclick="openPhoto('${esc(f.id)}')" title="Klik untuk memperbesar"`:''}>${f.foto?`<img src="${esc(f.foto)}" alt="${esc(f.nama)}" loading="lazy">`:`<span>🖼️<small>Belum ada foto</small></span>`}</div><h3 style="margin-bottom:6px">${esc(f.nama)}</h3><p class="muted" style="margin:0 0 10px">${f.desc?esc(f.desc):'Belum ada deskripsi.'}</p><span class="pill">${S.complaints.filter(c=>c.jenis===f.id).length} pengaduan</span><div style="margin-top:10px">${act('fas',f.id)}</div></div>`).join('')}</div>`}
let USER=null,lrole='admin';
async function api(a,body){const r=await fetch('api.php?a='+a,{method:body?'POST':'GET',headers:{'Content-Type':'application/json'},body:body?JSON.stringify(body):undefined,credentials:'same-origin'});
const j=await r.json().catch(()=>({error:'Respons server tidak valid'}));if(!r.ok)throw new Error(j.error||'Gagal');return j}
async function loadState(){const r=await api('state');USER=r.user;if(r.state)S=r.state}
async function persist(e,rec,isEdit,msg){try{await api('save',{e,rec,isEdit});toast(msg)}catch(x){toast(x.message)}await loadState();render()}
async function remove(e,id,msg){try{await api('del',{e,id});toast(msg)}catch(x){toast(x.message)}await loadState();render()}
const isAdmin=()=>!!USER&&USER.role==='admin';
function meCard(){let m=S.members.find(x=>String(x.id)===String(USER&&USER.id));if(!m)return '';let rm=occ(m.kamar).filter(x=>x.id!==m.id).map(x=>x.nama).join(', ')||'-';
return `<div class="card" style="margin-bottom:16px"><h3>Halo, ${esc(m.nama)} 👋</h3><div class="mecard"><div><small>Kamar</small><b>${esc(m.kamar)}</b></div><div><small>Teman sekamar</small><b>${esc(rm)}</b></div><div><small>Bidang</small><b>${esc(nm(S.bid,m.bid))}</b></div><div><small>Kementerian · Jabatan</small><b>${esc(nm(S.kem,m.kem))} · ${esc(jn(m.jab))}</b></div></div></div>`}
function setRole(r){lrole=r;document.querySelectorAll('.roletabs button').forEach(b=>b.classList.toggle('active',b.dataset.role===r));$('#lu').textContent=r==='admin'?'Username':'ID Insan';$('#lun').placeholder=r==='admin'?'admin':'contoh: 1';$('#lerr').textContent='';
$('#lhint').innerHTML=r==='admin'?'<b>Admin:</b> masuk dengan username dan password admin dari pengelola':'<b>Insan:</b> username = ID Insan (lihat Data Penghuni), password = tanggal lahir format <b>DDMMYYYY</b> (contoh 25092006).'}
async function doLogin(ev){if(ev&&ev.preventDefault)ev.preventDefault();
try{const r=await api('login',{role:lrole,u:$('#lun').value.trim(),p:$('#lpw').value});USER=r.user;S=r.state;applyAuth()}catch(e){$('#lerr').textContent=e.message}}
async function doLogout(){try{await api('logout',{})}catch(e){}USER=null;applyAuth()}
function applyAuth(keep){
if(USER&&USER.role==='insan'&&!S.members.some(m=>String(m.id)===String(USER.id))){USER=null;try{sessionStorage.removeItem('akp-user')}catch(e){}}
const on=!!USER;$('#login').style.display=on?'none':'flex';document.querySelector('.app').style.display=on?'flex':'none';
if(!on){setRole('admin');$('#lun').value='';$('#lpw').value='';closeModal();return}
const ad=isAdmin(),m=ad?null:S.members.find(x=>String(x.id)===String(USER.id));
$('#pname').textContent=ad?'Administrator':m.nama;$('#prole').textContent=ad?'Pengelola Asrama':'Insan · '+nm(S.bid,m.bid);$('#pav').textContent=(ad?'A':m.nama[0]).toUpperCase();
if(keep)render();else go('dashboard')}
document.querySelectorAll('.roletabs button').forEach(b=>b.onclick=()=>setRole(b.dataset.role));
document.querySelectorAll('.nav button[data-page]').forEach(b=>b.onclick=()=>go(b.dataset.page));
$('#masterbtn').onclick=()=>{let s=$('#sub');s.classList.toggle('open');$('#caret').textContent=s.classList.contains('open')?'▴':'▾'};
$('#lhint').innerHTML='';applyAuth();
loadState().then(()=>applyAuth(true));

