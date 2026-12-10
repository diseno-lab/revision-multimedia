// Almacenamiento local compatible con la parte de la API de R2 que usa el Worker.
// Con dir guarda en disco (vista previa); sin dir guarda en memoria (pruebas).
import {mkdirSync,writeFileSync,readFileSync,existsSync,rmSync,readdirSync,openSync,readSync,closeSync,statSync} from 'node:fs';
import {join} from 'node:path';import {randomUUID} from 'node:crypto';
async function toBuffer(body){if(body==null)return Buffer.alloc(0);if(Buffer.isBuffer(body))return body;if(body instanceof Uint8Array)return Buffer.from(body);const chunks=[];for await(const c of body)chunks.push(Buffer.from(c));return Buffer.concat(chunks)}
export function createLocalR2(dir){const mem=new Map(),parts=new Map();const safe=k=>k.replace(/[^\w.-]/g,'_');
 if(dir)mkdirSync(join(dir,'uploads'),{recursive:true});
 const put=(key,buf)=>{if(dir)writeFileSync(join(dir,safe(key)),buf);else mem.set(key,buf)};
 const has=key=>dir?existsSync(join(dir,safe(key))):mem.has(key);
 const size=key=>dir?statSync(join(dir,safe(key))).size:mem.get(key).length;
 const slice=(key,off,len)=>{if(!dir)return mem.get(key).subarray(off,off+len);const fd=openSync(join(dir,safe(key)),'r');const b=Buffer.alloc(len);readSync(fd,b,0,len,off);closeSync(fd);return b};
 const upload=(key,uploadId)=>({key,uploadId,
  async uploadPart(n,body){const buf=await toBuffer(body);if(dir){const d=join(dir,'uploads',uploadId);mkdirSync(d,{recursive:true});writeFileSync(join(d,String(n)),buf)}else{if(!parts.has(uploadId))parts.set(uploadId,new Map());parts.get(uploadId).set(n,buf)}return {partNumber:n,etag:'etag-'+n+'-'+buf.length}},
  async complete(list){const bufs=list.sort((a,b)=>a.partNumber-b.partNumber).map(p=>dir?readFileSync(join(dir,'uploads',uploadId,String(p.partNumber))):parts.get(uploadId).get(p.partNumber));put(key,Buffer.concat(bufs));if(dir)rmSync(join(dir,'uploads',uploadId),{recursive:true,force:true});else parts.delete(uploadId);return {key}},
  async abort(){if(dir)rmSync(join(dir,'uploads',uploadId),{recursive:true,force:true});else parts.delete(uploadId)}});
 return {async createMultipartUpload(key){return upload(key,randomUUID())},resumeMultipartUpload:upload,
  async get(key,opts={}){if(!has(key))return null;const total=size(key);const off=opts.range?.offset||0,len=opts.range?.length??total-off;const data=slice(key,off,len);return {size:total,body:data}}}}
