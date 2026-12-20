// Ported from BW 2.5 by port25.py () gen=364990fd8ac7
class SSCSoundBlasterWeaponParamsClassic extends BallisticWeaponParams;

#exec OBJ LOAD FILE=WeaponSounds.uax
#exec OBJ LOAD FILE=BWBP_SkrithWar_Sounds.uax
// Classic values: the BW 2.5 add-on's own numbers (port25.py), used in every game style for now.

defaultproperties
{
	Begin Object Class=InstantEffectParams Name=ClassicPrimaryEffectParams
		TraceRange=(Min=2000.000000,Max=3000.000000)
		WaterTraceRange=3000
		RangeAtten=1.000000
		Damage=11
		HeadMult=6.82
		LimbMult=0.91
		DamageType=Class'BWBP_SWC_Pro.DTSSCShockWave'
		DamageTypeHead=Class'BWBP_SWC_Pro.DTSSCBowelDisruptorHead'
		DamageTypeArm=Class'BWBP_SWC_Pro.DTSSCShockWave'
		PDamageFactor=0.600000
		WallPDamageFactor=0.400000
		MomentumTransfer=80000
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BWBP_SWC_Pro.SSCSecMuzzleFlash'
		FlashScaleFactor=1.000000
		FireSound=(Sound=Sound'WeaponSounds.BaseFiringSounds.BShieldGunFire')
		Recoil=20.000000
		Chaos=-1.000000
		SplashDamage=false
		RecommendSplashDamage=false
		BotRefireRate=0.990000
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=1.100000
		AmmoPerFire=10
		PreFireTime=0.0
		PreFireAnim=PreFire
		FireAnim="Fire2"
		FireLoopAnim=FireLoop
		FireEndAnim=FireEnd
		PreFireAnimRate=1.0
		FireAnimRate=1.0
		FireLoopAnimRate=1.0
		FireEndAnimRate=1.0
		BurstFireRateFactor=1.00
		FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams'
	End Object

	Begin Object Class=InstantEffectParams Name=ClassicSecondaryEffectParams
		TraceRange=(Min=2000.000000,Max=3000.000000)
		WaterTraceRange=3000
		RangeAtten=1.000000
		Damage=53
		HeadMult=7.08
		LimbMult=0.28
		DamageType=Class'BWBP_SWC_Pro.DTSSCBowelDisruptor'
		DamageTypeHead=Class'BWBP_SWC_Pro.DTSSCBowelDisruptorHead'
		DamageTypeArm=Class'BWBP_SWC_Pro.DTSSCBowelDisruptor'
		PDamageFactor=0.600000
		WallPDamageFactor=0.400000
		MomentumTransfer=80000
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BWBP_SWC_Pro.SSCSecMuzzleFlash'
		FlashScaleFactor=1.000000
		FireSound=(Sound=Sound'BWBP_SkrithWar_Sounds.SSCBowelDisruptor.MegaDrop',Volume=5.000000)
		Recoil=96.000000
		Chaos=-1.000000
		PushbackForce=1600.000000
		Inaccuracy=(X=2,Y=2)
		SplashDamage=false
		RecommendSplashDamage=false
		BotRefireRate=1.000000
		WarnTargetPct=0.200000
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		FireInterval=1.000000
		AmmoPerFire=50
		PreFireTime=0.0
		PreFireAnim=PreFire
		FireAnim="Fire2"
		FireLoopAnim=FireLoop
		FireEndAnim=
		PreFireAnimRate=1.0
		FireAnimRate=1.0
		FireLoopAnimRate=1.0
		FireEndAnimRate=1.0
		BurstFireRateFactor=1.00
		FireEffectParams(0)=InstantEffectParams'ClassicSecondaryEffectParams'
	End Object

	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		XCurve=(Points=(,(InVal=1.000000,OutVal=1.000000)))
		YCurve=(Points=(,(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.200000
		YRandFactor=0.200000
		MaxRecoil=1024.000000
		DeclineTime=1.000000
		DeclineDelay=0.300000
		ViewBindFactor=0.250000
		PitchFactor=1.000000
		YawFactor=0.000000
		CrouchMultiplier=0.700000
		HipMultiplier=1.000000
		bViewDecline=True
	End Object

	Begin Object Class=AimParams Name=ClassicAimParams
		AimSpread=(Min=32,Max=2048)
		AimAdjustTime=0.700000
		CrouchMultiplier=0.700000
		ADSMultiplier=0.700000
		ViewBindFactor=0.250000
		SprintChaos=0.400000
		SprintOffset=(Pitch=-500,Yaw=-1024)
		JumpChaos=0.400000
		JumpOffset=(Pitch=-5000,Yaw=-1000)
		FallingChaos=0.400000
		AimDamageThreshold=100
		ChaosDeclineTime=2.000000
		ChaosSpeedThreshold=600
		ChaosTurnThreshold=131072
	End Object

	Begin Object Class=WeaponParams Name=ClassicParams
		InventorySize=11
		PlayerSpeedFactor=0.900000
		PlayerJumpFactor=0.900000
		SightingTime=0.350000
		SightOffset=(X=-12.000000,Z=16.299999)
		SightPivot=(Pitch=768)
		MagAmmo=200
		CockAnimRate=1.000000
		ReloadAnimRate=1.000000
		ViewOffset=(X=-4.000000,Y=10.000000,Z=-10.000000)
		SightDisplayFOV=40
		WeaponModes(0)=(ModeName="Full Auto",ModeID="WM_FullAuto")
		WeaponModes(1)=(bUnavailable=True,Value=4.000000)
		WeaponModes(2)=(bUnavailable=True)
		InitialWeaponMode=0
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
	End Object
	Layouts(0)=WeaponParams'ClassicParams'
}
