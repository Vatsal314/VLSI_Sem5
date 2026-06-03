Title ""

Controls {
}

IOControls {
	outputFile = "/home/student/STUDENT/230959166_Vatsal/Lab_5/pmos"
	EnableSections
}

Definitions {
	Constant "ConstantProfileDefinition_substrate" {
		Species = "PhosphorusActiveConcentration"
		Value = 1e+17
	}
	Constant "ConstantProfileDefinition_source" {
		Species = "BoronActiveConcentration"
		Value = 1e+20
	}
	Constant "ConstantProfileDefinition_drain" {
		Species = "BoronActiveConcentration"
		Value = 1e+20
	}
	Refinement "RefinementDefinition_1" {
		MaxElementSize = ( 0.02 0.02 )
		MinElementSize = ( 0.01 0.01 )
	}
	Multibox "MultiboxDefinition_channel"
	{
		MaxElementSize = ( 0.01 0.01 )
		MinElementSize = ( 0.005 0.005 )
		Ratio = ( 1 1.35 )
	}
}

Placements {
	Constant "ConstantProfilePlacement_substrate" {
		Reference = "ConstantProfileDefinition_substrate"
		EvaluateWindow {
			Element = region ["region_substrate"]
		}
	}
	Constant "ConstantProfilePlacement_source" {
		Reference = "ConstantProfileDefinition_source"
		EvaluateWindow {
			Element = region ["region_source"]
		}
	}
	Constant "ConstantProfilePlacement_drain" {
		Reference = "ConstantProfileDefinition_drain"
		EvaluateWindow {
			Element = region ["region_drain"]
		}
	}
	Refinement "RefinementPlacement_1" {
		Reference = "RefinementDefinition_1"
		RefineWindow = Rectangle [(-0.0261 -0.0306) (1.5416 0.7286)]
	}
	Multibox "MultiboxPlacement_channel" {
		Reference = "MultiboxDefinition_channel"
		RefineWindow = Rectangle [(0.15 -0.005) (1.35 0.1)]
	}
}

