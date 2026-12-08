local Classes = ACF.Classes

Classes.DefineClass("ACF.Missiles.SurfaceToAir.MIM104DE", "ACF.Missiles.SurfaceToAir", function(CLASS)
	CLASS.Name		= "MIM-104D/E PAC-2"
	CLASS.Description	= "Long to Medium range suface to air missile with a large proxy warhead."
	CLASS.Model		= "models/missiles/fap_pac2.mdl"
	CLASS.Length		= 530
	CLASS.Caliber		= 410
	CLASS.Mass		= 315
	CLASS.Year		= 2015
	CLASS.ReloadTime	= 9
	CLASS.ExhaustPos  = Vector(-90)
	CLASS.Racks		= { ["ACF.Racks.1xRK"] = true, ["ACF.Racks.pac2"] = true, ["ACF.Racks.pac2_dual"] = true }
	CLASS.Guidances	= { ["ACF.Missiles.Guidance.Dumb"] = true, ["ACF.Missiles.Guidance.ActiveRadar"] = true }
	CLASS.Navigation	= "ACF.Missiles.Navigation.APN"
	CLASS.Fuzes			= { ["ACF.Missiles.Fuze.Contact"] = true, ["ACF.Missiles.Fuze.Radio"] = true }
	CLASS.SeekCone	= 10
	CLASS.ViewCone	= 30
	CLASS.Agility		= 0.015
	CLASS.ArmDelay	= 0.25
	CLASS.Round = {
		Model           = "models/missiles/fap_pac2.mdl",
		RackModel       = "models/missiles/fap_pac2.mdl",
		MaxLength       = 530,
		Armor           = 35,
		ProjLength      = 25,
		PropLength      = 100,
		Thrust          = 600000, -- in kg*in/s^2
		FuelConsumption = 0.04, -- in g/s/f
		StarterPercent  = 0.05,
		MaxAgilitySpeed = 450, -- in m/s
		DragCoef        = 0.15,
		FinMul          = 0.3,
		GLimit          = 30,
		TailFinMul      = 0.005,
		CanDelayLaunch  = true,
		ActualLength    = 242,
		ActualWidth     = 27
	}
	CLASS.Preview = {
		Height = 100,
		FOV    = 60,
	}
end)

Classes.DefineClass("ACF.Missiles.SurfaceToAir.MIM104F", "ACF.Missiles.SurfaceToAir", function(CLASS)
	CLASS.Name		= "MIM-104F PAC-3 MSE"
	CLASS.Description	= "Long to medium range, hit to kill, anti air and balistic missile."
	CLASS.Model		= "models/missiles/pac3_mse.mdl"
	CLASS.Length		= 530
	CLASS.Caliber		= 290
	CLASS.Mass		= 315
	CLASS.Year		= 2015
	CLASS.ReloadTime	= 90
	CLASS.ExhaustPos  = Vector(-90)
	CLASS.Racks		= { ["ACF.Racks.1xRK"] = true, ["ACF.Racks.pac3_mse"] = true, ["ACF.Racks.double_pac3_mse"] = true, ["ACF.Racks.triple_pac3_mse"] = true }
	CLASS.Guidances	= { ["ACF.Missiles.Guidance.Dumb"] = true, ["ACF.Missiles.Guidance.ActiveRadar"] = true, ["ACF.Missiles.Guidance.AntiMissile"] = true }
	CLASS.Navigation	= "ACF.Missiles.Navigation.APN"
	CLASS.Fuzes			= { ["ACF.Missiles.Fuze.Contact"] = true }
	CLASS.SeekCone	= 10
	CLASS.ViewCone	= 30
	CLASS.Agility		= 0.015
	CLASS.ArmDelay	= 0.25
	CLASS.Round = {
		Model           = "models/missiles/pac3_mse.mdl",
		RackModel       = "models/missiles/pac3_mse.mdl",
		MaxLength       = 530,
		Armor           = 35,
		ProjLength      = 5,
		PropLength      = 100,
		Thrust          = 900000, -- in kg*in/s^2
		FuelConsumption = 0.04, -- in g/s/f
		StarterPercent  = 0.05,
		MaxAgilitySpeed = 450, -- in m/s
		DragCoef        = 0.05,
		FinMul          = 0.3,
		GLimit          = 30,
		TailFinMul      = 0.001,
		CanDelayLaunch  = true,
		ActualLength    = 242,
		ActualWidth     = 18
	}
	CLASS.Preview = {
		Height = 100,
		FOV    = 60,
	}
end)