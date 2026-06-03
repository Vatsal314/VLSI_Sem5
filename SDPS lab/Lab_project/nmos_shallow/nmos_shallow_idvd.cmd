File {
  Grid = "nmos_shallow_msh.tdr"
  Plot = "IdVd_MOSFET_shallow"
  Current = "IdVd_MOSFET_shallow"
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
  Recombination(
    SRH(DopingDep TempDependence)
  )
}

Plot {
  eDensity hDensity
  TotalCurrent/Vector eCurrent/Vector hCurrent/Vector
  eMobility hMobility
  eVelocity hVelocity
  eQuasiFermi hQuasiFermi
  eTemperature Temperature hTemperature
  ElectricField/Vector Potential SpaceCharge
  Doping DonorConcentration AcceptorConcentration
  SRH Band2BandGeneration
  ImpactIonization eImpactIonization hImpactIonization
  eGradQuasiFermi/Vector hGradQuasiFermi/Vector
  eEparallel hEparallel eENormal hENormal
  BandGap BandGapNarrowing
  Affinity
  ConductionBand ValenceBand
  eQuantumPotential
}

Math {
  RelErrControl
  Digits=5
  ErrRef(electron)=1.e10
  ErrRef(hole)=1.e10
  Iterations=20
  Notdamped=100
  Method=Blocked
  SubMethod=Super
  ACMethod=Blocked
  ACSubMethod=Super
}

Solve {
  Coupled(Iterations=100 LineSearchDamping=1e-8){ Poisson }
  Coupled(Iterations=100 LineSearchDamping=1e-8){ Poisson Electron Hole }
  
  Quasistationary(
    DoZero
    InitialStep=1e-3 Increment=1.5
    MinStep=1e-6 MaxStep=0.025
    Goal { Name="gate" Voltage=2.0 }
  ){ Coupled { Poisson Electron Hole } }
  
  NewCurrentPrefix="IdVd_shallow_"
  Quasistationary(
    InitialStep=1e-3 Increment=1.5
    MinStep=1e-6 MaxStep=0.025
    Goal { Name="drain" Voltage=1.8 }
  ){ Coupled { Poisson Electron Hole } }
}

