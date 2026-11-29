#!/usr/bin/env node
const fs=require("node:fs"),path=require("node:path"),assert=require("node:assert/strict"),crypto=require("node:crypto");
const {makeLoader}=require("./load_room.js"),{decodeSnapshot,renderRoom,png1}=require("./render_room.js");
const root=path.resolve(__dirname,".."),out=process.argv[2]||path.join(root,"analysis/independent_loader");
const fixtures=[
  {
    "name": "movie_new_game_ready",
    "room": 150,
    "pose": [
      202,
      1,
      72,
      3,
      154,
      3,
      32,
      36
    ]
  },
  {
    "name": "movie_move_test",
    "room": 150,
    "pose": [
      202,
      1,
      70,
      3,
      154,
      3,
      32,
      36
    ]
  },
  {
    "name": "replay_frame_2500",
    "room": 151,
    "pose": [
      168,
      10,
      84,
      3,
      101,
      3,
      32,
      36
    ]
  }
];
const raw=fs.readFileSync(path.join(root,"assets/raw/game_memory_5B00_FFFF.bin")),loader=makeLoader(raw);
let totals={rooms:0,objects:0,doors:0,distinct_templates:0,actor_slots:0},ts=new Set(),examples=[];
for(let id=1;id<256;id++){let a=loader.load(id);totals.rooms++;totals.objects+=a.objects;totals.doors+=a.doors;totals.actor_slots+=a.records.filter(r=>r.bytes[1]<0xa6).length;ts.add(a.template)}totals.distinct_templates=ts.size;
assert.equal(totals.rooms,255);assert.equal(totals.objects,763);assert.equal(totals.doors,1476);assert.equal(totals.distinct_templates,38);
fs.mkdirSync(out,{recursive:true});
for(let f of fixtures){
 const input=fs.readFileSync(path.join(root,"snapshots",f.name+".z80")),s=decodeSnapshot(input),l=loader.load(f.room),m=l.state;
 let recordDiff=[],dirtyDifferences=0;
 for(let r of l.records){let got=r.bytes.slice(0,8),expected=[...s.slice(r.address,r.address+8)];if(got[0]!==expected[0]&&(got[0]&254)===(expected[0]&254))dirtyDifferences++;got[0]&=254;expected[0]&=254;if(got.some((x,j)=>x!==expected[j]))recordDiff.push({address:r.address,got,expected})}
 let wallDiff=[...m.slice(0x8430,0x843c)].filter((x,j)=>x!==s[0x8430+j]).length,patchDiff=0;for(let p=0xa40c;p<0xa40c+118;p++)if(m[p]!==s[p])patchDiff++;
 let wallPointerDiff=[0xf1cd,0xf1ce,0xf1d2,0xf1d3,0xf1d5,0xf049,0xf058,0xf1b5].filter(p=>m[p]!==s[p]).length;
 m.set(f.pose,0x8200);let render=renderRoom(m),all=0,roomDiff=0;
 for(let y=0;y<168;y++)for(let x=0;x<256;x++){let ref=(s[0x4000+((y&192)<<5)+((y&7)<<8)+((y&56)<<2)+(x>>3)]>>(7-(x&7)))&1;if(render.rendered[y*256+x]!==ref){all++;if(x>=24||y<152)roomDiff++}}
 let row={name:f.name,room:f.room,pose:f.pose,records:l.records.length,record_first_eight_mismatches_ignoring_dirty:recordDiff,dirty_flag_differences:dirtyDifferences,wall_geometry_mismatches:wallDiff,doorway_patch_mismatches:patchDiff,wall_pointer_and_offset_mismatches:wallPointerDiff,visible_objects:render.report.visible_objects,wall_segments:render.report.wall_segments,depth_cycle_fallbacks:render.report.depth_cycle_fallbacks,all_different_pixels:all,room_different_pixels:roomDiff,reference_blob:crypto.createHash("sha1").update("blob "+input.length+"\0").update(input).digest("hex")};
 assert.equal(recordDiff.length,0);assert.equal(wallDiff,0);assert.equal(patchDiff,0);assert.equal(wallPointerDiff,0);assert.equal(roomDiff,0);assert.equal(all,38);
 examples.push(row);fs.writeFileSync(path.join(out,f.name+".png"),Buffer.from(png1(render.rendered,256,168)));
}
const report={scope:"Fresh packed-room construction; all room IDs aggregate-count checked; 3 original gameplay display comparisons with supplied actor poses, not gameplay simulation.",totals,examples};
fs.writeFileSync(path.join(out,"validation.json"),JSON.stringify(report,null,2)+"\n");console.log(JSON.stringify(report,null,2));
