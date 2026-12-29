class ProtonWeaponParamsRealistic extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=ProtonParams_ProtonRecoil Name=ProtonRecoilParams
	End Object

	Begin Object Class=AimParams Name=RealisticAimParams
		AimSpread=(Min=16,Max=2560)
		ADSMultiplier=0.000000
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ChaosDeclineTime=1.250000
		ChaosSpeedThreshold=300
	End Object

	Begin Object Class=WeaponParams Name=RealisticParams
		InventorySize=4
		SightMoveSpeedFactor=0.6
		SightingTime=0.20
		DisplaceDurationMult=1
		MagAmmo=100
        RecoilParams(0)=RecoilParams'ProtonRecoilParams'
        AimParams(0)=AimParams'RealisticAimParams'
    End Object 
    Layouts(0)=WeaponParams'RealisticParams'
}