Title ""

Controls {
}

IOControls {
	outputFile = "/home/student/STUDENT/230959166_Vatsal/Lab_2/pn_diode"
	EnableSections
}

Definitions {
	Constant "ConstantProfileDefinition_P" {
		Species = "BoronActiveConcentration"
		Value = 1e+15
	}
	Constant "ConstantProfileDefinition_N" {
		Species = "PhosphorusActiveConcentration"
		Value = 1e+18
	}
	AnalyticalProfile "AnalyticalProfileDefinition_n" {
		Species = "PhosphorusActiveConcentration"
		Function = Gauss(PeakPos = 0, PeakVal = 1e+18, ValueAtDepth = 1e+15, Depth = 0.8)
		LateralFunction = Gauss(Factor = 0.1)
	}
	Refinement "RefinementDefinition_1" {
		MaxElementSize = ( 0.05 0.05 )
		MinElementSize = ( 0.01 0.01 )
		RefineFunction = MaxTransDiff(Variable = "DopingConcentration",Value = 0.1)
		RefineFunction = MaxLenInt(Interface("substrate","n_region"), Value=10, factor=0.4, UseRegionNames)
		RefineFunction = MaxLenInt(Interface("anode","cathode"), Value=10, factor=0.4, UseRegionNames)
		RefineFunction = MaxLenInt(Interface("sio2_1","sio2_2"), Value=10, factor=0.4, UseRegionNames)
		RefineFunction = MaxLenInt(Interface("sio2_1","sio2_3"), Value=10, factor=0.4, UseRegionNames)
	}
}

Placements {
	Constant "ConstantProfilePlacement_P" {
		Reference = "ConstantProfileDefinition_P"
		EvaluateWindow {
			Element = region ["substrate"]
		}
	}
	Constant "ConstantProfilePlacement_N" {
		Reference = "ConstantProfileDefinition_N"
		EvaluateWindow {
			Element = region ["n_region"]
		}
	}
	AnalyticalProfile "AnalyticalProfilePlacement_N" {
		Reference = "AnalyticalProfileDefinition_n"
		ReferenceElement {
			Element = Line [(1 1) (2 1)]
		}
		EvaluateWindow {
			Element = region ["n_region"]
			DecayLength = 0.8
		}
	}
	Refinement "RefinementPlacement_global" {
		Reference = "RefinementDefinition_1"
		RefineWindow = Rectangle [(-1.3026 3.8992) (5.9622 -0.5487)]
	}
}

