local Classes = ACF.Classes
Classes.DefineClass("ACF.Missiles.Tactical", "ACF.Missiles.BaseMissile", function(CLASS)
	CLASS.Name			= "Tactical Missiles"
	CLASS.ID 			= "TAC"
	CLASS.Description	= "Specialized weapons that destroy a variety of targets at extreme ranges."
	CLASS.Sound			= "acf_missiles/missiles/missile_rocket.mp3"
	CLASS.Effect		= "Rocket Motor ATGM"
	CLASS.Spread		= 1
	CLASS.Blacklist		= { ["ACF.Ammunition.AP"] = true, ["ACF.Ammunition.APHE"] = true, ["ACF.Ammunition.HP"] = true, ["ACF.Ammunition.FL"] = true, ["ACF.Ammunition.SM"] = true }
	CLASS.LimitConVar 	= {
		Name = "_acfm_tac",
		Amount = 12,
		Text = "Maximum number of tactical missiles that can be loaded at once. Differentiates from the acf_rack limit."
	}
end)

Classes.DefineClass("ACF.Missiles.Tactical.BGM-109", "ACF.Missiles.Tactical", function(CLASS)
	CLASS.Name		= "BGM-109 Tomahawk"
	CLASS.Description	= "Super long range cruise missile with a massive warhead and many guidance types."
	CLASS.Model		= "models/missiles/fap_tlam_unfolded.mdl"
	CLASS.Length		= 250 * 2.53
	CLASS.Caliber		= 518
	CLASS.Mass		= 1600
	CLASS.Year		= 1983
	CLASS.ReloadTime	= 12
	CLASS.ExhaustPos  = Vector(-29)
	CLASS.Racks		= { ["ACF.Racks.1xRK"] = true }
	CLASS.Guidances	= { ["ACF.Missiles.Guidance.Dumb"] = true, ["ACF.Missiles.Guidance.GPSGuided"] = true, ["ACF.Missiles.Guidance.GPSTerrainAvoidant"] = true, ["ACF.Missiles.Guidance.GPSAdvanced"] = true}
	CLASS.Navigation	= "ACF.Missiles.Navigation.PN"
	CLASS.Fuzes		= { ["ACF.Missiles.Fuze.Contact"] = true, ["ACF.Missiles.Fuze.Optical"] = true }
	CLASS.Agility		= 0.05
	CLASS.ArmDelay	= 0.25
	CLASS.Round = {
		Model           = "models/missiles/fap_tlam_unfolded.mdl",
		RackModel       = "models/missiles/fap_tlam_folded.mdl",
		MaxLength       = 250 * 2.53,
		Armor           = 30,
		ProjLength      = 50,
		PropLength      = 100,
		Thrust          = 2000000, -- in kg*in/s^2
		FuelConsumption = 0.01, -- in g/s/f
		StarterPercent  = 0.05,
		MaxAgilitySpeed = 100, -- in m/s
		DragCoef        = 3,
		FinMul          = 0.5,
		GLimit          = 10,
		TailFinMul      = 0.1,
		CanDelayLaunch  = true,
		ActualLength    = 240,
		ActualWidth     = 27.5
	}
	CLASS.Preview = {
		Height = 90,
		FOV    = 60,
	}
end)

Classes.DefineClass("ACF.Missiles.Tactical.RGM-84", "ACF.Missiles.Tactical", function(CLASS)
	CLASS.Name			= "RGM-84 Harpoon"
	CLASS.Description	= "American all-weather, over-the-horizon, sea-skimming anti-ship cruise missile"
	CLASS.Model			= "models/missiles/fap_harpoon.mdl"
	CLASS.Length		= 460
	CLASS.Caliber		= 340
	CLASS.Mass			= 691
	CLASS.Year			= 1977
	CLASS.ReloadTime	= 45
	CLASS.ExhaustPos  	= Vector(-60)
	CLASS.Racks			= { ["ACF.Racks.1xRK"] = true, ["ACF.Racks.2xRK"] = true }
	CLASS.Guidances		= { ["ACF.Missiles.Guidance.Dumb"] = true, ["ACF.Missiles.Guidance.SemiActiveRadar"] = true, ["ACF.Missiles.Guidance.ActiveRadar"] = true }
	CLASS.Navigation  	= "ACF.Missiles.Navigation.APN"
	CLASS.Fuzes			= { ["ACF.Missiles.Fuze.Contact"] = true, ["ACF.Missiles.Fuze.Radio"] = true }
	CLASS.SeekCone		= 10
	CLASS.ViewCone		= 20
	CLASS.Agility		= 0.02
	CLASS.ArmDelay		= 0.4
	CLASS.HitDeviate  	= false
	CLASS.Round 		= {
		Model           	= "models/missiles/fap_harpoon.mdl",
		MaxLength       	= 460,
		Armor           	= 5,
		ProjLength      	= 180,
		PropLength      	= 220,
		Thrust          	= 4000000, -- in kg*in/s^2
		FuelConsumption 	= 0.03, -- in g/s/f
		StarterPercent  	= 0.05,
		MaxAgilitySpeed 	= 300, -- in m/s
		DragCoef        	= 0.05,
		FinMul          	= 0.3,
		GLimit          	= 12,
		TailFinMul      	= 0.001,
		CanDelayLaunch  	= true,
		ActualLength    	= 185,
		ActualWidth     	= 26
	}
	CLASS.Preview 		= {
		Height = 100,
		FOV    = 60,
	}
end)