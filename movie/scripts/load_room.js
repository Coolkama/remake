#!/usr/bin/env node
// Original packed-room loader, fresh initial state; no emulation or snapshot room records.
// Callers supply the persistent actor pose and explicit low R bits for initial actor facing.
function makeLoader(raw){
 const m=new Uint8Array(65536);if(raw.length!==42240)throw Error("invalid image length");m.set(raw,0x5b00);
 const word=p=>m[p]|m[p+1]<<8,rol=(v,n)=>((v<<(n%8))|(v>>>(8-n%8)))&255;
 function index(base,count){let out=[];for(let p=base,i=0;i<count;i++){let n=m[p];if(!n)throw Error("bad record");out.push([p,n]);p+=n}return out}
 const rooms=index(0x5b00,256),templates=index(0x7f00,38);
 function pos(p){let v=m[p];if(v&1)return [m[p+1],m[p+2],v>>1,p+3];let w=word(0xb846+v);return [64+2*(w&63),64+2*((w>>6)&63),32,p+1]}
 for(const [p,n] of rooms){if(n<=3)continue;let flags=m[p+2],q=p+3+(flags>>5)+1,positions=[];for(let i=0;i<(flags&15);i++){let [x,y,z,r]=pos(q);positions.push([x,y,z]);q=r}for(let i=0;i<positions.length;i++){let [x,y,z]=positions[i];if(m[q+4*i]===255)throw Error("link in movable slots");m.set([2*z+1,x,y],q+4*i+1)}}
 function stream(p,n,path=[]){if(path.includes(p))throw Error("recursive stream");let start=p,end=p+n,rs=[];while(p<end){let k=m[p++];if(k===255){rs.push(...stream(word(p),m[p+2],[...path,start]));p+=3}else{let [x,y,z,q]=pos(p);rs.push({k,x,y,z});p=q}}if(p!==end)throw Error("bad stream");return rs}
 // actorR is the supplied low two bits of R at 6E7A, not a simulated Z80 refresh register.
 function load(id,actorR=0){
   if(!Number.isInteger(id)||id<1||id>255)throw Error("invalid room id");
   const [p,n]=rooms[id],flags=m[p+2],tid=(m[p+1]&31)^((flags&16)<<1),[tp,tn]=templates[tid],t=[...m.slice(tp,tp+tn)],g=[...m.slice(0x7fc0+4*(t[2]&15),0x7fc4+4*(t[2]&15))];
   const state=m.slice(),ww=(p,v)=>{state[p]=v&255;state[p+1]=v>>8};
   let ox=g[0],oy=g[1]+(id>=252?2:0),dx=g[2]-64,dy=g[3]-64,maskX=(1<<(dx>>4))-1,maskY=(1<<(dy>>4))-1;
   const masks=[maskY,maskY,maskX,maskX];for(const code of t.slice(3))masks[code&3]&=rol(0x7e,2*((code&12)/4+1));
   const wall=[ox,oy+32,masks[0],ox+dx,oy+32-(dx>>1),masks[1],ox,oy+24,masks[2],ox+dy,oy+24+(dy>>1),masks[3]];
   state[0x8154]=id;state[0xf049]=ox;state[0xf058]=oy;state[0x6b9a]=g[2];state[0x6bae]=g[3];state[0xf1b5]=t[1]&15;state[0x6f5c]=m[p+1]>>5;state.set(wall,0x8430);
   const wallGraphic=0xe9+((t[2]>>4)&7),wallPtr=word(0xd000+2*wallGraphic);ww(0xf1cd,t[2]&128?0x843d:0x844f);ww(0xf1d2,wallPtr+1);state[0xf1d5]=1;
   if(tn>3){state.set(m.slice(0x9b25,0x9b39),0xa40c);let src=0x9b39,dst=0xa420,bp=wallPtr+3;state[dst]=m[bp]|m[src];
     for(let i=0;i<24;i++){if(i){state[++dst]=m[++bp];src++;}bp++;state[++dst]=m[++src];}
     src-=42;for(let i=0;i<25;i++){state[++dst]=m[++bp];src++;bp++;state[++dst]=m[++src];}
   }
   state.fill(0,0x8100,0x8401);
   const records=[];let address=0x8220;
   function add(bytes){let size=bytes[0]&8?32:16;let row=new Uint8Array(size);row.set(bytes);state.set(row,address);records.push({address,bytes:[...row]});address+=size;if(address>0x8400)throw Error("arena overflow")}
   for(const code of t.slice(3)){let along=96+((code&12)<<3),axis=!!(code&2),x=axis?along:code&1?g[2]+4:60,y=axis?(code&1?g[3]+4:60):along,f=128|(code&2);add([f,0xe2,x,2,y,2,71,6]);const dx=axis?3:6,dy=axis?6:3;add([f,(code+1)&2?0xe3:0xe5,x+(axis?12:0),dx,y+(axis?0:-12),dy,33,49]);add([f,0xe4,x+(axis?-12:0),dx,y+(axis?0:12),dy,33,49])}
   let objects=[];
   if(n>3){let q=p+3+(flags>>5)+1;for(let i=0;i<(flags&15);i++)q=pos(q)[3];objects=stream(q,p+n-q);for(let i=0;i<objects.length;i++){let {k,x,y,z}=objects[i],dir=(m[p+3+(i>>2)]>>(2*(i&3)))&3,d=word(0x7d00+2*k),ex=d&31,ey=(d>>5)&31,ez=d>>10;let f=128|((dir&1)<<2)|(dir&2),sprite=k;let extra={};if(dir===1||dir===2)[ex,ey]=[ey,ex];let index=[...m.slice(0x9cf2,0x9cf9)].lastIndexOf(k);if(index>=0){f|=8;extra[0x15]=1;extra[0x16]=index*2;extra[0x17]=15}
       index=[...m.slice(0x87ea,0x87ee)].indexOf(k);if(index>=0){if(f&2)f|=64;extra[0x17]=19;if(index>=2){extra[0x1c]=12;z=68}}
       if(i<(flags&15)){if(k>=0xa6){f|=24;let j=[...m.slice(0x962e,0x9634)].indexOf(k);extra[0x1f]=k===0xa9?0:j<0?2:j>=4?3:1;}else if(z<32){f=0x88;sprite=0;ez=0}else{ex=ey=3;ez=36;extra[0x1f]=extra[0x1b]=2;let group=k>>3,base=group===0?31:group===1?0:66;extra[0x1c]=base;let r=actorR&3;f=([0x8a,0xa8,0xca,0xe8])[r];sprite=(base+(((f>>>1)^f)&32?1:88))&255;extra[0x1d]=m[0xb4af+(k&7)]}}
       let row=new Uint8Array(f&8?32:16);row.set([f,sprite,x,ex,y,ey,z,ez]);for(const [k,v] of Object.entries(extra))if(+k<row.length)row[k]=v;add(row);
   }}
   // Explicit blank records reserve space for player, persistent NPCs and overlays.
   for(let p=0x8100;p<0x8220;p+=32)state[p]=0x88;
   return {state,records,room:id,template:tid,geometry:g,wall,doors:(tn-3)*3,objects:objects.length};
 }
 return {load,initialised:m};
}
module.exports={makeLoader};
