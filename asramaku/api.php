<?php
require __DIR__.'/config/database.php';
session_set_cookie_params(['httponly'=>true,'samesite'=>'Lax']); session_start();
header('Content-Type: application/json; charset=utf-8');
function out($d,$c=200){http_response_code($c);echo json_encode($d,JSON_UNESCAPED_UNICODE);exit;}
function fail($m,$c=400){out(['error'=>$m],$c);}
$pdo=db(); $a=$_GET['a']??'state'; $in=json_decode(file_get_contents('php://input'),true)?:[];
// entitas => [tabel, primary key, field JS => kolom DB]
$E=[
'members'=>['penghuni','id_insan',['id'=>'id_insan','nama'=>'nama','tempat'=>'tempat_lahir','tgl'=>'tgl_lahir','jurusan'=>'jurusan','kamar'=>'id_kamar','kem'=>'id_kementerian','jab'=>'id_jabatan','bid'=>'id_bidang']],
'complaints'=>['pengaduan','id_pengaduan',['id'=>'id_pengaduan','tgl'=>'tanggal','desc'=>'deskripsi','kamar'=>'id_kamar','jenis'=>'id_fasilitas','status'=>'status']],
'rooms'=>['kamar','id_kamar',['id'=>'id_kamar','lantai'=>'lantai','nomor'=>'nomor','ket'=>'keterangan']],
'kem'=>['kementerian','id_kementerian',['id'=>'id_kementerian','nama'=>'nama','desc'=>'deskripsi','bph'=>'is_bph']],
'bid'=>['bidang','id_bidang',['id'=>'id_bidang','nama'=>'nama','mentor'=>'mentor','desc'=>'deskripsi']],
'fas'=>['fasilitas','id_fasilitas',['id'=>'id_fasilitas','nama'=>'nama','desc'=>'deskripsi','foto'=>'foto_path']],
'org'=>['organisasi','id',['id'=>'id','nama'=>'nama','desc'=>'deskripsi','visi'=>'visi','misi'=>'misi']],
];
function state($pdo,$E){$S=[];
  foreach($E as $k=>$def){[$t,$pk,$m]=$def;$sel=[];foreach($m as $j=>$c)$sel[]="`$c` AS `$j`";
    $S[$k]=$pdo->query('SELECT '.implode(',',$sel)." FROM `$t` ORDER BY `$pk`")->fetchAll();}
  $S['org']=$S['org'][0]??['nama'=>'','desc'=>'','visi'=>'','misi'=>''];
  $S['complaints']=array_map(fn($x)=>['id'=>'P'.$x['id']]+$x,$S['complaints']);
  $S['members']=array_map(fn($x)=>['id'=>(string)$x['id']]+$x,$S['members']);
  $S['kem']=array_map(fn($x)=>['bph'=>(bool)$x['bph']]+$x,$S['kem']);
  $S['fas']=array_map(fn($x)=>['foto'=>$x['foto']??'']+$x,$S['fas']);
  return $S;}
function row($pdo,$sql,$p){$s=$pdo->prepare($sql);$s->execute($p);return $s->fetch();}
$me=$_SESSION['u']??null;

if($a==='login'){
  $role=$in['role']??'';$u=strtolower(trim($in['u']??''));$p=trim($in['p']??'');
  $r=row($pdo,'SELECT * FROM users WHERE username=? AND role=?',[$u,$role==='admin'?'admin':'insan']);
  $ok=false;
  if($r){ if($role==='admin') $ok=password_verify($p,$r['password_hash']);
    else{$d=preg_replace('/\D/','',$p); $alt=substr($d,6,2).substr($d,4,2).substr($d,0,4); // terima DDMMYYYY atau YYYYMMDD
      $ok=password_verify($d,$r['password_hash'])||password_verify($alt,$r['password_hash']);} }
  if(!$ok){usleep(500000);fail($role==='admin'?'Username atau password salah.':'ID Insan atau password (tanggal lahir) salah.',401);}
  session_regenerate_id(true);
  $me=$_SESSION['u']=['role'=>$r['role'],'id'=>$r['role']==='admin'?'admin':(string)$r['id_insan']];
  out(['user'=>$me,'state'=>state($pdo,$E)]);
}
if($a==='logout'){session_destroy();out(['ok'=>1]);}
if(!$me) out(['user'=>null]);   // belum login: tidak ada data yang dikirim
if($a==='state') out(['user'=>$me,'state'=>state($pdo,$E)]);

