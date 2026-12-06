<?php
// Sesuaikan dengan MySQL Anda (default XAMPP: user root, password kosong)
const DB_HOST='localhost', DB_NAME='asramakepemimpinan', DB_USER='root', DB_PASS='';
function db(): PDO {
  static $p=null;
  if(!$p) $p=new PDO('mysql:host='.DB_HOST.';dbname='.DB_NAME.';charset=utf8mb4',DB_USER,DB_PASS,[
    PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION, PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC, PDO::ATTR_EMULATE_PREPARES=>false]);
  return $p;
}
// Akun penghuni: username = ID Insan, password awal = tanggal lahir DDMMYYYY (disimpan ter-hash)
function sync_user(PDO $p,int $id,string $tgl): void {
  $h=password_hash(date('dmY',strtotime($tgl)),PASSWORD_DEFAULT);
  $p->prepare("INSERT INTO users (username,password_hash,role,id_insan) VALUES (?,?,'insan',?) ON DUPLICATE KEY UPDATE password_hash=VALUES(password_hash)")->execute([(string)$id,$h,$id]);
}
