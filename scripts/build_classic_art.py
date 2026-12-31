import sys
from pathlib import Path
from PIL import Image, ImageDraw
sd = Path(sys.argv[1] if len(sys.argv)>1 else "E:/")
adir = sd/"Theme_Art"; adir.mkdir(parents=True,exist_ok=True)
for name,w,h,c1,c2,acc in [("DS_DSi_256x192_Sunset.png",256,192,(43,16,85),(255,107,53),"#FFE8A3"),("DS_DSi_256x192_Aqua.png",256,192,(8,20,26),(0,139,158),"#7CF7FF"),("Saturn_PS1_320x240_Sunset.png",320,240,(43,16,85),(255,107,53),"#FFE8A3")]:
    im=Image.new("RGB",(w,h)); d=ImageDraw.Draw(im)
    for y in range(h): d.line([(0,y),(w,y)],fill=tuple(int(c1[i]+(c2[i]-c1[i])*y/h) for i in range(3)))
    d.rectangle([3,3,w-4,h-4],outline=acc,width=2); d.text((w//2-70,h//2),"CLASSIC ODE SUITE",fill=acc); im.save(adir/name)
print("Generated native DS/DSi (256x192) & Saturn/PS1 (320x240) artwork!")
