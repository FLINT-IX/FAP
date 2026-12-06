local Classes = ACF.Classes

Classes.DefineClass("ACF.Missiles.AntiTankGuided.AGM-176", "ACF.Missiles.AntiTankGuided", function(CLASS)
	CLASS.Name			= "AGM-176 Griffin"
	CLASS.Description	= "The AGM-176 Griffin is a lightweight, precision-guided mini-missile made for low-collateral-damage strikes from air, land, or sea platforms"
	CLASS.Model			= "models/missiles/fap_griffin.mdl"
	CLASS.Length		= 109	-- Length not counting the probe
	CLASS.Caliber		= 140
	CLASS.Mass			= 15
	CLASS.Year			= 2008
	CLASS.ReloadTime	= 25
	CLASS.ExhaustPos  	= Vector(-23)
	CLASS.Racks			= { ["ACF.Racks.1xRK"] = true }
	CLASS.Guidances		= { ["ACF.Missiles.Guidance.Dumb"] = true, ["ACF.Missiles.Guidance.Laser"] = true , ["ACF.Missiles.Guidance.GPSGuided"] = true }
	CLASS.Navigation	= "ACF.Missiles.Navigation.PN"
	CLASS.Fuzes			= { ["ACF.Missiles.Fuze.Contact"] = true }
	CLASS.ViewCone		= 40
	CLASS.SeekCone		= 10
	CLASS.Agility		= 0.001
	CLASS.ArmDelay		= 0.1
	CLASS.HitDeviate	= true
	CLASS.Round			= {
		Model           	= "models/missiles/fap_griffin.mdl",
		RackModel       	= "models/missiles/fap_griffin_folded.mdl",
		MaxLength       	= 109,
		Armor           	= 1,
		ProjLength      	= 45,
		PropLength      	= 30,
		Thrust          	= 34000, -- in kg*in/s^2
		FuelConsumption 	= 0.075, -- in g/s/f
		StarterPercent  	= 0.4,
		MaxAgilitySpeed 	= 150, -- in m/s
		DragCoef        	= 0.01,
		FinMul          	= 0.1,
		GLimit          	= 10,
		TailFinMul      	= 0.05,
		PenMul          	= 1.084,
		FillerMul       	= 12,
		LinerMassMul    	= 1,
		Standoff        	= 33.5,
		ActualLength    	= 57,
		ActualWidth     	= 6.5
	}
	CLASS.Preview		= {
		FOV = 60,
	}
end)