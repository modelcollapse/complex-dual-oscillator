/* Native, state-driven curve display. Envelope handles edit accepted base values. */
autowatch=1;inlets=1;outlets=1;
mgraphics.init();mgraphics.relative_coords=0;mgraphics.autofill=0;
var kind=String(jsarguments[1]||'envelope'),prefix=String(jsarguments[2]||'c_');
var a=10,d=200,s=.75,r=300,mode=0,wave=0,phase=0,rate=.1,grab=-1;
function envelope(av,dv,sv,rv,m){a=Number(av);d=Number(dv);s=Number(sv);r=Number(rv);mode=Number(m)||0;mgraphics.redraw();}
function lfo(w,p,hz){wave=Number(w)||0;phase=Number(p)||0;rate=Number(hz)||0;mgraphics.redraw();}
function clamp(x,lo,hi){return Math.max(lo,Math.min(hi,x));}
function bounds(){return {w:box.rect[2]-box.rect[0],h:box.rect[3]-box.rect[1]};}
function time(v){return Math.log(1+Math.max(0,v))/Math.log(20001);}
function unt(v){return Math.exp(clamp(v,0,1)*Math.log(20001))-1;}
function points(){var z=bounds(),left=12,right=z.w-12,top=12,base=z.h-18,width=right-left;
 return [[left,base],[left+width*(.08+.23*time(a)),top],[left+width*(.36+.20*time(d)),base-s*(base-top)],[left+width*.72,base-s*(base-top)],[left+width*(.77+.23*time(r)),base]];}
function color(g,alpha){g.set_source_rgba(1,.69,.30,alpha);}
function paint(){var g=mgraphics,z=bounds();g.clear_surface();g.set_source_rgba(.10,.108,.116,1);g.rectangle(0,0,z.w,z.h);g.fill();
 g.set_source_rgba(.245,.265,.28,1);g.set_line_width(1);for(var i=1;i<4;i++){g.move_to(i*z.w/4,4);g.line_to(i*z.w/4,z.h-5);}g.stroke();
 if(kind==='lfo'){g.set_line_width(1.7);color(g,.95);for(var n=0;n<=160;n++){var x=n/160,v=sample(x);if(!n)g.move_to(8+x*(z.w-16),z.h/2-v*(z.h*.31));else g.line_to(8+x*(z.w-16),z.h/2-v*(z.h*.31));}g.stroke();g.set_source_rgba(.3,.78,.95,.9);var px=8+clamp(phase,0,1)*(z.w-16);g.move_to(px,5);g.line_to(px,z.h-5);g.stroke();return;}
 var pts=points();color(g,.16);g.move_to(pts[0][0],pts[0][1]);for(i=1;i<pts.length;i++)g.line_to(pts[i][0],pts[i][1]);g.close_path();g.fill();
 for(i=1;i<pts.length;i++){color(g,i===4&&mode===0?.24:.95);g.set_line_width(2);g.move_to(pts[i-1][0],pts[i-1][1]);g.line_to(pts[i][0],pts[i][1]);g.stroke();}
 for(i=1;i<pts.length;i++){color(g,i===4&&mode===0?.24:1);g.ellipse(pts[i][0]-3,pts[i][1]-3,6,6);g.fill();}
 g.set_source_rgba(.66,.69,.70,1);g.select_font_face('Arial');g.set_font_size(9);var labels=['A','D','S','R'];for(i=0;i<4;i++){g.move_to(pts[i+1][0]-3,z.h-3);g.show_text(labels[i]);}}
function sample(x){x=x-Math.floor(x);if(wave===1)return 1-4*Math.abs(x-.5);if(wave===2)return 2*x-1;if(wave===3)return 1-2*x;if(wave===4)return x<.5?1:-1;if(wave===5)return Math.sin(Math.floor(x*8)*41.7)*.8;if(wave===6)return .6*Math.sin(2*Math.PI*x)+.3*Math.sin(6*Math.PI*x+.6);return Math.sin(2*Math.PI*x);}
function onclick(x,y){if(kind!=='envelope')return;var pts=points(),best=Infinity;grab=-1;for(var i=1;i<pts.length;i++){if(i===4&&mode===0)continue;var distance=Math.pow(x-pts[i][0],2)+Math.pow(y-pts[i][1],2);if(distance<best&&distance<625){best=distance;grab=i;}}}
function ondrag(x,y,but){if(kind!=='envelope'||grab<1)return;if(!but){grab=-1;return;}var z=bounds(),v;
 if(grab===1){v=clamp(unt(((x-12)/(z.w-24)-.08)/.23),1,2000);outlet(0,prefix+'attack',v);}
 if(grab===2){v=clamp(unt(((x-12)/(z.w-24)-.36)/.20),5,5000);outlet(0,prefix+'decay',v);}
 if(grab===3){v=clamp((z.h-18-y)/(z.h-30),0,1);outlet(0,prefix+'sustain',v);}
 if(grab===4){v=clamp(unt(((x-12)/(z.w-24)-.77)/.23),5,8000);outlet(0,prefix+'release',v);}}
function onresize(){mgraphics.redraw();}
