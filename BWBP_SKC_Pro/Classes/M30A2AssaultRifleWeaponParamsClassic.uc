// Ported from BW 2.5 by port25.py () gen=e22846870df2
class M30A2AssaultRifleWeaponParamsClassic extends BallisticWeaponParams;

#exec OBJ LOAD FILE=BWBP_SKBP10_Sounds.uax
#exec OBJ LOAD FILE=BWBP_SKBP10_Tex.utx
// Classic values: the BW 2.5 add-on's own numbers (port25.py), used in every game style for now.

defaultproperties
{
	Begin Object Class=InstantEffectParams Name=ClassicPrimaryEffectParams
		TraceRange=(Min=12000.000000,Max=15000.000000)
		WaterTraceRange=12000
		RangeAtten=1.000000
		Damage=35
		HeadMult=2.71
		LimbMult=0.57
		DamageType=Class'BWBP_SKC_Pro.DTM30A1Assault'
		DamageTypeHead=Class'BWBP_SKC_Pro.DTM30A1AssaultHead'
		DamageTypeArm=Class'BWBP_SKC_Pro.DTM30A1AssaultLimb'
		PenetrationEnergy=48.000000
		PenetrateForce=150
		bPenetrate=True
		PDamageFactor=0.600000
		WallPDamageFactor=0.400000
		MomentumTransfer=20000
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.M50FlashEmitter'
		FlashScaleFactor=0.800000
		FireSound=(Sound=Sound'BWBP_SKBP10_Sounds.M50A2.M32A2-Fire',Volume=1.100000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=350.000000
		Chaos=-1.000000
		Inaccuracy=(X=2,Y=2)
		SplashDamage=false
		RecommendSplashDamage=false
		BotRefireRate=2.000000
		WarnTargetPct=0.200000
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

	Begin Object Class=InstantEffectParams Name=ClassicSecondaryEffectParams
		TraceRange=(Min=15000.000000,Max=20000.000000)
		WaterTraceRange=18000
		RangeAtten=0.900000
		Damage=80
		HeadMult=1.69
		LimbMult=0.5
		DamageType=Class'BWBP_SKC_Pro.DTM30A1AssaultPwr'
		DamageTypeHead=Class'BWBP_SKC_Pro.DTM30A1AssaultHeadPwr'
		DamageTypeArm=Class'BWBP_SKC_Pro.DTM30A1AssaultLimbPwr'
		PenetrationEnergy=64.000000
		PenetrateForce=600
		bPenetrate=True
		PDamageFactor=0.800000
		WallPDamageFactor=0.800000
		MomentumTransfer=27500
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.M806FlashEmitter'
		FlashScaleFactor=1.600000
		FireSound=(Sound=Sound'BWBP_SKBP10_Sounds.M50A2.M50A2-SilenceFire',Volume=6.700000)
		Recoil=2048.000000
		Chaos=-1.000000
		Inaccuracy=(X=1,Y=1)
		SplashDamage=false
		RecommendSplashDamage=false
		BotRefireRate=0.900000
		WarnTargetPct=0.100000
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		FireInterval=1.500000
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
		FireEffectParams(0)=InstantEffectParams'ClassicSecondaryEffectParams'
	End Object

	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		XCurve=(Points=(,(InVal=0.200000,OutVal=0.100000),(InVal=0.400000,OutVal=0.300000),(InVal=0.800000,OutVal=-0.400000),(InVal=1.000000,OutVal=-0.200000)))
		YCurve=(Points=(,(InVal=0.200000,OutVal=0.100000),(InVal=0.400000,OutVal=0.650000),(InVal=0.600000,OutVal=0.800000),(InVal=0.800000,OutVal=0.900000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.300000
		YRandFactor=0.200000
		MaxRecoil=2048.000000
		DeclineTime=2.000000
		DeclineDelay=0.300000
		ViewBindFactor=0.600000
		PitchFactor=1.000000
		YawFactor=0.400000
		CrouchMultiplier=0.300000
		HipMultiplier=1.000000
		bViewDecline=True
	End Object

	Begin Object Class=AimParams Name=ClassicAimParams
		AimSpread=(Min=16,Max=2560)
		AimAdjustTime=0.500000
		CrouchMultiplier=0.300000
		ADSMultiplier=0.700000
		ViewBindFactor=0.200000
		SprintChaos=0.400000
		SprintOffset=(Pitch=-1000,Yaw=-2048)
		JumpChaos=0.400000
		JumpOffset=(Pitch=-5000,Yaw=-1000)
		FallingChaos=0.400000
		AimDamageThreshold=100
		ChaosDeclineTime=2.000000
		ChaosSpeedThreshold=500
		ChaosTurnThreshold=131072
	End Object

	Begin Object Class=WeaponParams Name=ClassicParams
		InventorySize=7
		PlayerJumpFactor=1.000000
		SightingTime=0.350000
		SightOffset=(X=-1.000000,Y=-1.000000,Z=11.600000)
		SightPivot=(Pitch=600,Roll=-1024)
		MagAmmo=21
		CockAnimRate=1.000000
		ReloadAnimRate=1.000000
		ViewOffset=(X=0.500000,Y=6.000000,Z=-8.200000)
		SightDisplayFOV=20
		bNeedCock=True
		ZoomType=ZT_Logarithmic
		MinZoom=2
		MaxZoom=3.73
		ScopeViewTex=Texture'BWBP_SKBP10_Tex.M30A2.M30A2-Scope'
		WeaponModes(0)=(ModeName="Semi-Automatic")
		WeaponModes(1)=(ModeName="Burst Fire",ModeID="WM_Burst",Value=3.000000)
		WeaponModes(2)=(ModeName="Automatic",bUnavailable=True)
		WeaponModes(3)=(ModeName="Suppression",bUnavailable=True,ModeID="WM_FullAuto")
		InitialWeaponMode=1
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
	End Object
	Layouts(0)=WeaponParams'ClassicParams'
}
