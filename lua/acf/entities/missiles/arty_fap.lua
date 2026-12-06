local Classes = ACF.Classes

Classes.DefineClass("ACF.Missiles.Artillery.M31", "ACF.Missiles.Artillery", function(CLASS)
	CLASS.Name			= "M31 GMLRS"
	CLASS.Description	= "The M31 is a precision-guided, single-warhead artillery rocket in the Guided Multiple Launch Rocket System (GMLRS) family, built for precision strike missions."
	CLASS.Model			= "models/missiles/fap_gmlrs.mdl"
	CLASS.Caliber		= 227
	CLASS.Mass			= 302
	CLASS.Length		= 395
	CLASS.Year			= 2005
	CLASS.ReloadTime	= 45
	CLASS.ExhaustPos 	= Vector(-83)
	CLASS.Racks			= { ["ACF.Racks.1xRK"] = true, ["ACF.Racks.2xRK"] = true, ["ACF.Racks.4xRK"] = true}
	CLASS.Guidances		= { ["ACF.Missiles.Guidance.Dumb"] = true, ["ACF.Missiles.Guidance.Laser"] = true, ["ACF.Missiles.Guidance.GPSGuided"] = true }
	CLASS.Navigation  	= "ACF.Missiles.Navigation.PN"
	CLASS.Fuzes			= { ["ACF.Missiles.Fuze.Contact"] = true, ["ACF.Missiles.Fuze.Timed"] = true, ["ACF.Missiles.Fuze.Optical"] = true, ["ACF.Missiles.Fuze.Altitude"] = true, ["ACF.Missiles.Fuze.Cluster"] = true }
	CLASS.Agility		= 0.008
	CLASS.ViewCone		= 45
	CLASS.ArmDelay		= 0.6
	CLASS.HitDeviate  	= false
	CLASS.Round 		= {
		Model           	= "models/missiles/fap_gmlrs.mdl",
		RackModel       	= "models/missiles/fap_gmlrs_folded.mdl",
		MaxLength       	= 395,
		Armor           	= 1,
		ProjLength      	= 185,
		PropLength      	= 200,
		Thrust          	= 2800000, -- in kg*in/s^2
		FuelConsumption 	= 0.020, -- in g/s/f
		StarterPercent  	= 0.05,
		MaxAgilitySpeed 	= 50, -- in m/s
		DragCoef        	= 0.30,
		FinMul          	= 0.08,
		GLimit          	= 10,
		TailFinMul      	= 50,
		PenMul          	= 1.4,
		CanDelayLaunch  	= true,
		ActualLength    	= 200,
		ActualWidth     	= 12
	}
	CLASS.Preview 		= {
		Height = 80,
		FOV    = 60,
	}
end)

Classes.DefineClass("ACF.Missiles.Artillery.MGM-140", "ACF.Missiles.Artillery", function(CLASS)
	CLASS.Name			= "MGM-140 ATACMS"
	CLASS.Description	= "U.S.-made, long-range tactical ballistic missile."
	CLASS.Model			= "models/missiles/fap_atacms.mdl"
	CLASS.Caliber		= 610
	CLASS.Mass			= 1607
	CLASS.Length		= 400
	CLASS.Year			= 1991
	CLASS.ReloadTime	= 90
	CLASS.ExhaustPos 	= Vector(-83)
	CLASS.Racks			= { ["ACF.Racks.1xRK"] = true, ["ACF.Racks.2xRK"] = true, ["ACF.Racks.4xRK"] = true}
	CLASS.Guidances		= { ["ACF.Missiles.Guidance.Dumb"] = true, ["ACF.Missiles.Guidance.Laser"] = true, ["ACF.Missiles.Guidance.GPSGuided"] = true }
	CLASS.Navigation  	= "ACF.Missiles.Navigation.PN"
	CLASS.Fuzes			= { ["ACF.Missiles.Fuze.Contact"] = true, ["ACF.Missiles.Fuze.Timed"] = true, ["ACF.Missiles.Fuze.Optical"] = true, ["ACF.Missiles.Fuze.Altitude"] = true, ["ACF.Missiles.Fuze.Cluster"] = true }
	CLASS.Agility		= 0.015
	CLASS.ViewCone		= 45
	CLASS.ArmDelay		= 0.6
	CLASS.HitDeviate  	= false
	CLASS.Round 		= {
		Model           	= "models/missiles/fap_atacms.mdl",
		RackModel       	= "models/missiles/fap_atacms_folded.mdl",
		MaxLength       	= 400,
		Armor           	= 15,
		ProjLength      	= 60,
		PropLength      	= 200,
		Thrust          	= 5000000, -- in kg*in/s^2
		FuelConsumption 	= 0.020, -- in g/s/f
		StarterPercent  	= 0.05,
		MaxAgilitySpeed 	= 100, -- in m/s
		DragCoef        	= 0.5,
		FinMul          	= 0.08,
		GLimit          	= 10,
		TailFinMul      	= 65,
		PenMul          	= 1.4,
		CanDelayLaunch  	= true,
		ActualLength    	= 200,
		ActualWidth     	= 35
	}
	CLASS.Preview 		= {
		Height = 80,
		FOV    = 60,
	}
end)