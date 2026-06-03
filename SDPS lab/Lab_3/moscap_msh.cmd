Title ""

Controls {
}

IOControls {
	outputFile = "/home/student/STUDENT/230959166_Vatsal/Lab_3/moscap"
	EnableSections
}

Definitions {
	Constant "ConstantProfileDefinition_si" {
		Species = "BoronActiveConcentration"
		Value = 1e+16
	}
	Refinement "RefinementDefinition_1" {
		MaxElementSize = ( 0.05 0.05 )
		MinElementSize = ( 0.01 0.01 )
		RefineFunction = MaxLenInt(Interface("si_region","oxide_region"), Value=0.001, factor=1.5, DoubleSide, UseRegionNames)
	}
}

Placements {
	Constant "ConstantProfilePlacement_si" {
		Reference = "ConstantProfileDefinition_si"
		EvaluateWindow {
			Element = material ["Silicon"]
		}
	}
	Refinement "RefinementPlacement_1" {
		Reference = "RefinementDefinition_1"
		RefineWindow = Rectangle [(-0.0692 0.7581) (3.1951 -0.2328)]
	}
}

