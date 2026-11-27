/* Original Max JSUI wavetable browser. Copyright 2026 Bryan Abdul Collins.
 * MIT; see LICENSE_HOST.txt. Displays committed waves and unfinished drafts.
 * Frame selection is navigation only; it never changes sound or playback.
 */
autowatch=1;
inlets=1;
outlets=1;
mgraphics.init();
mgraphics.relative_coords=0;
mgraphics.autofill=0;
var bankLabel='Preparing waveforms…',frameCount=0,selectedFrame=0,bankPage=0;
var frameWaves=[],dirtyFrames=[];
var background=[0.055,0.065,0.08,1],panel=[0.09,0.105,0.13,1];
var foreground=[0.91,0.94,0.94,1],muted=[0.56,0.62,0.65,1];
var accent=[0.72,0.89,0.40,1],edge=[0.23,0.28,0.31,1],pending=[1,0.71,0.35,1];

function begin_bank(label,count,selected) {
 count=Number(count);selected=Number(selected);
 if(!isFinite(count)||count<1||count>32||Math.floor(count)!==count)return;
 if(!isFinite(selected)||Math.floor(selected)!==selected||selected<0||selected>=count)return;
 bankLabel=String(label);frameCount=count;selectedFrame=selected;bankPage=Math.floor(selected/8);
 frameWaves=[];dirtyFrames=[];
}
function wave() {
 var values=arrayfromargs(arguments),index=Number(values[0]);
 if(values.length!==66||!isFinite(index)||Math.floor(index)!==index||index<0||index>=frameCount)return;
 var samples=[];
 for(var i=2;i<values.length;i++){
  var value=Number(values[i]);if(!isFinite(value))return;
  samples.push(Math.max(-1,Math.min(1,value)));
 }
 frameWaves[index]=samples;dirtyFrames[index]=Number(values[1])?1:0;
}
function end_bank(){mgraphics.redraw();}
function dimensions(){return [Math.max(1,box.rect[2]-box.rect[0]),Math.max(1,box.rect[3]-box.rect[1])];}
function color(c){mgraphics.set_source_rgba(c[0],c[1],c[2],c[3]);}
function text(value,x,y,c,size){
 color(c);mgraphics.select_font_face('Arial');mgraphics.set_font_size(size||11);
 mgraphics.move_to(x,y);mgraphics.show_text(String(value));
}
function paint(){
 var size=dimensions(),w=size[0],h=size[1],gutter=20,cell=(w-gutter*2)/8,top=23,bottom=h-3;
 color(background);mgraphics.rectangle(0,0,w,h);mgraphics.fill();
 text(bankLabel,3,12,foreground,11);
 text('Click a frame to edit · dot = unfinished edit',Math.max(330,w-245),12,muted,10);
 if(!frameCount)return;
 var pages=Math.ceil(frameCount/8),first=bankPage*8;
 text('<',4,top+28,bankPage>0?foreground:edge,17);
 text('>',w-15,top+28,bankPage<pages-1?foreground:edge,17);
 for(var slot=0;slot<8;slot++){
  var index=first+slot;if(index>=frameCount)break;
  var x=gutter+slot*cell+2,width=cell-4,selected=index===selectedFrame;
  color(panel);mgraphics.rectangle(x,top,width,bottom-top);mgraphics.fill();
  color(selected?accent:edge);mgraphics.set_line_width(selected?1.5:1);
  mgraphics.rectangle(x+0.75,top+0.75,width-1.5,bottom-top-1.5);mgraphics.stroke();
  text(index,x+5,top+12,selected?accent:muted,10);
  if(dirtyFrames[index]){
   color(pending);mgraphics.arc(x+width-8,top+8,2.5,0,6.283185307179586);mgraphics.fill();
  }
  var samples=frameWaves[index],left=x+5,right=x+width-5,mid=top+30,amplitude=Math.max(1,(bottom-top-18)/2-3);
  color(edge);mgraphics.set_line_width(.5);mgraphics.move_to(left,mid);mgraphics.line_to(right,mid);mgraphics.stroke();
  if(samples&&samples.length){
   color(selected?accent:muted);mgraphics.set_line_width(1.2);
   for(var j=0;j<samples.length;j++){
    var px=left+j/(samples.length-1)*(right-left),py=mid-samples[j]*amplitude;
    if(j===0)mgraphics.move_to(px,py);else mgraphics.line_to(px,py);
   }
   mgraphics.stroke();
  }
 }
}
function onclick(x,y){
 x=Number(x);y=Number(y);var size=dimensions(),w=size[0],gutter=20;
 if(!isFinite(x)||!isFinite(y)||y<23||y>=size[1]-3||x<0||x>=w||!frameCount)return;
 if(x<gutter){if(bankPage>0){bankPage--;mgraphics.redraw();}return;}
 if(x>=w-gutter){if((bankPage+1)*8<frameCount){bankPage++;mgraphics.redraw();}return;}
 var slot=Math.floor((x-gutter)/((w-gutter*2)/8)),index=bankPage*8+slot;
 if(slot<0||slot>7||index>=frameCount)return;
 outlet(0,index);
}
function onresize(){mgraphics.redraw();}
paint.local=1;
onclick.local=1;
onresize.local=1;
dimensions.local=1;
color.local=1;
text.local=1;
