/* A tiny route shortcut. Never changes sound parameters. */
autowatch=1;inlets=1;outlets=0;
mgraphics.init();mgraphics.relative_coords=0;mgraphics.autofill=0;
var assigned=0,sourceMask=0,activeMask=0;
var colors=[[.73,.90,.43],[.30,.78,.95],[1,.66,.30],[.91,.48,.76],[.63,.56,.98],[.98,.88,.38]];
function assignment(a,m,active){assigned=Number(a)||0;sourceMask=Number(m)||0;activeMask=Number(active)||0;mgraphics.redraw();}
function paint(){var g=mgraphics;g.clear_surface();if(!assigned)return;var w=box.rect[2]-box.rect[0],h=box.rect[3]-box.rect[1],count=0;for(var i=0;i<colors.length;i++)if(sourceMask&(1<<i))count++;var width=Math.max(1,(w-2)/Math.max(1,count));for(var j=0,lane=0;j<colors.length;j++)if(sourceMask&(1<<j)){var c=colors[j];g.set_source_rgba(c[0],c[1],c[2],activeMask&(1<<j)?1:.3);g.rectangle(1+lane*width,1,width-.5,h-2);g.fill();lane++;}}
function onclick(){if(assigned)messnamed(String(jsarguments[1])+'-global-motion-open',String(jsarguments[2]));}
function onresize(){mgraphics.redraw();}
