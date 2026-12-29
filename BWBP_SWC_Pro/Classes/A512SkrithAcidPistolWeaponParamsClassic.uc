// Ported from BW 2.5 by port25.py () gen=0bc617a5a99a
class A512SkrithAcidPistolWeaponParamsClassic extends BallisticWeaponParams;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
// Classic values: the BW 2.5 add-on's own numbers (port25.py), used in every game style for now.

defaultproperties
{
	Begin Object Class=ProjectileEffectParams Name=ClassicPrimaryEffectParams
		ProjectileClass=Class'BWBP_SWC_Pro.A512Projectile'
		Speed=6000.000000
		MaxSpeed=6000.000000
		DamageRadius=56.000000
		MomentumTransfer=100.000000
		Damage=17
		HeadMult=1.76
		LimbMult=0.44
		bLimitMomentumZ=False
		RadiusFallOffType=RFO_Linear
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.A500FlashEmitter'
		FlashScaleFactor=0.600000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.Reptile.Rep_AltImpact',Slot=SLOT_Interact,bNoOverride=False)
		Recoil=64.000000
		Chaos=-1.000000
		Inaccuracy=(X=32,Y=32)
		SplashDamage=false
		RecommendSplashDamage=false
		BotRefireRate=0.95
		WarnTargetPct=0.500000
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.100000
		AmmoPerFire=5
		PreFireTime=0.0
		PreFireAnim=PreFire
		FireAnim=Fire
		FireLoopAnim=FireLoop
		FireEndAnim=FireEnd
		PreFireAnimRate=1.0
		FireAnimRate=1.0
		FireLoopAnimRate=1.0
		FireEndAnimRate=1.0
		BurstFireRateFactor=1.00
		FireEffectParams(0)=ProjectileEffectParams'ClassicPrimaryEffectParams'
	End Object

	Begin Object Class=MeleeEffectParams Name=ClassicSecondaryEffectParams
		TraceRange=(Min=96.000000,Max=96.000000)
		WaterTraceRange=96
		RangeAtten=1.000000
		Damage=15
		HeadMult=2.67
		LimbMult=0.5
		DamageType=Class'BWBP_SWC_Pro.DTA512Stab'
		DamageTypeHead=Class'BWBP_SWC_Pro.DTA512StabHead'
		DamageTypeArm=Class'BWBP_SWC_Pro.DTA512StabLimb'
		PDamageFactor=0.500000
		WallPDamageFactor=0.400000
		HookStopFactor=1.700000
		HookPullForce=100.000000
		UseRunningDamage=True
		RunningSpeedThreshold=1000.000000
		SpreadMode=FSM_Rectangle
		FlashScaleFactor=1.000000
		FireSound=(Sound=SoundGroup'BW_Core_WeaponSound.UZI.Melee',Radius=32.000000,bAtten=True)
		Chaos=-1.000000
		SplashDamage=false
		RecommendSplashDamage=false
		BotRefireRate=0.800000
		WarnTargetPct=0.100000
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		FireInterval=0.5
		AmmoPerFire=0
		PreFireTime=0.0
		PreFireAnim=PreFire
		FireAnim="Melee1"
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
		XCurve=(Points=(,(InVal=0.200000,OutVal=0.100000),(InVal=0.400000),(InVal=0.600000,OutVal=0.200000),(InVal=0.800000,OutVal=0.400000),(InVal=1.000000,OutVal=0.200000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.200000),(InVal=0.200000,OutVal=0.500000),(InVal=0.400000,OutVal=0.650000),(InVal=0.600000,OutVal=0.800000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.400000
		YRandFactor=0.400000
		MaxRecoil=8192.000000
		DeclineTime=0.800000
		DeclineDelay=0.300000
		ViewBindFactor=0.200000
		PitchFactor=1.000000
		YawFactor=1.000000
		CrouchMultiplier=0.800000
		HipMultiplier=1.000000
		bViewDecline=True
	End Object

	Begin Object Class=AimParams Name=ClassicAimParams
		AimSpread=(Min=192,Max=1536)
		AimAdjustTime=0.450000
		CrouchMultiplier=0.800000
		ADSMultiplier=0.700000
		ViewBindFactor=0.050000
		SprintChaos=0.400000
		JumpChaos=0.200000
		JumpOffset=(Pitch=1000,Yaw=-500)
		FallingChaos=0.400000
		AimDamageThreshold=100
		ChaosDeclineTime=0.600000
		ChaosSpeedThreshold=1200
		ChaosTurnThreshold=160000
	End Object

	Begin Object Class=WeaponParams Name=ClassicParams
		InventorySize=3
		PlayerSpeedFactor=1.100000
		PlayerJumpFactor=1.000000
		SightingTime=0.350000
		SightOffset=(X=-24.000000,Y=-1.000000,Z=15.500000)
		SightPivot=(Pitch=900,Roll=-800)
		MagAmmo=300
		CockAnimRate=1.000000
		ReloadAnimRate=1.000000
		ViewOffset=(X=14.000000,Y=8.000000,Z=-10.000000)
		SightDisplayFOV=40
		WeaponModes(0)=(ModeName="Semi-Auto",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(1)=(ModeName="Burst")
		WeaponModes(2)=(ModeName="Full Auto",ModeID="WM_FullAuto")
		InitialWeaponMode=2
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
	End Object
	Layouts(0)=WeaponParams'ClassicParams'
}