$e=$in['e']??''; if(!isset($E[$e])) fail('Entitas tidak dikenal');
[$t,$pk,$m]=$E[$e]; $admin=$me['role']==='admin';

if($a==='save'){
  $rec=$in['rec']??[]; $edit=!empty($in['isEdit'])||$e==='org';
  if(!$admin){ if($e!=='complaints'||$edit) fail('Tidak diizinkan',403); $rec['status']='Menunggu'; }
  $d=[]; $opt=['desc','ket','foto','visi','misi','bph'];
  foreach($m as $j=>$c){ $v=$rec[$j]??null;
    if($e==='org'&&$j==='id') $v=1;
    if($e==='complaints'&&$j==='id') $v=ctype_digit(ltrim((string)$v,'P'))&&$v!==''?(int)ltrim($v,'P'):null;
    if($j==='bph') $v=$v?1:0;
    if($j==='foto'){ if(is_string($v)&&preg_match('#^data:image/jpeg;base64,(.+)$#',$v,$mm)){
        $bin=base64_decode($mm[1],true); if(!$bin||!@getimagesizefromstring($bin)) fail('Foto tidak valid');
        $f='uploads/'.preg_replace('/\W/','',(string)$rec['id']).'.jpg'; file_put_contents(__DIR__.'/'.$f,$bin); $v=$f; }
      elseif(!is_string($v)||!preg_match('#^uploads/\w+\.jpg$#',$v)) $v=null; }
    if(in_array($j,['desc','ket','visi','misi'])&&$v===null) $v='';
    if($v===null||$v===''){ if(!in_array($j,$opt)&&!($e==='complaints'&&$j==='id')) fail("Field '$j' wajib diisi"); }
    $d[$c]=$v; }
  try{
    if($e==='members'){
      $old=$edit?row($pdo,'SELECT * FROM penghuni WHERE id_insan=?',[$d['id_insan']]):null;
      $n=row($pdo,'SELECT COUNT(*) n FROM penghuni WHERE id_kamar=? AND id_insan<>?',[$d['id_kamar'],$d['id_insan']])['n'];
      if((!$old||$old['id_kamar']!==$d['id_kamar'])&&$n>=2) fail('Kamar '.$d['id_kamar'].' sudah penuh (2 penghuni)');
    }
    if($edit){ $id=$d[$pk]; $set=array_diff_key($d,[$pk=>1]);
      $pdo->prepare("UPDATE `$t` SET ".implode(',',array_map(fn($c)=>"`$c`=?",array_keys($set)))." WHERE `$pk`=?")->execute([...array_values($set),$id]);
    } else { if($d[$pk]===null) unset($d[$pk]);
      $pdo->prepare("INSERT INTO `$t` (`".implode('`,`',array_keys($d))."`) VALUES (".implode(',',array_fill(0,count($d),'?')).")")->execute(array_values($d)); }
    if($e==='members'&&(!$old||$old['tgl_lahir']!==$d['tgl_lahir'])) sync_user($pdo,(int)$d['id_insan'],$d['tgl_lahir']);
  }catch(PDOException $x){ fail($x->getCode()=='23000'?'ID sudah dipakai atau data tidak valid':'Gagal menyimpan data'); }
  out(['ok'=>1]);
}
if($a==='del'){
  if(!$admin||$e==='org') fail('Tidak diizinkan',403);
  $id=$e==='complaints'?(int)ltrim((string)($in['id']??''),'P'):($in['id']??'');
  if($e==='kem'&&row($pdo,'SELECT is_bph FROM kementerian WHERE id_kementerian=?',[$id])['is_bph']??0) fail('BPH Kabinet tidak dapat dihapus');
  try{ if($e==='members') $pdo->prepare('DELETE FROM users WHERE id_insan=?')->execute([$id]);
    $pdo->prepare("DELETE FROM `$t` WHERE `$pk`=?")->execute([$id]);
  }catch(PDOException $x){ fail('Data masih dipakai oleh data lain, tidak bisa dihapus.'); }
  out(['ok'=>1]);
}
fail('Aksi tidak dikenal');
