// Ported from BW 2.5 by port25.py () gen=e6a72164639f
class R78NSRifleWeaponParamsClassic extends BallisticWeaponParams;

#exec OBJ LOAD FILE=BWBP_SKBP10_Sounds.uax
// Classic values: the BW 2.5 add-on's own numbers (port25.py), used in every game style for now.

defaultproperties
{
	Begin Object Class=InstantEffectParams Name=ClassicPrimaryEffectParams
		TraceRange=(Min=12500.000000,Max=12500.000000)
		WaterTraceRange=10000
		RangeAtten=1.000000
		Damage=100
		HeadMult=1.5
		LimbMult=0.38
		DamageType=Class'BWBP_SKC_Pro.DTR98Rifle'
		DamageTypeHead=Class'BWBP_SKC_Pro.DTR98RifleHead'
		DamageTypeArm=Class'BWBP_SKC_Pro.DTR98Rifle'
		PenetrationEnergy=40.000000
		PenetrateForce=125
		bPenetrate=True
		PDamageFactor=0.600000
		WallPDamageFactor=0.400000
		MomentumTransfer=25000
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.R78FlashEmitter'
		FlashScaleFactor=1.000000
		FireSound=(Sound=Sound'BWBP_SKBP10_Sounds.R78NS.R78NS-Fire')
		Recoil=2048.000000
		Chaos=1.250000
		Inaccuracy=(X=2,Y=4)
		SplashDamage=false
		RecommendSplashDamage=false
		BotRefireRate=0.200000
		WarnTargetPct=0.050000
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.300000
		AmmoPerFire=1
		PreFireTime=0.0
		bCockAfterFire=True
		PreFireAnim=PreFire
		FireAnim=Fire
		FireLoopAnim=FireLoop
		FireEndAnim=
		PreFireAnimRate=1.0
		FireAnimRate=1.500000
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
		XCurve=(Points=(,(InVal=1.000000,OutVal=1.000000)))
		YCurve=(Points=(,(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.200000
		YRandFactor=0.250000
		MaxRecoil=2048.000000
		DeclineTime=1.000000
		DeclineDelay=0.300000
		ViewBindFactor=0.500000
		PitchFactor=1.000000
		YawFactor=0.100000
		CrouchMultiplier=0.300000
		HipMultiplier=1.000000
		bViewDecline=True
	End Object

	Begin Object Class=AimParams Name=ClassicAimParams
		AimSpread=(Min=512,Max=1024)
		AimAdjustTime=0.400000
		CrouchMultiplier=0.300000
		ADSMultiplier=0.200000
		ViewBindFactor=0.350000
		SprintChaos=0.400000
		SprintOffset=(Pitch=-1000,Yaw=-2048)
		JumpChaos=0.200000
		JumpOffset=(Pitch=-5000,Yaw=-1000)
		FallingChaos=0.100000
		AimDamageThreshold=100
		ChaosDeclineTime=0.850000
		ChaosSpeedThreshold=800
		ChaosTurnThreshold=131072
	End Object

	Begin Object Class=WeaponParams Name=ClassicParams
		InventorySize=7
		PlayerJumpFactor=1.000000
		SightingTime=0.350000
		SightOffset=(X=10.000000,Y=-1.180000,Z=11.950000)
		SightPivot=(Pitch=-32,Roll=-1024)
		MagAmmo=5
		CockAnimRate=1.000000
		ReloadAnimRate=1.000000
		ViewOffset=(X=8.000000,Y=4.000000,Z=-10.000000)
		SightDisplayFOV=30
		bNeedCock=True
		WeaponModes(0)=(ModeName="Single Fire")
		WeaponModes(1)=(bUnavailable=True)
		WeaponModes(2)=(bUnavailable=True)
		InitialWeaponMode=0
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
	End Object
	Layouts(0)=WeaponParams'ClassicParams'
}
