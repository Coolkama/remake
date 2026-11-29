#!/usr/bin/env node
// Run known saved-state comparisons without classifying title/mid-redraw frames as rooms.
const fs=require("node:fs"),path=require("node:path"),crypto=require("node:crypto"),assert=require("node:assert/strict");
const {decodeSnapshot,renderRoom,png1}=require("./render_room.js");
const root=path.resolve(__dirname,".."),out=process.argv[2]||path.join(root,"analysis/render_suite");
const fixtures=[
  [
    "movie_new_game_ready",
    "gameplay"
  ],
  [
    "movie_move_test",
    "gameplay"
  ],
  [
    "replay_frame_2500",
    "gameplay"
  ],
  [
    "movie_native_start",
    "intermediate_redraw"
  ],
  [
    "movie_playable",
    "intermediate_redraw"
  ],
  [
    "movie_new_game",
    "non_room_display"
  ],
  [
    "movie_attract_150s",
    "non_room_display"
  ],
  [
    "replay_frame_250",
    "non_room_display"
  ],
  [
    "replay_frame_1000",
    "non_room_display"
  ],
  [
    "movie_replay_end",
    "non_room_display"
  ]
];
const results=[];
fs.mkdirSync(out,{recursive:true});
for(const [name,classification] of fixtures){
 const input=fs.readFileSync(path.join(root,"snapshots",name+".z80")),m=decodeSnapshot(input);
 const {report:r}=renderRoom(m);
 const row={name,pc:(input[32]|input[33]<<8).toString(16).toUpperCase().padStart(4,"0"),room:r.room,classification,visible_objects:r.visible_objects,wall_segments:r.wall_segments,logical_projection_mismatches:r.projection_mismatches.length,logical_all_different_pixels:r.all_different_pixels,logical_room_different_pixels:r.room_different_pixels,source_blob_sha:crypto.createHash("sha1").update("blob "+input.length+"\0").update(input).digest("hex")};
 if(classification==="gameplay"){
   const stored=renderRoom(m,"stored"),displayed=renderRoom(m,"displayed");
   row.stored_room_different_pixels=stored.report.room_different_pixels;
   row.displayed_room_different_pixels=displayed.report.room_different_pixels;
   row.displayed_all_different_pixels=displayed.report.all_different_pixels;
   assert.equal(displayed.report.room_different_pixels,0,name);
   assert.equal(displayed.report.all_different_pixels,38,name);
   assert.deepEqual(displayed.report.difference_bounds,[2,156,15,163],name);
   assert.equal(displayed.report.depth_cycle_fallbacks,0,name);
   if(name==="replay_frame_2500"){
     assert.equal(r.room,"97");
     assert.equal(r.room_different_pixels,195);
     assert.equal(r.projection_mismatches.length,1);
     row.pending_projection=r.projection_mismatches[0];
     const images={logical:renderRoom(m).rendered,displayed:displayed.rendered,reference:displayed.reference,difference:displayed.difference};
     for(const [key,pixels] of Object.entries(images))fs.writeFileSync(path.join(out,"room_97_"+key+".png"),Buffer.from(png1(pixels,256,168)));
   }else{assert.equal(r.room,"96");assert.equal(r.room_different_pixels,0);assert.equal(r.projection_mismatches.length,0);}
 }
 results.push(row);
}
const report={scope:"Three gameplay display comparisons; seven other saved states retained as diagnostics, not passes. The 24x16 indicator exclusion and 168-row crop are unchanged.",results};
fs.writeFileSync(path.join(out,"validation.json"),JSON.stringify(report,null,2)+"\n");
console.log(JSON.stringify(report,null,2));
