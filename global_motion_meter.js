/* Actual DSP snapshot meter. No timer and no generated modulation. */
autowatch=1;inlets=1;outlets=0;
mgraphics.init();mgraphics.relative_coords=0;mgraphics.autofill=0;
var output=0,cycle=0,hasSample=false,unipolar=false;
function meter(value,phase,positive){
 value=Number(value);phase=Number(phase);if(!isFinite(value)||!isFinite(phase))return;
 unipolar=Number(positive)>0;output=Math.max(unipolar?0:-1,Math.min(1,value));cycle=Math.max(0,Math.min(1,phase));hasSample=true;mgraphics.redraw();
}
function paint(){
 var w=box.rect[2]-box.rect[0],h=box.rect[3]-box.rect[1],g=mgraphics;
 g.set_source_rgba(.055,.065,.08,1);g.rectangle(0,0,w,h);g.fill();
 var origin=unipolar?2:w/2;
 g.set_source_rgba(.22,.26,.29,1);g.set_line_width(1);g.move_to(origin,3);g.line_to(origin,h-7);g.stroke();
 if(hasSample){
  var x=unipolar?2+output*(w-4):w/2+output*(w/2-2);
  g.set_source_rgba(unipolar?1:.73,unipolar?.66:.90,unipolar?.30:.43,1);g.rectangle(Math.min(origin,x),4,Math.max(2,Math.abs(x-origin)),Math.max(2,h-13));g.fill();
  g.set_source_rgba(.61,.67,.70,1);g.rectangle(2,h-5,(w-4)*cycle,2);g.fill();
 }
}
function onresize(){mgraphics.redraw();}
