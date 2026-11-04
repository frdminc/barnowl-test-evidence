#!/usr/bin/env python3
# usage: shot.py out.png title [frames...]  ; each frame: ansi_file:cx:cy ; multiple frames -> gif
import sys, pyte
from PIL import Image, ImageDraw, ImageFont
F=ImageFont.truetype('/usr/share/fonts/truetype/dejavu/DejaVuSansMono.ttf',14)
FB=ImageFont.truetype('/usr/share/fonts/truetype/dejavu/DejaVuSansMono-Bold.ttf',14)
CW,CH=8.5,17
PAL={'black':(0,0,0),'red':(205,49,49),'green':(13,188,121),'brown':(229,229,16),'yellow':(229,229,16),'blue':(36,114,200),'magenta':(188,63,188),'cyan':(17,168,205),'white':(229,229,229),'default':None}
def col(c,dflt):
    if c in PAL and PAL[c]: return PAL[c]
    if isinstance(c,str) and len(c)==6:
        try: return tuple(int(c[i:i+2],16) for i in (0,2,4))
        except: pass
    return dflt
def render(path,cx,cy,title,cols=100,rows=30):
    data=open(path,encoding='utf-8',errors='replace').read().rstrip('\n').replace('\n','\r\n')
    s=pyte.Screen(cols,rows); st=pyte.Stream(s); st.feed(data)
    W=int(cols*CW)+20; H=int(rows*CH)+20+24
    img=Image.new('RGB',(W,H),(20,20,20)); d=ImageDraw.Draw(img)
    d.rectangle([0,0,W,22],fill=(60,60,90)); d.text((8,3),title,font=FB,fill=(255,255,255))
    for y in range(rows):
        line=s.buffer[y]
        for x in range(cols):
            ch=line[x]; fg=col(ch.fg,(229,229,229)); bg=col(ch.bg,None)
            if ch.reverse: fg,bg=(bg or (20,20,20)),fg
            if x==cx and y==cy: fg,bg=(0,0,0),(255,200,0)
            X=10+x*CW; Y=32+y*CH
            if bg: d.rectangle([X,Y,X+CW,Y+CH],fill=bg)
            d.text((X,Y),ch.data,font=FB if ch.bold else F,fill=fg)
    return img
out,title=sys.argv[1],sys.argv[2]
frames=[]
for fr in sys.argv[3:]:
    p,cx,cy,*t=fr.split(':'); frames.append(render(p,int(cx),int(cy),title+(' — '+t[0] if t else '')))
if len(frames)==1: frames[0].save(out,optimize=True)
else: frames[0].save(out,save_all=True,append_images=frames[1:],duration=1500,loop=0,optimize=True)
