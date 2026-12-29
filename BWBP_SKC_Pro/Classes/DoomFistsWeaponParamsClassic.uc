// Ported from BW 2.5 by port25.py () gen=3d88d8197380
class DoomFistsWeaponParamsClassic extends BallisticWeaponParams;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
// Classic values: the BW 2.5 add-on's own numbers (port25.py), used in every game style for now.

defaultproperties
{
	Begin Object Class=MeleeEffectParams Name=ClassicPrimaryEffectParams
		TraceRange=(Min=80.000000,Max=80.000000)
		WaterTraceRange=80
		RangeAtten=1.000000
		Damage=18
		HeadMult=3.33
		LimbMult=0.56
		DamageType=Class'BWBP_SKC_Pro.DTBrawling'
		DamageTypeHead=Class'BWBP_SKC_Pro.DTBrawlingHead'
		DamageTypeArm=Class'BWBP_SKC_Pro.DTBrawlingLimb'
		PDamageFactor=0.500000
		WallPDamageFactor=0.400000
		MomentumTransfer=30000
		UseRunningDamage=True
		RunningSpeedThreshold=1000.000000
		SpreadMode=FSM_Rectangle
		FlashScaleFactor=1.000000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.M763.M763Swing',Radius=32.000000,bAtten=True)
		Chaos=-1.000000
		SplashDamage=false
		RecommendSplashDamage=false
		BotRefireRate=0.800000
		WarnTargetPct=0.050000
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.550000
		AmmoPerFire=0
		PreFireTime=0.0
		PreFireAnim=PreFire
		FireAnim="Punch"
		FireLoopAnim=FireLoop
		FireEndAnim=FireEnd
		PreFireAnimRate=1.0
		FireAnimRate=1.300000
		FireLoopAnimRate=1.0
		FireEndAnimRate=1.0
		BurstFireRateFactor=1.00
		FireEffectParams(0)=MeleeEffectParams'ClassicPrimaryEffectParams'
	End Object

	Begin Object Class=MeleeEffectParams Name=ClassicSecondaryEffectParams
		TraceRange=(Min=80.000000,Max=80.000000)
		WaterTraceRange=80
		RangeAtten=1.000000
		Damage=30
		HeadMult=2.67
		LimbMult=0.67
		DamageType=Class'BWBP_SKC_Pro.DTBrawling'
		DamageTypeHead=Class'BWBP_SKC_Pro.DTBrawlingHead'
		DamageTypeArm=Class'BWBP_SKC_Pro.DTBrawlingLimb'
		PDamageFactor=0.500000
		WallPDamageFactor=0.400000
		MomentumTransfer=30000
		UseRunningDamage=True
		RunningSpeedThreshold=1000.000000
		SpreadMode=FSM_Rectangle
		FlashScaleFactor=1.000000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.M763.M763Swing',Radius=32.000000,bAtten=True)
		Chaos=-1.000000
		SplashDamage=false
		RecommendSplashDamage=false
		BotRefireRate=0.800000
		WarnTargetPct=0.050000
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		FireInterval=1.000000
		AmmoPerFire=0
		PreFireTime=0.0
		PreFireAnim=PreFire
		FireAnim="PunchR"
		FireLoopAnim=FireLoop
		FireEndAnim=FireEnd
		PreFireAnimRate=1.0
		FireAnimRate=1.700000
		FireLoopAnimRate=1.0
		FireEndAnimRate=1.0
		BurstFireRateFactor=1.00
		FireEffectParams(0)=MeleeEffectParams'ClassicSecondaryEffectParams'
	End Object

	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		XCurve=(Points=(,(InVal=1.000000,OutVal=1.000000)))
		YCurve=(Points=(,(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.500000
		YRandFactor=0.500000
		MaxRecoil=2048.000000
		DeclineTime=2.000000
		DeclineDelay=0.300000
		ViewBindFactor=0.500000
		PitchFactor=1.000000
		YawFactor=1.000000
		CrouchMultiplier=0.700000
		HipMultiplier=1.000000
		bViewDecline=True
	End Object

	Begin Object Class=AimParams Name=ClassicAimParams
		AimSpread=(Min=16,Max=2560)
		AimAdjustTime=0.500000
		CrouchMultiplier=0.700000
		ADSMultiplier=0.700000
		ViewBindFactor=0.500000
		SprintChaos=0.400000
		JumpChaos=0.400000
		JumpOffset=(Pitch=-5000,Yaw=-1000)
		FallingChaos=0.400000
		AimDamageThreshold=100
		ChaosDeclineTime=2.000000
		ChaosSpeedThreshold=500
		ChaosTurnThreshold=131072
	End Object

	Begin Object Class=WeaponParams Name=ClassicParams
		InventorySize=1
		PlayerSpeedFactor=1.350000
		PlayerJumpFactor=1.000000
		SightingTime=0.350000
		SightOffset=(Z=2.500000)
		MagAmmo=1
		CockAnimRate=1.000000
		ReloadAnimRate=1.000000
		ViewOffset=(X=-40.000000,Y=-1.000000,Z=-8.000000)
		ViewPivot=(Yaw=-32768)
		SightDisplayFOV=30
		WeaponModes(0)=(ModeName=" ")
		WeaponModes(1)=(ModeName="KILL!",ModeID="WM_FullAuto")
		WeaponModes(2)=(bUnavailable=True)
		InitialWeaponMode=0
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
	End Object
	Layouts(0)=WeaponParams'ClassicParams'
}
