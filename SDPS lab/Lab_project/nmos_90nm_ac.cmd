Device "NMOSFET" {
  File {
    Grid = "nmos_90nm_msh.tdr"
    Plot = "nmos_90nm_ac"
    Current = "nmos_90nm_ac"
  }
  
  Electrode {
    { Name="gate" Voltage=0.0 Workfunction=4.05 }
    { Name="drain" Voltage=0.0 }
    { Name="source" Voltage=0.0 }
    { Name="substrate" Voltage=0.0 }
  }
  
  Physics {
    Fermi
    EffectiveIntrinsicDensity(OldSlotboom)
    Mobility(
      DopingDep
      eHighFieldsaturation(GradQuasiFermi)
      hHighFieldsaturation(GradQuasiFermi)
      Enormal
    )
    Recombination(SRH(DopingDep))
  }
}

Plot {
  eDensity hDensity
  ElectricField/Vector Potential
  Doping
  ConductionBand ValenceBand
}

Math {
  RelErrControl
  Digits=4
  ErrRef(electron)=1e10
  ErrRef(hole)=1e10
  Iterations=15
  Notdamped=50
}

File {
  Output = "nmos_90nm_ac"
  ACExtract = "nmos_90nm_ac"
}

System {
  NMOSFET nmos1 (
    "gate"=g
    "drain"=d
    "source"=s
    "substrate"=b
  )
  
  Vsource_pset vg (g 0) { dc=0.0 }
  Vsource_pset vd (d 0) { dc=0.0 }
  Vsource_pset vs (s 0) { dc=0.0 }
  Vsource_pset vb (b 0) { dc=0.0 }
}

Solve {
  Coupled(Iterations=100){ Poisson }
  Coupled{ Poisson Electron Hole }
  
  Quasistationary(
    InitialStep=0.01 Increment=1.3
    MaxStep=0.05 Minstep=1e-5
    Goal { Parameter=vd.dc Voltage=0.05 }
  ){ Coupled { Poisson Electron Hole } }
  
  Quasistationary(
    InitialStep=0.1 Increment=1.3
    MaxStep=0.5 Minstep=1e-5
    Goal { Parameter=vg.dc Voltage=-1.0 }
  ){ Coupled { Poisson Electron Hole } }
  
  NewCurrentPrefix="CV_Vd0.05_"
  Quasistationary(
    InitialStep=0.05 Increment=1.3
    MaxStep=0.1 Minstep=1e-5
    Goal { Parameter=vg.dc Voltage=2.0 }
  ){
    ACCoupled(
      StartFrequency=1e6 EndFrequency=1e6
      NumberOfPoints=1
      Decade
      Node(g d s b) Exclude(vg vd vs vb)
      ACCompute(Time=(Range=(0 1) Intervals=40))
    ){ Poisson Electron Hole }
  }
}

