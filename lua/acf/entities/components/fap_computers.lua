local ACF        = ACF
local Classes   = ACF.Classes

do -- GPS transmitter
	local ZERO = Vector()

	Classes.DefineClass("ACF.Components.FAP_GPSTransmitter", "ACF.Components.GuidanceComputer", function(CLASS)
		CLASS.Name        = "Advanced GPS Transmitter"
		CLASS.Description = "An advanced transmitter for Active GPS-based guided munitions."
		CLASS.Model       = "models/props_lab/reciever_cart.mdl"
		CLASS.Mass        = 300
		CLASS.Cost        = 15
		CLASS.Inputs      = { "Coordinates (The vector to pass along to the linked rack) [VECTOR]" }
		CLASS.Outputs     = {
			"Transmitting (Whether or not the transmitter is functioning)",
			"Jammed (Whether or not the transmitter is being countered)",
			"Current Coordinates (The vector currently being transmitted) [VECTOR]" }
		CLASS.Preview = {
			FOV = 80,
		}
		CLASS.CreateMenu = function(Data, Menu)
			Menu:AddLabel("Mass : " .. Data.Mass .. " kg")
			--Menu:AddLabel("This entity can be jammed.") -- Not yet
		end
		-- Serverside actions
		CLASS.OnUpdate = function(Entity)
			Entity.IsGPS_Advanced       = true
			Entity.IsJammed    = false
			Entity.InputCoords = Vector()
			Entity.Coordinates = Vector()
			Entity.Spread      = 0

			WireLib.TriggerOutput(Entity, "Current Coordinates", Vector())
			WireLib.TriggerOutput(Entity, "Transmitting", 0)
			WireLib.TriggerOutput(Entity, "Jammed", 0)
		end
		CLASS.OnLast = function(Entity)
			Entity.IsGPS_Advanced       = nil
			Entity.IsJammed    = nil
			Entity.InputCoords = nil
			Entity.Coordinates = nil
			Entity.Spread      = nil
		end
		CLASS.OnOverlayTitle = function(Entity)
			if not Entity.IsGPS_Advanced then return end
			if Entity.IsJammed then return "Jammed" end
			if Entity.InputCoords ~= Vector() then
				return "Transmitting"
			end
		end
		CLASS.OnOverlayBody = function(Entity, State)
			if not Entity.IsGPS_Advanced then return end

			State:AddCoordinates("Coordinates", Entity.Coordinates:Unpack())
		end
		CLASS.OnDamaged = function(Entity)
			Entity.Spread = ACF.MaxDamageInaccuracy * (1 - math.Round(Entity.ACF.Health / Entity.ACF.MaxHealth, 2))
		end
		CLASS.OnEnabled = function(Entity)
			local Coordinates = Entity.Inputs.Coordinates

			if Coordinates and Coordinates.Path then
				Entity:TriggerInput("Coordinates", Coordinates.Value)
			end
		end
		CLASS.OnDisabled = function(Entity)
			Entity:TriggerInput("Coordinates", Vector())
		end
		CLASS.OnThink = function(Entity)
			if Entity.InputCoords == ZERO then return end

			local Spread = VectorRand(-Entity.Spread, Entity.Spread)

			Entity.Coordinates = Entity.InputCoords + Spread

			WireLib.TriggerOutput(Entity, "Current Coordinates", Entity.Coordinates)

			Entity:UpdateOverlay()
		end
	end)
end