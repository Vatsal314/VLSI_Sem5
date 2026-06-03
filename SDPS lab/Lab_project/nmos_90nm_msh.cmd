Title "Untitled"

Controls {
}

IOControls {
	outputFile = "nmos_90nm"
	EnableSections
}

Definitions {
	Constant "ConstantProfileDefinition_substrate" {
		Species = "BoronActiveConcentration"
		Value = 1e+17
	}
	Constant "ConstantProfileDefinition_source" {
		Species = "ArsenicActiveConcentration"
		Value = 1e+20
	}
	Constant "ConstantProfileDefinition_drain" {
		Species = "ArsenicActiveConcentration"
		Value = 1e+20
	}
	Refinement "RefinementDefinition_all" {
		MaxElementSize = ( 0.02 0.02 )
		MinElementSize = ( 0.01 0.01 )
	}
	Multibox "MultiboxDefinition_channel"
	{
		MaxElementSize = ( 0.002 0.002 )
		MinElementSize = ( 0.0005 0.0005 )
		Ratio = ( 1 1.5 )
	}
}

Placements {
	Constant "ConstantProfilePlacement_substrate" {
		Reference = "ConstantProfileDefinition_substrate"
		EvaluateWindow {
			Element = region ["region_1_substrate"]
		}
	}
	Constant "ConstantProfilePlacement_source" {
		Reference = "ConstantProfileDefinition_source"
		EvaluateWindow {
			Element = region ["region_2_source"]
		}
	}
	Constant "ConstantProfilePlacement_drain" {
		Reference = "ConstantProfileDefinition_drain"
		EvaluateWindow {
			Element = region ["region_3_drain"]
		}
	}
	Refinement "RefinementPlacement_all" {
		Reference = "RefinementDefinition_all"
		RefineWindow = Rectangle [(-0.01 -0.01) (0.31 0.51)]
	}
	Multibox "MultiboxPlacement_channel" {
		Reference = "MultiboxDefinition_channel"
		RefineWindow = Rectangle [(-0.008 0.18) (0.1 0.29)]
	}
}

