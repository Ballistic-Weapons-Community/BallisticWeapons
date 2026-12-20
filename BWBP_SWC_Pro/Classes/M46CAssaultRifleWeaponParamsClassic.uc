// Ported from BW 2.5 by port25.py () gen=7edec78b8f28
class M46CAssaultRifleWeaponParamsClassic extends BallisticWeaponParams;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
// Classic values: the BW 2.5 add-on's own numbers (port25.py), used in every game style for now.

defaultproperties
{
	Begin Object Class=InstantEffectParams Name=ClassicPrimaryEffectParams
		TraceRange=(Min=12000.000000,Max=15000.000000)
		WaterTraceRange=12000
		RangeAtten=1.000000
		Damage=30
		HeadMult=3.25
		LimbMult=0.6
		DamageType=Class'BWBP_SWC_Pro.DTM46CAssault'
		DamageTypeHead=Class'BWBP_SWC_Pro.DTM46CAssaultHead'
		DamageTypeArm=Class'BWBP_SWC_Pro.DTM46CAssault'
		PenetrationEnergy=32.000000
		PenetrateForce=150
		bPenetrate=True
		PDamageFactor=0.600000
		WallPDamageFactor=0.400000
		MomentumTransfer=8000
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.M50FlashEmitter'
		FlashScaleFactor=0.800000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.OA-AR.OA-AR_Fire1',Volume=1.750000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=75.000000
		Chaos=-1.000000
		Inaccuracy=(X=1,Y=1)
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
		FireLoopAnim=FireLoop
		FireEndAnim=
		PreFireAnimRate=1.0
		FireAnimRate=1.0
		FireLoopAnimRate=1.0
		FireEndAnimRate=1.0
		BurstFireRateFactor=1.00
		FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams'
	End Object

	Begin Object Class=ProjectileEffectParams Name=ClassicSecondaryEffectParams
		ProjectileClass=Class'BWBP_SWC_Pro.M46CGrenade'
		SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
		Speed=1500.000000
		MaxSpeed=0.000000
		DamageRadius=240.000000
		MomentumTransfer=75000.000000
		Damage=70
		bLimitMomentumZ=False
		RadiusFallOffType=RFO_Linear
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.M50M900FlashEmitter'
		FlashScaleFactor=1.000000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.OA-AR.OA-AR_FireGren',Volume=1.750000)
		Chaos=-1.000000
		SplashDamage=True
		RecommendSplashDamage=True
		BotRefireRate=0.300000
		WarnTargetPct=0.300000
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		FireInterval=2.500000
		AmmoPerFire=1
		PreFireTime=0.0
		PreFireAnim="GrenadePrepFire"
		FireAnim="GrenadeFire"
		FireLoopAnim=FireLoop
		FireEndAnim=FireEnd
		PreFireAnimRate=1.0
		FireAnimRate=1.0
		FireLoopAnimRate=1.0
		FireEndAnimRate=1.0
		BurstFireRateFactor=1.00
		FireEffectParams(0)=ProjectileEffectParams'ClassicSecondaryEffectParams'
	End Object

	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		XCurve=(Points=(,(InVal=0.200000,OutVal=0.000000),(InVal=0.400000,OutVal=-0.300000),(InVal=0.600000,OutVal=0.400000),(InVal=0.800000,OutVal=-0.500000),(InVal=1.000000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.150000),(InVal=0.250000,OutVal=0.500000),(InVal=0.300000,OutVal=0.700000),(InVal=0.600000,OutVal=0.800000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.200000
		YRandFactor=0.300000
		MaxRecoil=2048.000000
		DeclineTime=2.000000
		DeclineDelay=0.300000
		ViewBindFactor=0.600000
		PitchFactor=1.000000
		YawFactor=1.000000
		CrouchMultiplier=0.500000
		HipMultiplier=1.000000
		bViewDecline=True
	End Object

	Begin Object Class=AimParams Name=ClassicAimParams
		AimSpread=(Min=16,Max=2560)
		AimAdjustTime=0.500000
		CrouchMultiplier=0.500000
		ADSMultiplier=0.700000
		ViewBindFactor=0.400000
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
		SightOffset=(X=-8.000000,Z=18.000000)
		SightPivot=(Pitch=600,Roll=-1024)
		MagAmmo=25
		CockAnimRate=1.000000
		ReloadAnimRate=1.000000
		ViewOffset=(X=5.000000,Y=4.750000,Z=-8.000000)
		ViewPivot=(Pitch=384)
		SightDisplayFOV=80
		bNeedCock=True
		ZoomType=ZT_Fixed
		MaxZoom=1.19
		ScopeViewTex=None
		WeaponModes(0)=(ModeName="Semi-Auto",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(1)=(ModeName="Burst Fire",ModeID="WM_Burst",Value=3.000000)
		WeaponModes(2)=(ModeName="Full Auto",ModeID="WM_FullAuto")
		InitialWeaponMode=2
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
	End Object
	Layouts(0)=WeaponParams'ClassicParams'
}
