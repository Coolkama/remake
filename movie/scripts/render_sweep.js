#!/usr/bin/env node
// Fresh-room rendering smoke test. No emulator or gameplay state is used.
const fs=require("node:fs"),path=require("node:path"),assert=require("node:assert/strict");
const {makeLoader}=require("./load_room.js"),{renderRoom,decodeSnapshot}=require("./render_room.js");
const root=path.resolve(__dirname,"..");
const loader=makeLoader(fs.readFileSync(path.join(root,"assets/raw/game_memory_5B00_FFFF.bin")));
const cases=[],failures=[],templateSet=new Set();
for(let id=1;id<=255;id++){try{let l=loader.load(id),r=renderRoom(l.state);templateSet.add(l.template);cases.push({room:id,template:l.template,objects:r.report.visible_objects,walls:r.report.wall_segments,cycles:r.report.depth_cycle_fallbacks,lit_pixels:r.rendered.reduce((a,b)=>a+b,0)});}catch(e){failures.push({room:id,error:String(e)})}}
const regressions=[];
for(const [name,mode] of [["movie_new_game_ready","logical"],["movie_move_test","logical"],["replay_frame_2500","displayed"]]){
 const m=decodeSnapshot(fs.readFileSync(path.join(root,"snapshots",name+".z80"))),r=renderRoom(m,mode);
 regressions.push({snapshot:"movie/snapshots/"+name+".z80",room:r.report.room,room_different_pixels:r.report.room_different_pixels,all_different_pixels:r.report.all_different_pixels});
}
const report={scope:"Fresh-state renderability sweep without player or persistent actors; not visual-equivalence proof for all rooms. Three original gameplay snapshots separately checked.",rooms_attempted:255,rooms_rendered:cases.length,templates_rendered:templateSet.size,nonempty_renders:cases.filter(x=>x.lit_pixels>0).length,depth_cycle_fallback_rooms:cases.filter(x=>x.cycles).length,failures,regressions,cases};
const out=process.argv[2]||path.join(root,"analysis/render_sweep.json");fs.writeFileSync(out,JSON.stringify(report,null,2)+"\n");console.log(JSON.stringify({...report,cases:undefined},null,2));assert.equal(failures.length,0);assert.equal(cases.length,255);assert.equal(templateSet.size,38);assert.ok(regressions.every(x=>x.room_different_pixels===0));
