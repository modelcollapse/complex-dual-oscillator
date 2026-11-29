/* Transparent read-only range ring over the existing native live.dial. */
autowatch=1;inlets=1;outlets=0;
mgraphics.init();mgraphics.relative_coords=0;mgraphics.autofill=0;
var assigned=0,sourceMask=0,activeMask=0,low=0,high=0,current=0,base=0;
var colors=[[.73,.90,.43],[.30,.78,.95],[1,.66,.30],[.91,.48,.76],[.63,.56,.98],[.98,.88,.38]];
function range(a,m,active,lo,hi,now,b){assigned=Number(a)||0;sourceMask=Number(m)||0;activeMask=Number(active)||0;low=Number(lo)||0;high=Number(hi)||0;current=Number(now)||0;base=Number(b)||0;mgraphics.redraw();}
function point(n){return (135+Math.max(0,Math.min(1,n))*270)*Math.PI/180;}
function paint(){
 var g=mgraphics;g.clear_surface();if(!assigned||!activeMask)return;
 var w=box.rect[2]-box.rect[0],h=box.rect[3]-box.rect[1],cx=w/2,cy=h*.49,r=h*.235+2;
 var count=0;for(var j=0;j<colors.length;j++)if(activeMask&(1<<j))count++;
 for(var i=0,lane=0;i<colors.length;i++)if(activeMask&(1<<i)){
  var c=colors[i],rr=r+lane*2.3;lane++;
  g.set_source_rgba(c[0],c[1],c[2],.78);g.set_line_width(1.8);
  g.arc(cx,cy,rr,point(low),point(Math.max(low+.002,high)));g.stroke();
 }
 var theta=point(current),radius=r+(count-1)*2.3;
 g.set_source_rgba(.96,.98,1,.95);g.set_line_width(1.4);
 g.move_to(cx+Math.cos(theta)*(radius-2),cy+Math.sin(theta)*(radius-2));
 g.line_to(cx+Math.cos(theta)*(radius+2),cy+Math.sin(theta)*(radius+2));g.stroke();
}
function onresize(){mgraphics.redraw();}
