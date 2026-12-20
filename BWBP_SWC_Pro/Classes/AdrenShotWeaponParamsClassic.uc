// Ported from BW 2.5 by port25.py () gen=ff7f2b181ff3
class AdrenShotWeaponParamsClassic extends BallisticWeaponParams;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
// Classic values: the BW 2.5 add-on's own numbers (port25.py), used in every game style for now.

defaultproperties
{
	Begin Object Class=MeleeEffectParams Name=ClassicPrimaryEffectParams
		TraceRange=(Min=128.000000,Max=128.000000)
		WaterTraceRange=128
		RangeAtten=1.000000
		Damage=2
		HeadMult=5
		LimbMult=0.75
		DamageType=Class'BWBP_SWC_Pro.DTAdrenShot'
		DamageTypeHead=Class'BWBP_SWC_Pro.DTAdrenShotHead'
		DamageTypeArm=Class'BWBP_SWC_Pro.DTAdrenShotLimb'
		PDamageFactor=0.500000
		WallPDamageFactor=0.400000
		UseRunningDamage=True
		RunningSpeedThreshold=1000.000000
		SpreadMode=FSM_Rectangle
		FlashScaleFactor=1.000000
		FireSound=(Sound=SoundGroup'BW_Core_WeaponSound.Knife.KnifeSlash',Radius=32.000000,bAtten=True)
		Chaos=-1.000000
		SplashDamage=false
		RecommendSplashDamage=false
		BotRefireRate=0.95
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.450000
		AmmoPerFire=0
		PreFireTime=0.0
		PreFireAnim="PrepStab"
		FireAnim="Stab"
		FireLoopAnim=FireLoop
		FireEndAnim=FireEnd
		PreFireAnimRate=1.0
		FireAnimRate=1.0
		FireLoopAnimRate=1.0
		FireEndAnimRate=1.0
		BurstFireRateFactor=1.00
		FireEffectParams(0)=MeleeEffectParams'ClassicPrimaryEffectParams'
	End Object

	Begin Object Class=MeleeEffectParams Name=ClassicSecondaryEffectParams
		TraceRange=(Min=128.000000,Max=128.000000)
		WaterTraceRange=128
		RangeAtten=1.000000
		Damage=0
		PDamageFactor=0.500000
		WallPDamageFactor=0.400000
		UseRunningDamage=True
		RunningSpeedThreshold=1000.000000
		SpreadMode=FSM_Rectangle
		FlashScaleFactor=1.000000
		FireSound=(Volume=1.000000,Radius=255.000000,Pitch=1.000000,bNoOverride=True)
		Chaos=-1.000000
		SplashDamage=false
		RecommendSplashDamage=false
		BotRefireRate=0.95
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		FireInterval=1.850000
		AmmoPerFire=0
		PreFireTime=0.0
		PreFireAnim=PreFire
		FireAnim="StabSelf"
		FireLoopAnim=FireLoop
		FireEndAnim=FireEnd
		PreFireAnimRate=1.0
		FireAnimRate=1.0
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
		InventorySize=7
		PlayerSpeedFactor=1.100000
		PlayerJumpFactor=1.000000
		SightingTime=0.350000
		SightOffset=(Z=2.500000)
		MagAmmo=1
		CockAnimRate=1.000000
		ReloadAnimRate=1.000000
		ViewOffset=(X=25.500000,Y=6.000000,Z=-10.500000)
		SightDisplayFOV=30
		WeaponModes(0)=(ModeName="Speed Combo",bUnavailable=False)
		WeaponModes(1)=(ModeName="Booster Combo",bUnavailable=False)
		WeaponModes(2)=(ModeName="Invisible Combo",bUnavailable=False)
		WeaponModes(3)=(ModeName="Berserk Combo",ModeID="WM_FullAuto")
		WeaponModes(4)=(ModeName="Pint-sized Combo",bUnavailable=True,ModeID="WM_FullAuto")
		WeaponModes(5)=(ModeName="Camouflage Combo",bUnavailable=True,ModeID="WM_FullAuto")
		InitialWeaponMode=0
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
	End Object
	Layouts(0)=WeaponParams'ClassicParams'
}
