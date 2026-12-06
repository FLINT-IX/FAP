local Classes = ACF.Classes

Classes.DefineClass("ACF.Missiles.AntiRadiation.AGM-88", "ACF.Missiles.AntiRadiation", function(CLASS)
	CLASS.Name		= "AGM-88 HARM"
	CLASS.Description	= "Tactical, air-to-surface missile designed to seek out and destroy enemy radar-equipped air defense systems."
	CLASS.Model		= "models/missiles/fap_harm.mdl"
	CLASS.Length		= 417
	CLASS.Caliber		= 254
	CLASS.Mass		= 361
	CLASS.Year		= 1985
	CLASS.ReloadTime	= 35
	CLASS.ExhaustPos  = Vector(-70)
	CLASS.Racks		= { ["ACF.Racks.1xRK"] = true, ["ACF.Racks.2xRK"] = true }
	CLASS.Guidances	= { ["ACF.Missiles.Guidance.Dumb"] = true, ["ACF.Missiles.Guidance.AntiRadiation"] = true }
	CLASS.Navigation  = "ACF.Missiles.Navigation.Chase"
	CLASS.Fuzes		= { ["ACF.Missiles.Fuze.Contact"] = true, ["ACF.Missiles.Fuze.Timed"] = true }
	CLASS.SeekCone	= 7.5
	CLASS.ViewCone	= 15
	CLASS.Agility		= 0.012
	CLASS.ArmDelay	= 0.3
	CLASS.HitDeviate  = true
	CLASS.Round = {
		Model           	= "models/missiles/fap_harm.mdl",
		MaxLength       	= 417,
		Armor           	= 5,
		ProjLength      	= 100,
		PropLength      	= 200,
		Thrust          	= 1750000, -- in kg*in/s^2
		FuelConsumption 	= 0.020, -- in g/s/f
		StarterPercent  	= 0.05,
		MaxAgilitySpeed 	= 350, -- in m/s
		DragCoef        	= 0.03,
		FinMul          	= 0.2,
		GLimit          	= 20,
		TailFinMul      	= 0.001,
		CanDelayLaunch  	= true,
		ActualLength    	= 195,
		ActualWidth     	= 28
	}
	CLASS.Preview = {
		Height = 80,
		FOV    = 60,
	}
end)