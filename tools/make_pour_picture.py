# The picture that the balls of the first page become: drawn here, so it belongs to this project
import math, os
from PIL import Image, ImageDraw, ImageFilter
W,H=1280,640
im=Image.new('RGB',(W,H)); p=im.load()
stops=[(0,(38,24,92)),(.28,(126,42,128)),(.5,(236,84,96)),(.68,(255,158,72)),(.76,(255,214,110))]
for y in range(H):
    t=y/H
    for k in range(len(stops)-1):
        if stops[k][0]<=t<=stops[k+1][0]:
            f=(t-stops[k][0])/(stops[k+1][0]-stops[k][0]); c=tuple(int(a+(b-a)*f) for a,b in zip(stops[k][1],stops[k+1][1])); break
    else: c=stops[-1][1]
    for x in range(W): p[x,y]=c
d=ImageDraw.Draw(im)
d.ellipse((520,250,820,550),fill=(255,240,170))
def ridge(base,amp,f,ph,col):
    d.polygon([(0,H)]+[(x,base-amp*(math.sin(x*f+ph)*.6+math.sin(x*f*2.3+ph*2)*.4)) for x in range(0,W+8,8)]+[(W,H)],fill=col)
ridge(400,60,.0065,0.6,(170,58,110)); ridge(455,42,.009,2.2,(104,38,104))
d.rectangle((0,486,W,H),fill=(28,60,130))
for k in range(9): # the sun in the sea
    y=492+k*13; w=150-k*9+(k%2)*26; d.rectangle((670-w,y,670+w,y+7),fill=(255,190-k*8,96))
def palm(x,y,h,s):
    pts=[(x+math.sin(i/12*1.2)*h*.28*s,y-h*i/12) for i in range(13)]
    for a,b in zip(pts,pts[1:]): d.line((a,b),fill=(16,12,34),width=24)
    tx,ty=pts[-1]
    for a in (-168,-140,-108,-72,-40,-12,20,160):
        q=[(tx,ty)]; L=170
        for i in range(1,9):
            r=i/8*L; q.append((tx+math.cos(math.radians(a))*r, ty+math.sin(math.radians(a))*r*.75+ (i/8)**2*95))
        for i in range(8): d.line((q[i],q[i+1]),fill=(16,12,34),width=int(34*(1-i/9)))
palm(150,600,370,1); palm(1140,610,300,-1)
d.polygon([(0,H),(0,560),(200,548),(420,596),(620,H)],fill=(16,12,34)); d.polygon([(W,H),(W,560),(1080,560),(880,604),(720,H)],fill=(16,12,34))
im.save(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'pour_picture.png'))
