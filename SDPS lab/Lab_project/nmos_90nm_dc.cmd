File {
  Grid = "nmos_90nm_msh.tdr"
  Plot = "nmos_90nm_dc_des.tdr"
  Current = "nmos_90nm_dc_des.plt"
  Output = "nmos_90nm_dc_des.log"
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

Plot {
  eDensity hDensity
  TotalCurrent/Vector eCurrent/Vector hCurrent/Vector
  eMobility hMobility
  eVelocity hVelocity
  eQuasiFermi hQuasiFermi
  ElectricField/Vector Potential SpaceCharge
  Doping DonorConcentration AcceptorConcentration
  eGradQuasiFermi/Vector hGradQuasiFermi/Vector
  BandGap ConductionBand ValenceBand
  eQuantumPotential
}

Math {
  Extrapolate
  RelErrControl
  Digits=4
  ErrRef(electron)=1.e10
  ErrRef(hole)=1.e10
  Iterations=15
  Notdamped=50
  Method=Blocked
  SubMethod=Pardiso
}

Solve {
  Coupled(Iterations=50){ Poisson }
  Coupled(Iterations=50){ Poisson Electron Hole }
  
  # Id-Vg Linear (Vd=0.05V)
  Quasistationary(
    DoZero
    InitialStep=0.01 Increment=1.4
    MinStep=1e-5 MaxStep=0.1
    Goal { Name="drain" Voltage=0.05 }
  ){ Coupled { Poisson Electron Hole } }
  
  NewCurrentPrefix="IdVg_linear_"
  Quasistationary(
    InitialStep=0.05 Increment=1.4
    MinStep=1e-5 MaxStep=0.15
    Goal { Name="gate" Voltage=2.0 }
  ){ Coupled { Poisson Electron Hole } }
  
  # Id-Vg Saturation (Vd=1.2V)
  NewCurrentPrefix="IdVg_sat_"
  Quasistationary(
    DoZero
    InitialStep=0.05 Increment=1.4
    MinStep=1e-5 MaxStep=0.2
    Goal { Name="drain" Voltage=1.2 }
  ){ Coupled { Poisson Electron Hole } }
  
  Quasistationary(
    InitialStep=0.05 Increment=1.4
    MinStep=1e-5 MaxStep=0.15
    Goal { Name="gate" Voltage=2.0 }
  ){ Coupled { Poisson Electron Hole } }
  
  # Id-Vd for Vg=0.6V
  NewCurrentPrefix="IdVd_Vg0.6_"
  Quasistationary(
    DoZero
    InitialStep=0.05 Increment=1.4
    MinStep=1e-5 MaxStep=0.15
    Goal { Name="gate" Voltage=0.0 }
  ){ Coupled { Poisson Electron Hole } }
  
  Quasistationary(
    DoZero
    InitialStep=0.05 Increment=1.4
    MinStep=1e-5 MaxStep=0.15
    Goal { Name="drain" Voltage=0.0 }
  ){ Coupled { Poisson Electron Hole } }
  
  Quasistationary(
    InitialStep=0.05 Increment=1.4
    MinStep=1e-5 MaxStep=0.15
    Goal { Name="gate" Voltage=0.6 }
  ){ Coupled { Poisson Electron Hole } }
  
  Quasistationary(
    InitialStep=0.05 Increment=1.4
    MinStep=1e-5 MaxStep=0.2
    Goal { Name="drain" Voltage=1.8 }
  ){ Coupled { Poisson Electron Hole } }
  
  # Id-Vd for Vg=1.0V
  NewCurrentPrefix="IdVd_Vg1.0_"
  Quasistationary(
    DoZero
    InitialStep=0.05 Increment=1.4
    MinStep=1e-5 MaxStep=0.2
    Goal { Name="drain" Voltage=0.0 }
  ){ Coupled { Poisson Electron Hole } }
  
  Quasistationary(
    InitialStep=0.05 Increment=1.4
    MinStep=1e-5 MaxStep=0.15
    Goal { Name="gate" Voltage=1.0 }
  ){ Coupled { Poisson Electron Hole } }
  
  Quasistationary(
    InitialStep=0.05 Increment=1.4
    MinStep=1e-5 MaxStep=0.2
    Goal { Name="drain" Voltage=1.8 }
  ){ Coupled { Poisson Electron Hole } }
  
  # Id-Vd for Vg=1.4V
  NewCurrentPrefix="IdVd_Vg1.4_"
  Quasistationary(
    DoZero
    InitialStep=0.05 Increment=1.4
    MinStep=1e-5 MaxStep=0.2
    Goal { Name="drain" Voltage=0.0 }
  ){ Coupled { Poisson Electron Hole } }
  
  Quasistationary(
    InitialStep=0.05 Increment=1.4
    MinStep=1e-5 MaxStep=0.15
    Goal { Name="gate" Voltage=1.4 }
  ){ Coupled { Poisson Electron Hole } }
  
  Quasistationary(
    InitialStep=0.05 Increment=1.4
    MinStep=1e-5 MaxStep=0.2
    Goal { Name="drain" Voltage=1.8 }
  ){ Coupled { Poisson Electron Hole } }
  
  # Id-Vd for Vg=1.8V
  NewCurrentPrefix="IdVd_Vg1.8_"
  Quasistationary(
    DoZero
    InitialStep=0.05 Increment=1.4
    MinStep=1e-5 MaxStep=0.2
    Goal { Name="drain" Voltage=0.0 }
  ){ Coupled { Poisson Electron Hole } }
  
  Quasistationary(
    InitialStep=0.05 Increment=1.4
    MinStep=1e-5 MaxStep=0.15
    Goal { Name="gate" Voltage=1.8 }
  ){ Coupled { Poisson Electron Hole } }
  
  Quasistationary(
    InitialStep=0.05 Increment=1.4
    MinStep=1e-5 MaxStep=0.2
    Goal { Name="drain" Voltage=1.8 }
  ){ Coupled { Poisson Electron Hole } }
}

