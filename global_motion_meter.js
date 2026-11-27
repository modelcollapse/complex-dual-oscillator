/* Actual DSP snapshot meter. No timer and no generated modulation. */
autowatch=1;inlets=1;outlets=0;
mgraphics.init();mgraphics.relative_coords=0;mgraphics.autofill=0;
var output=0,cycle=0,hasSample=false;
function meter(value,phase){
 value=Number(value);phase=Number(phase);if(!isFinite(value)||!isFinite(phase))return;
 output=Math.max(-1,Math.min(1,value));cycle=Math.max(0,Math.min(1,phase));hasSample=true;mgraphics.redraw();
}
function paint(){
 var w=box.rect[2]-box.rect[0],h=box.rect[3]-box.rect[1],g=mgraphics;
 g.set_source_rgba(.055,.065,.08,1);g.rectangle(0,0,w,h);g.fill();
 g.set_source_rgba(.22,.26,.29,1);g.set_line_width(1);g.move_to(w/2,3);g.line_to(w/2,h-7);g.stroke();
 if(hasSample){
  var x=w/2+output*(w/2-2);
  g.set_source_rgba(.73,.90,.43,1);g.rectangle(Math.min(w/2,x),4,Math.max(2,Math.abs(x-w/2)),Math.max(2,h-13));g.fill();
  g.set_source_rgba(.61,.67,.70,1);g.rectangle(2,h-5,(w-4)*cycle,2);g.fill();
 }
}
function onresize(){mgraphics.redraw();}
