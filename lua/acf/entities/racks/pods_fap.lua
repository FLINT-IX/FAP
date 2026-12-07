local Classes = ACF.Classes

Classes.DefineClass("ACF.Racks.pac3_mse", "ACF.Racks.BaseRack", function(CLASS)
	CLASS.Name		= "MIM104F Container"
	CLASS.Description	= "Two patriot missile kept safe from blast/frag."
	CLASS.Model		= "models/missiles/pac3_mse_pod.mdl"
	CLASS.EntType		= "Pod"
	CLASS.Caliber		= 290
	CLASS.Mass		= 1000
	CLASS.Year		= 2015
	CLASS.Armor		= 15
	CLASS.Preview = {
		Height = 110,
		FOV    = 60,
	}

	CLASS.ProtectMissile = true
	CLASS.HideMissile = false

	CLASS.MountPoints = {
		{ Name = "missile1", Position = Vector(0, -13, 0) },
		{ Name = "missile2", Position = Vector(0, 13, 0) },
	}
end)

Classes.DefineClass("ACF.Racks.double_pac3_mse", "ACF.Racks.BaseRack", function(CLASS)
	CLASS.Name		= "MIM104F Double Container"
	CLASS.Description	= "Four patriot missile kept safe from blast/frag."
	CLASS.Model		= "models/missiles/pac3_mse_pod_quad.mdl"
	CLASS.EntType		= "Pod"
	CLASS.Caliber		= 290
	CLASS.Mass		= 2000
	CLASS.Year		= 2015
	CLASS.Armor		= 15
	CLASS.Preview = {
		Height = 110,
		FOV    = 60,
	}

	CLASS.ProtectMissile = true
	CLASS.HideMissile = false

	CLASS.MountPoints = {
		{ Name = "missile1", Position = Vector(0, -13, 13) },
		{ Name = "missile2", Position = Vector(0, 13, 13) },
		{ Name = "missile3", Position = Vector(0, -13, -13) },
		{ Name = "missile4", Position = Vector(0, 13, -13) },
	}
end)

Classes.DefineClass("ACF.Racks.triple_pac3_mse", "ACF.Racks.BaseRack", function(CLASS)
	CLASS.Name		= "MIM104F Triple Container"
	CLASS.Description	= "Six patriot missile kept safe from blast/frag."
	CLASS.Model		= "models/missiles/pac3_mse_pod_six.mdl"
	CLASS.EntType		= "Pod"
	CLASS.Caliber		= 290
	CLASS.Mass		= 2000
	CLASS.Year		= 2015
	CLASS.Armor		= 15
	CLASS.Preview = {
		Height = 110,
		FOV    = 60,
	}

	CLASS.ProtectMissile = true
	CLASS.HideMissile = false

	CLASS.MountPoints = {
		{ Name = "missile1", Position = Vector(0, -13, 27) },
		{ Name = "missile2", Position = Vector(0, 13, 27) },
		{ Name = "missile3", Position = Vector(0, -13, -27) },
		{ Name = "missile4", Position = Vector(0, 13, -27) },
		{ Name = "missile5", Position = Vector(0, -13, 0) },
		{ Name = "missile6", Position = Vector(0, 13, 0) },
	}
end)

Classes.DefineClass("ACF.Racks.pac2", "ACF.Racks.BaseRack", function(CLASS)
	CLASS.Name		= "MIM104D/E Container"
	CLASS.Description	= "A single patriot missile kept safe from blast/frag."
	CLASS.Model		= "models/missiles/fap_pac2_container.mdl"
	CLASS.EntType		= "Pod"
	CLASS.Caliber		= 410
	CLASS.Mass		= 1750
	CLASS.Year		= 1990
	CLASS.Armor		= 15
	CLASS.Preview = {
		Height = 110,
		FOV    = 60,
	}

	CLASS.ProtectMissile = true
	CLASS.HideMissile = false

	CLASS.MountPoints = {
		{ Name = "missile1", Position = Vector(0, 0, 0) },
	}
end)

Classes.DefineClass("ACF.Racks.pac2_dual", "ACF.Racks.BaseRack", function(CLASS)
	CLASS.Name		= "MIM104D/E Dual Container"
	CLASS.Description	= "Two patriot missile kept safe from blast/frag."
	CLASS.Model		= "models/missiles/fap_pac2_container_dual.mdl"
	CLASS.EntType		= "Pod"
	CLASS.Caliber		= 410
	CLASS.Mass		= 3500
	CLASS.Year		= 1990
	CLASS.Armor		= 15
	CLASS.Preview = {
		Height = 110,
		FOV    = 60,
	}

	CLASS.ProtectMissile = true
	CLASS.HideMissile = false

	CLASS.MountPoints = {
		{ Name = "missile1", Position = Vector(0, -25, 0) },
		{ Name = "missile2", Position = Vector(0, 25, 0) },
	}
end)

Classes.DefineClass("ACF.Racks.6xUARRK_XL", "ACF.Racks.BaseRack", function(CLASS)
	CLASS.Name		= "6x Launch Tube XL"
	CLASS.Description	= "6-pack of death, used to efficiently carry artillery rockets"
	CLASS.Model		= "models/missiles/6pod_rk_XL.mdl"
	CLASS.RackModel	= "models/missiles/6pod_rk_cover_XL.mdl"
	CLASS.EntType		= "Pod"
	CLASS.Mass		= 500
	CLASS.Year		= 1980
	CLASS.Armor		= 5
	CLASS.Spread		= 0.04
	CLASS.Preview = {
		FOV = 60,
	}

	CLASS.ProtectMissile = true

	CLASS.MountPoints = {
		{ Name = "missile1", Position = Vector(0.035, -13.480, 6.84) },
		{ Name = "missile2", Position = Vector(0.025, 0.03, 6.84) },
		{ Name = "missile3", Position = Vector(0.025, 13.480, 6.84) },
		{ Name = "missile4", Position = Vector(0.025, -13.480, -6.84) },
		{ Name = "missile5", Position = Vector(0.025, 0.03, -6.84) },
		{ Name = "missile6", Position = Vector(0.025, 13.480, -6.84) },
	}
end)


Classes.DefineClass("ACF.Racks.6xUARRK_atacms", "ACF.Racks.BaseRack", function(CLASS)
	CLASS.Name		= "6x Launch Tube ATACMS"
	CLASS.Description	= "Holds a single MGM-140 missile, hides whether the launcher is carrying rockets or a long-range missile"
	CLASS.Model		= "models/missiles/6pod_rk_XL.mdl"
	CLASS.RackModel	= "models/missiles/6pod_rk_cover_atacms.mdl"
	CLASS.EntType		= "Pod"
	CLASS.Mass		= 500
	CLASS.Year		= 1980
	CLASS.Armor		= 5
	CLASS.Spread		= 0.04
	CLASS.Preview = {
		FOV = 60,
	}

	CLASS.ProtectMissile = true

	CLASS.MountPoints = {
		{ Name = "missile1", Position = Vector(0.035, 0, 0) },
	}
end)