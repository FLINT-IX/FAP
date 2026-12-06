
local ACF = ACF
local Classes = ACF.Classes

Classes.DefineClass("ACF.Missiles.Guidance.GPSAdvanced", "ACF.Missiles.Guidance.GPSGuided", function(CLASS, BASE)

        CLASS.Name = "GPS Advanced"

        -- Shared so the ammo menu can price missile rounds clientside.
        function CLASS:GetCost()
            return 5
        end

        if CLIENT then

            CLASS.Description =
                "GPS guidance that updates the target position during flight."

        else

            function CLASS:OnLaunched(Missile)
                BASE.OnLaunched(self, Missile)
            end

            function CLASS:GetGuidance()

                local Computer = self:GetComputer()

                -- Update the target while a valid GPS signal is available.
                if Computer
                    and Computer.IsGPS_Advanced
                    and Computer.InputCoords ~= vector_origin
                    and not Computer.IsJammed
                then
                    self.TarPos = Computer.Coordinates
                end

                -- Continue guiding toward the last known position
                -- if the GPS signal is temporarily unavailable.
                if not self.TarPos then return end

                return {
                    TargetPos = self.TarPos
                }
            end

        end
    end
)
