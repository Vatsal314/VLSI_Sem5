math coord.ucs
line x location= 0.0 spacing= 1.0<nm> tag= SiTop
line x location= 50.0<nm> spacing= 10.0<nm>
line x location= 0.5<um> spacing= 50.0<nm> tag= SiBottom
line y location= 0.0 spacing= 50.0<nm> tag= Mid
line y location= 0.80<um> spacing= 50.0<nm> tag= Right
region Silicon xlo= SiTop xhi= SiBottom ylo= Mid yhi= Right
init concentration= 1e18<cm-3> field= Phosphorus
AdvancedCalibration
pdbSet Grid NativeLayerThickness 1e-7
pdbSet Oxide Grid perp.add.dist 1e-7
diffuse temperature= 850<C> time= 10.0<min> O2
deposit material= {PolySilicon} type= anisotropic time= 1 rate= {0.18}
mask name= gate_mask left=-1 right= 0.5<um>
etch material= {PolySilicon} type= anisotropic time= 1 rate= {0.2} mask= gate_mask
etch material= {Oxide} type= anisotropic time= 1 rate= {0.1}
struct tdr= nmos1 ; # PolyGate
refinebox Silicon min= {0.0 0.0} max= {0.2 0.8} xrefine= {0.005 0.005 0.005} yrefine= {0.005 0.005 0.005} add
grid remesh
implant Boron dose= 5e15<cm-2> energy= 40<keV> tilt= 7<degree> rotation= 0<degree>
diffuse temperature= 1050<C> time= 10.0<s>
struct tdr= nmos2
deposit material= {Nitride} type= isotropic time= 1 rate= {0.06}
etch material= {Nitride} type= anisotropic time=1 rate= {0.084}
struct tdr= nmos3 ; # Spacer
deposit material= {Aluminum} type= isotropic time= 1 rate= {0.03}
mask name= contacts_mask left= 0.6<um> right= 0.7<um>
etch material= {Aluminum} type= anisotropic time= 1 rate= {0.25} mask= contacts_mask
struct tdr= nmos4 ;
transform reflect left
contact name="body" bottom Silicon
contact name="source" box Aluminum xlo=-0.04 xhi= 0.04 ylo= -0.8 yhi= -0.55
contact name="drain" box Aluminum xlo=-0.04 xhi= 0.04 ylo= 0.55 yhi= 0.8
contact name="gate" box PolySilicon xlo=-0.3 xhi= 0.04 ylo= -0.6 yhi= 0.6
struct tdr= nmos_final ; # Final
exit

