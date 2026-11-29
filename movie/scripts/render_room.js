#!/usr/bin/env node
// Independent Movie room compositor. Node.js, no dependencies.
// Usage: node movie/scripts/render_room.js [snapshot.z80] [output-directory] [logical|stored|displayed]
function decodeSnapshot(a){
  if(a[6]||a[7])throw Error("Only extended 48K Z80 snapshots supported");
  let p=32+(a[30]|a[31]<<8),m=new Uint8Array(65536),pages=new Set();
  while(p+3<=a.length){let n=a[p]|a[p+1]<<8,page=a[p+2];p+=3;let dest={8:0x4000,4:0x8000,5:0xc000}[page];if(dest===undefined||pages.has(page))throw Error("Not a three-page 48K snapshot");let end=p+(n===65535?16384:n),off=0;if(end>a.length)throw Error("Truncated snapshot");while(p<end){let c=a[p++];if(n!==65535&&c===237&&a[p]===237){p++;let count=a[p++],val=a[p++];for(let j=0;j<count;j++)m[dest+off++]=val;}else m[dest+off++]=c;}if(off!==16384)throw Error("Invalid page length");pages.add(page);}
  if(p!==a.length||pages.size!==3)throw Error("Incomplete 48K snapshot");return m;
}
function renderRoom(m,mode="logical"){
  if(!["logical","stored","displayed"].includes(mode))throw Error("Unknown render mode: "+mode);
  const word=p=>m[p]+256*m[p+1],rev=b=>{let a=0;for(let i=0;i<8;i++)a=a*2+((b>>i)&1);return a};
  function decode(p,flipY=false){let head=m[p],h=m[p+1],w=(head&7)+1,k=head>>6,parts=[];if(k===0){for(let i=0;i<((head>>4)&3)+1+((head>>3)&1);i++){let q=p+2+i*5;parts.push([m[q],word(q+1),word(q+3)])}}else if(k===1)parts.push([h,p+4,word(p+2)]);else if(k===2)parts.push([h,p+2,p+2+w*h]);else parts.push([h,p+2,-1]);let bitmap=[],mask=[];if(p<0x5b00||p>=0xe000||!h||h>64||parts.reduce((n,x)=>n+x[0],0)!==h)throw Error("Unsupported sprite "+p.toString(16));if(flipY&&k===3)throw Error("Vertical reflection of unmasked sprites not supported");for(const [hh,b,ma] of parts)for(let j=0;j<hh*w;j++){let i=flipY?(hh-1-Math.floor(j/w))*w+j%w:j;bitmap.push(m[b+i]);mask.push(ma<0?0:rev(m[ma+i]))}return {h,w,bitmap,mask}}
  function project(p){let [f,id,x,ex,y,ey,z]=m.slice(p,p+7),i=f&2?0x6997:0x695f,g=254;while(true){let a=m[++i];if(!a){g=0;break}if(a===255)g=(g+1)&255;if(a===id)break}g=(g+(id<164?2:0))&255;let sx=(x-ex+y-ey+m[0xf049]-128-g)&255;if(!sx)sx=1;let q=(y-ey-x-ex)&255;let sy=(((q<<24)>>25)+z+m[0xf058])&255;let ptr=word(0xd000+2*id);let w=((m[ptr]&7)+1)*8,h=m[ptr+1];if(!ptr)throw Error("Missing sprite pointer");if(sx+w>=256){sx=m[p+16];w=m[p+17]}return [sx,w,sy,h,ptr+1]}
  let objects=[],projectionMismatches=[];
  for(let p=0x8100;m[p]&&p<0x8400;p+=m[p]&8?32:16){let [f,id,x,ex,y,ey,z,ez]=m.slice(p,p+8);if(!id)continue;let logical=project(p);let original=[...m.slice(p+8,p+12),word(p+12)];if(logical.some((x,i)=>x!==original[i]))projectionMismatches.push({address:p,computed:logical,stored:original});let displayed=f&8?[...m.slice(p+16,p+20),word(p+14)]:original;let [sx,w,sy,h,ptr]=mode==="stored"?original:mode==="displayed"?displayed:logical;objects.push({p,f,id,x,ex,y,ey,z,ez,sx,w,sy,h,ptr:ptr-1})}
  function relation(a,b){let key=0;for(const [p,e,vert] of [["x","ex",false],["y","ey",false],["z","ez",true]]){let amin=a[p]-(vert?0:a[e]),amax=a[p]+a[e],bmin=b[p]-(vert?0:b[e]),bmax=b[p]+b[e];key=3*key+(amin>=bmax?0:bmin>=amax?2:1)}return m[0xf6be+key]===1}
  let rem=objects.slice(),order=[],cycles=0;
  while(rem.length){let a=rem[0],seen=new Set([a.p]);while(true){let b=rem.find(b=>a!==b&&relation(a,b));if(!b)break;if(seen.has(b.p)){a=b;cycles++;break}seen.add(b.p);a=b}order.push(a);rem=rem.filter(b=>b!==a)}
  let pix=new Uint8Array(256*192),walls=0;
  function draw(s,x,y,flip){for(let r=0;r<s.h;r++)for(let i=0;i<s.w*8;i++){let sr=s.h-1-r,si=flip?s.w*8-1-i:i,j=sr*s.w+(si>>3),bit=7-(si&7),xx=x+i,yy=191-y-r;if(xx<0||xx>=256||yy<0||yy>=192)continue;let p=yy*256+xx;pix[p]=(pix[p]&((s.mask[j]>>bit)&1))|((s.bitmap[j]>>bit)&1)}}
  let wallFlags=m[0xf1b5];
  for(let side=3;side>=0;side--){if(!(wallFlags&(1<<(3-side))))continue;let k=side+1,base=0x8430+side*3,x=m[base],y=m[base+1],mask=m[base+2],step=k>=3?-8:8,c=k>=3?2:0;let ptr=(k&2)?word(0xf1cd):word(0xf1d2);if(!(k&2))c^=m[0xf1d5];let s=decode(ptr-1);for(let i=0;i<8;i++)if(mask&(1<<i)){draw(s,x+i*16,y+i*step,Boolean(c&2));walls++}}
  for(const a of order){draw(decode(a.ptr,Boolean(a.f&4)),a.sx,a.sy,Boolean(a.f&2))}
  const height=168,width=256,reference=new Uint8Array(width*height),rendered=pix.slice(0,width*height),difference=new Uint8Array(width*height);let different=0,roomDifferent=0,excluded=0,bounds=[256,168,-1,-1],falsePositive=0,falseNegative=0;
  for(let y=0;y<height;y++)for(let x=0;x<width;x++){let i=y*width+x;reference[i]=(m[0x4000+((y&192)<<5)+((y&7)<<8)+((y&56)<<2)+(x>>3)]>>(7-(x&7)))&1;let hud=x<24&&y>=152;if(hud)excluded++;if(reference[i]!==rendered[i]){different++;difference[i]=1;if(!hud)roomDifferent++;if(rendered[i])falsePositive++;else falseNegative++;bounds=[Math.min(bounds[0],x),Math.min(bounds[1],y),Math.max(bounds[2],x),Math.max(bounds[3],y)]}}
  const report={room:m[0x8154].toString(16).toUpperCase(),width,height,visible_objects:objects.length,wall_segments:walls,projection_mismatches:projectionMismatches,depth_cycle_fallbacks:cycles,draw_order:order.map(a=>({record:a.p.toString(16).toUpperCase(),sprite:a.id.toString(16).toUpperCase()})),compared_pixels:width*height,all_different_pixels:different,false_positive_pixels:falsePositive,false_negative_pixels:falseNegative,difference_bounds:different?bounds:null,hud_exclusion:{x:0,y:152,width:24,height:16},excluded_pixels:excluded,room_compared_pixels:width*height-excluded,room_different_pixels:roomDifferent,scope:"Independent full-frame monochrome bitmap composition from loaded runtime records and sprite bytes; original bitmap read only for comparison. Not room-loader, dirty-rectangle, colour, full HUD, unmasked vertical reflection, or general scene-sort equivalence."};
  if(mode!=="logical")report.projection_source=mode;
  return {report,rendered,reference,difference};
}
function png1(pixels,w,h){
  const be=n=>[(n>>>24)&255,(n>>>16)&255,(n>>>8)&255,n&255];
  const crc=bytes=>{let c=0xffffffff;for(let b of bytes){c^=b;for(let j=0;j<8;j++)c=(c>>>1)^((c&1)?0xedb88320:0)}return (c^0xffffffff)>>>0};
  const chunk=(name,bytes)=>{let t=[...name].map(x=>x.charCodeAt(0)),v=t.concat(bytes);return be(bytes.length).concat(v,be(crc(v)))};
  let raw=[];for(let y=0;y<h;y++){raw.push(0);for(let x=0;x<w;x+=8){let b=0;for(let i=0;i<8;i++)b=(b<<1)|(x+i<w?pixels[y*w+x+i]:0);raw.push(b)}}
  let z=[0x78,1],a=1,b=0;for(let i=0;i<raw.length;i+=65535){let v=raw.slice(i,i+65535),n=v.length;z.push(i+n===raw.length?1:0,n&255,n>>8,(~n)&255,((~n)>>8)&255,...v)}for(let x of raw){a=(a+x)%65521;b=(b+a)%65521}z.push(...be((b<<16)|a));
  return [137,80,78,71,13,10,26,10].concat(chunk("IHDR",be(w).concat(be(h),[1,0,0,0,0])),chunk("IDAT",z),chunk("IEND",[]));
}
if(typeof module!=="undefined")module.exports={decodeSnapshot,renderRoom,png1};
if(typeof require!=="undefined"&&require.main===module){
 const fs=require("node:fs"),path=require("node:path"),crypto=require("node:crypto");
 const root=path.resolve(__dirname,"..");const file=process.argv[2]||path.join(root,"snapshots/movie_new_game_ready.z80");const out=process.argv[3]||path.join(root,"analysis/render_room_96");
 const input=fs.readFileSync(file);const mode=process.argv[4]||"logical";const {report,rendered,reference,difference}=renderRoom(decodeSnapshot(input),mode);
 report.source_snapshot=path.relative(path.dirname(root),path.resolve(file)).split(path.sep).join("/");report.source_blob_sha=crypto.createHash("sha1").update("blob "+input.length+"\0").update(input).digest("hex");
 fs.mkdirSync(out,{recursive:true});for(const [name,pix] of Object.entries({rendered,reference,difference}))fs.writeFileSync(path.join(out,name+".png"),Buffer.from(png1(pix,report.width,report.height)));fs.writeFileSync(path.join(out,"validation.json"),JSON.stringify(report,null,2)+"\n");console.log(JSON.stringify(report,null,2));if(report.room_different_pixels||(mode==="logical"&&report.projection_mismatches.length))process.exitCode=1;
}
