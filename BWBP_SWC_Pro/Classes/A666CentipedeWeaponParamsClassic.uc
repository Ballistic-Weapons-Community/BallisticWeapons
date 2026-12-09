// Ported from BW 2.5 by port25.py () gen=dcc340b7a652
class A666CentipedeWeaponParamsClassic extends BallisticWeaponParams;

#exec OBJ LOAD FILE=BWBP_SkrithWar_Sounds.uax
// Classic values: the BW 2.5 add-on's own numbers (port25.py), used in every game style for now.

defaultproperties
{
	Begin Object Class=InstantEffectParams Name=ClassicPrimaryEffectParams
		TraceRange=(Min=6000.000000,Max=6000.000000)
		WaterTraceRange=4200
		RangeAtten=0.400000
		Damage=50
		HeadMult=1.4
		LimbMult=0.62
		DamageType=Class'BWBP_SWC_Pro.DTA666Laser'
		DamageTypeHead=Class'BWBP_SWC_Pro.DTA666LaserHead'
		DamageTypeArm=Class'BWBP_SWC_Pro.DTA666Laser'
		PenetrateForce=200
		bPenetrate=True
		PDamageFactor=0.600000
		WallPDamageFactor=0.400000
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BWBP_SWC_Pro.A666FlashEmitter'
		FlashScaleFactor=1.000000
		FireSound=(Sound=Sound'BWBP_SkrithWar_Sounds.SG_MediumFire',Volume=2.200000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=40.000000
		Chaos=-1.000000
		Inaccuracy=(X=8,Y=4)
		SplashDamage=false
		RecommendSplashDamage=false
		BotRefireRate=0.95
		WarnTargetPct=0.200000
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.150000
		AmmoPerFire=1
		PreFireTime=0.0
		PreFireAnim=PreFire
		FireAnim=Fire
		FireLoopAnim="Idle"
		FireEndAnim=
		PreFireAnimRate=1.0
		FireAnimRate=1.0
		FireLoopAnimRate=1.0
		FireEndAnimRate=1.0
		BurstFireRateFactor=1.00
		FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams'
	End Object

	Begin Object Class=InstantEffectParams Name=ClassicSecondaryEffectParams
		TraceRange=(Min=6000.000000,Max=6000.000000)
		WaterTraceRange=4200
		RangeAtten=0.400000
		Damage=50
		HeadMult=1.4
		LimbMult=0.62
		DamageType=Class'BWBP_SWC_Pro.DTA666Laser'
		DamageTypeHead=Class'BWBP_SWC_Pro.DTA666LaserHead'
		DamageTypeArm=Class'BWBP_SWC_Pro.DTA666Laser'
		PenetrateForce=200
		bPenetrate=True
		PDamageFactor=0.600000
		WallPDamageFactor=0.400000
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BWBP_SWC_Pro.A666FlashEmitter'
		FlashScaleFactor=1.000000
		FireSound=(Sound=Sound'BWBP_SkrithWar_Sounds.LR_LaserBeam',Volume=3.200000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=4.000000
		Chaos=0.005000
		Inaccuracy=(X=8,Y=4)
		SplashDamage=True
		RecommendSplashDamage=True
		BotRefireRate=0.999000
		WarnTargetPct=0.010000
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		FireInterval=0.080000
		AmmoPerFire=3
		PreFireTime=0.0
		PreFireAnim=PreFire
		FireAnim=
		FireLoopAnim="Idle"
		FireEndAnim=
		PreFireAnimRate=1.0
		FireAnimRate=1.0
		FireLoopAnimRate=1.0
		FireEndAnimRate=1.0
		BurstFireRateFactor=1.00
		FireEffectParams(0)=InstantEffectParams'ClassicSecondaryEffectParams'
	End Object

	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.010000),(InVal=0.200000,OutVal=0.200000),(InVal=0.300000,OutVal=0.270000),(InVal=0.600000,OutVal=-0.250000),(InVal=0.700000,OutVal=-0.250000),(InVal=1.000000,OutVal=0.100000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.180000),(InVal=0.200000,OutVal=0.300000),(InVal=0.300000,OutVal=0.170000),(InVal=0.600000,OutVal=-0.150000),(InVal=0.700000,OutVal=0.100000),(InVal=1.000000,OutVal=0.500000)))
		XRandFactor=0.200000
		YRandFactor=0.200000
		MaxRecoil=1024.000000
		DeclineTime=1.500000
		DeclineDelay=0.300000
		ViewBindFactor=0.250000
		PitchFactor=0.800000
		YawFactor=0.800000
		CrouchMultiplier=0.600000
		HipMultiplier=1.000000
		bViewDecline=True
	End Object

	Begin Object Class=AimParams Name=ClassicAimParams
		AimSpread=(Min=16,Max=2048)
		AimAdjustTime=0.500000
		CrouchMultiplier=0.600000
		ADSMultiplier=0.700000
		ViewBindFactor=0.150000
		SprintChaos=0.400000
		SprintOffset=(Pitch=-500,Yaw=-1024)
		JumpChaos=0.300000
		JumpOffset=(Pitch=-5000,Yaw=-1000)
		FallingChaos=0.400000
		AimDamageThreshold=75
		ChaosDeclineTime=2.000000
		ChaosSpeedThreshold=650
		ChaosTurnThreshold=131072
	End Object

	Begin Object Class=WeaponParams Name=ClassicParams
		InventorySize=7
		PlayerSpeedFactor=0.550000
		PlayerJumpFactor=1.000000
		SightingTime=0.350000
		SightOffset=(X=4.000000,Y=0.100000,Z=30.250000)
		SightPivot=(Pitch=1024)
		MagAmmo=100
		CockAnimRate=1.000000
		ReloadAnimRate=1.000000
		ViewOffset=(X=-9.000000,Y=13.000000,Z=-15.000000)
		ViewPivot=(Pitch=600)
		SightDisplayFOV=40
		WeaponModes(0)=(ModeName="Rapid Fire",ModeID="WM_FullAuto")
		WeaponModes(1)=(ModeName="Black Hole",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(2)=(ModeName="Explosive Beam",bUnavailable=True)
		WeaponModes(3)=(bUnavailable=True)
		InitialWeaponMode=0
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
	End Object
	Layouts(0)=WeaponParams'ClassicParams'
}
