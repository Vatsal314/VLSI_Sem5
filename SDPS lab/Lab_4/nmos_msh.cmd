Title ""

Controls {
}

IOControls {
	outputFile = "nmos"
	EnableSections
}

Definitions {
	Constant "ConstantProfileDefinition_substrate" {
		Species = "BoronActiveConcentration"
		Value = 1e+17
	}
	Constant "ConstantProfileDefinition_source" {
		Species = "PhosphorusActiveConcentration"
		Value = 1e+20
	}
	Constant "ConstantProfileDefinition_drain" {
		Species = "PhosphorusActiveConcentration"
		Value = 1e+20
	}
	Refinement "RefinementDefinition_all" {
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
		RefineWindow = Rectangle [(-0.0254 -0.0185) (1.548 0.7336)]
	}
	Multibox "MultiboxPlacement_channel" {
		Reference = "MultiboxDefinition_channel"
		RefineWindow = Rectangle [(0.15 -0.005) (1.35 0.1)]
	}
}

