// Ported from BW 2.5 by port25.py () gen=23214f4c4ea8
class SARDAssaultRifleWeaponParamsClassic extends BallisticWeaponParams;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
// Classic values: the BW 2.5 add-on's own numbers (port25.py), used in every game style for now.

defaultproperties
{
	Begin Object Class=InstantEffectParams Name=ClassicPrimaryEffectParams
		TraceRange=(Min=12000.000000,Max=15000.000000)
		WaterTraceRange=12000
		RangeAtten=1.000000
		Damage=25
		HeadMult=3.3
		LimbMult=0.46
		DamageType=Class'BallisticProV55.DTM50Assault'
		DamageTypeHead=Class'BallisticProV55.DTM50AssaultHead'
		DamageTypeArm=Class'BallisticProV55.DTM50AssaultLimb'
		PenetrationEnergy=32.000000
		PenetrateForce=150
		bPenetrate=True
		PDamageFactor=0.600000
		WallPDamageFactor=0.400000
		MomentumTransfer=20000
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.XK2FlashEmitter'
		FlashScaleFactor=2.000000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.M50.M50Fire2',Volume=0.900000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=72.000000
		Chaos=-1.000000
		Inaccuracy=(X=2,Y=2)
		SplashDamage=false
		RecommendSplashDamage=false
		BotRefireRate=0.95
		WarnTargetPct=0.200000
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.100000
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
		TraceRange=(Min=0.000000,Max=0.000000)
		WaterTraceRange=0
		RangeAtten=1.000000
		Damage=0
		PDamageFactor=0.600000
		WallPDamageFactor=0.400000
		SpreadMode=FSM_Rectangle
		FlashScaleFactor=1.000000
		FireSound=(Volume=1.000000,Radius=255.000000,Pitch=1.000000,bNoOverride=True)
		Chaos=-1.000000
		SplashDamage=false
		RecommendSplashDamage=false
		BotRefireRate=0.300000
		WarnTargetPct=0.300000
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		FireInterval=0.100000
		AmmoPerFire=0
		PreFireTime=0.0
		PreFireAnim=
		FireAnim="Idle"
		FireLoopAnim=FireLoop
		FireEndAnim=FireEnd
		PreFireAnimRate=1.0
		FireAnimRate=1.0
		FireLoopAnimRate=1.0
		FireEndAnimRate=1.0
		BurstFireRateFactor=1.00
		FireEffectParams(0)=InstantEffectParams'ClassicSecondaryEffectParams'
	End Object

	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		XCurve=(Points=(,(InVal=0.050000,OutVal=0.050000),(InVal=0.100000,OutVal=0.060000),(InVal=0.150000,OutVal=-0.060000),(InVal=0.200000),(InVal=0.400000,OutVal=-0.200000),(InVal=0.600000,OutVal=0.300000),(InVal=0.800000,OutVal=-0.300000),(InVal=1.000000,OutVal=1.000000)))
		YCurve=(Points=(,(InVal=0.050000,OutVal=0.050000),(InVal=0.100000,OutVal=-0.050000),(InVal=0.150000),(InVal=0.200000,OutVal=0.300000),(InVal=0.400000,OutVal=0.500000),(InVal=0.600000,OutVal=0.600000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.250000
		YRandFactor=0.250000
		MaxRecoil=3840.000000
		DeclineTime=2.000000
		DeclineDelay=0.300000
		ViewBindFactor=0.200000
		PitchFactor=1.000000
		YawFactor=1.000000
		CrouchMultiplier=0.900000
		HipMultiplier=1.000000
		bViewDecline=True
	End Object

	Begin Object Class=AimParams Name=ClassicAimParams
		AimSpread=(Min=32,Max=2560)
		AimAdjustTime=0.400000
		CrouchMultiplier=0.900000
		ADSMultiplier=0.700000
		ViewBindFactor=0.050000
		SprintChaos=0.400000
		SprintOffset=(Pitch=-1000,Yaw=-2048)
		JumpChaos=0.300000
		JumpOffset=(Pitch=1000,Yaw=-500)
		FallingChaos=0.400000
		AimDamageThreshold=100
		ChaosDeclineTime=1.000000
		ChaosSpeedThreshold=1200
		ChaosTurnThreshold=170000
	End Object

	Begin Object Class=WeaponParams Name=ClassicParams
		InventorySize=7
		PlayerJumpFactor=1.000000
		SightingTime=0.350000
		SightOffset=(Z=15.600000)
		SightPivot=(Pitch=600)
		MagAmmo=40
		CockAnimRate=1.000000
		ReloadAnimRate=1.000000
		ViewOffset=(X=1.000000,Y=7.000000,Z=-8.000000)
		SightDisplayFOV=40
		bNeedCock=True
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
