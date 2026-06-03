math coord.ucs
line x location= 0.0 spacing= 1.0<nm> tag= SiTop
line x location= 50.0<nm> spacing= 1.0<nm>
line x location= 0.5<um> spacing= 50.0<nm> tag= SiBottom
line y location= 0.0 spacing= 1.0<nm> tag= Mid
line y location= 0.40<um> spacing= 1.0<nm> tag= Right
region Silicon xlo= SiTop xhi= SiBottom ylo= Mid yhi= Right
init concentration= 1e14<cm-3> field= Boron
AdvancedCalibration
pdbSet Grid NativeLayerThickness 1e-7
pdbSet Oxide Grid perp.add.dist 1e-7
diffuse temperature= 850<C> time= @time_o@<min> O2
deposit material= {Aluminum} type= isotropic time= 1 rate= {0.03}
mask name= contacts_mask left= 0.1<um> right= 0.3<um>
etch material= {Aluminum} type= anisotropic time= 1 rate= {0.25} mask= contacts_mask
contact name="body" bottom Silicon
contact name="gate" box Aluminum xlo=-0.04 xhi=0 ylo= 0 yhi= 0.4
struct tdr = moscap_n@node@
exit
