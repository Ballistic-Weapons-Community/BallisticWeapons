// Ported from BW 2.5 by port25.py () gen=b68fa5f13710
class GoldenPistolWeaponParamsClassic extends BallisticWeaponParams;

#exec OBJ LOAD FILE=BWBP_SKBP10_Sounds.uax
// Classic values: the BW 2.5 add-on's own numbers (port25.py), used in every game style for now.

defaultproperties
{
	Begin Object Class=InstantEffectParams Name=ClassicPrimaryEffectParams
		TraceRange=(Min=50000.000000,Max=50000.000000)
		WaterTraceRange=25000
		RangeAtten=1.000000
		Damage=2500
		HeadMult=2
		LimbMult=0.5
		DamageType=Class'BWBP_SKC_Pro.DTGolden'
		DamageTypeHead=Class'BWBP_SKC_Pro.DTGoldenHead'
		DamageTypeArm=Class'BWBP_SKC_Pro.DTGolden'
		PenetrationEnergy=256.000000
		PenetrateForce=250
		bPenetrate=True
		PDamageFactor=0.600000
		WallPDamageFactor=0.400000
		MomentumTransfer=35000
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.M925FlashEmitter'
		FlashScaleFactor=1.100000
		FireSound=(Sound=Sound'BWBP_SKBP10_Sounds.Eagle.GoldEagle-Fire',Volume=7.100000)
		Recoil=256.000000
		Chaos=0.000000
		PushbackForce=25.000000
		Inaccuracy=(X=0,Y=0)
		SplashDamage=false
		RecommendSplashDamage=false
		BotRefireRate=0.900000
		WarnTargetPct=0.100000
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.5
		AmmoPerFire=1
		PreFireTime=0.0
		PreFireAnim=PreFire
		FireAnim=Fire
		FireLoopAnim=FireLoop
		FireEndAnim=
		PreFireAnimRate=1.0
		FireAnimRate=1.0
		FireLoopAnimRate=1.0
		FireEndAnimRate=1.0
		BurstFireRateFactor=1.00
		FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams'
	End Object

	Begin Object Class=FireEffectParams Name=ClassicSecondaryEffectParams
		SpreadMode=FSM_Rectangle
		FlashScaleFactor=1.000000
		FireSound=(Volume=1.000000,Radius=255.000000,Pitch=1.000000,bNoOverride=True)
		Chaos=-1.000000
		SplashDamage=false
		RecommendSplashDamage=false
		BotRefireRate=0.300000
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		FireInterval=0.200000
		AmmoPerFire=0
		PreFireTime=0.0
		PreFireAnim=PreFire
		FireAnim=
		FireLoopAnim=FireLoop
		FireEndAnim=FireEnd
		PreFireAnimRate=1.0
		FireAnimRate=1.0
		FireLoopAnimRate=1.0
		FireEndAnimRate=1.0
		BurstFireRateFactor=1.00
		FireEffectParams(0)=FireEffectParams'ClassicSecondaryEffectParams'
	End Object

	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		ADSViewBindFactor=0.300000
		XCurve=(Points=(,(InVal=1.000000,OutVal=1.000000)))
		YCurve=(Points=(,(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.500000
		YRandFactor=0.500000
		MaxRecoil=256.000000
		DeclineTime=0.100000
		DeclineDelay=0.100000
		ViewBindFactor=0.200000
		PitchFactor=1.000000
		YawFactor=0.000000
		CrouchMultiplier=0.700000
		HipMultiplier=1.000000
		bViewDecline=True
	End Object

	Begin Object Class=AimParams Name=ClassicAimParams
		AimSpread=(Min=0,Max=0)
		AimAdjustTime=0.500000
		CrouchMultiplier=0.700000
		ADSMultiplier=0.700000
		ViewBindFactor=0.150000
		SprintChaos=0.400000
		JumpChaos=0.000000
		JumpOffset=(Pitch=1000,Yaw=-500)
		FallingChaos=0.400000
		AimDamageThreshold=100
		ChaosDeclineTime=0.000000
		ChaosSpeedThreshold=5400
		ChaosTurnThreshold=550000
	End Object

	Begin Object Class=WeaponParams Name=ClassicParams
		InventorySize=7
		PlayerSpeedFactor=1.100000
		PlayerJumpFactor=1.000000
		SightingTime=0.350000
		SightOffset=(X=-10.000000,Y=-7.750000,Z=48.000000)
		SightPivot=(Pitch=1024,Roll=-1024)
		MagAmmo=1
		CockAnimRate=1.000000
		ReloadAnimRate=1.000000
		ViewOffset=(X=-10.000000,Y=17.500000,Z=-22.000000)
		ViewPivot=(Yaw=32768,Roll=16384)
		SightDisplayFOV=40
		bNeedCock=True
		WeaponModes(0)=(ModeName="Semi-Automatic")
		WeaponModes(1)=(ModeName="Mode-2",bUnavailable=True,Value=7.000000)
		WeaponModes(2)=(bUnavailable=True)
		InitialWeaponMode=0
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
	End Object
	Layouts(0)=WeaponParams'ClassicParams'
}
