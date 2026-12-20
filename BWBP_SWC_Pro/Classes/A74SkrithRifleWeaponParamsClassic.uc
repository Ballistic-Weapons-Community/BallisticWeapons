// Ported from BW 2.5 by port25.py () gen=5276af8b2b86
class A74SkrithRifleWeaponParamsClassic extends BallisticWeaponParams;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
#exec OBJ LOAD FILE=BW_Core_WeaponTex.utx
// Classic values: the BW 2.5 add-on's own numbers (port25.py), used in every game style for now.

defaultproperties
{
	Begin Object Class=ProjectileEffectParams Name=ClassicPrimaryEffectParams
		ProjectileClass=Class'BWBP_SWC_Pro.A74Projectile'
		SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
		Speed=6000.000000
		MaxSpeed=12000.000000
		AccelSpeed=80000.000000
		DamageRadius=32.000000
		MomentumTransfer=100.000000
		Damage=30
		HeadMult=1.67
		LimbMult=0.65
		bLimitMomentumZ=False
		RadiusFallOffType=RFO_Linear
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BWBP_SWC_Pro.A74FlashEmitter'
		FlashScaleFactor=1.000000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=20.000000
		Chaos=-1.000000
		Inaccuracy=(X=2,Y=2)
		SplashDamage=false
		RecommendSplashDamage=false
		BotRefireRate=0.95
		WarnTargetPct=0.200000
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.300000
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
		FireEffectParams(0)=ProjectileEffectParams'ClassicPrimaryEffectParams'
	End Object

	Begin Object Class=InstantEffectParams Name=ClassicSecondaryEffectParams
		TraceRange=(Min=160.000000,Max=160.000000)
		WaterTraceRange=160
		RangeAtten=1.000000
		Damage=90
		HeadMult=1.56
		LimbMult=0.78
		DamageType=Class'BWBP_SWC_Pro.DTA74Stab'
		DamageTypeHead=Class'BWBP_SWC_Pro.DTA74StabHead'
		DamageTypeArm=Class'BWBP_SWC_Pro.DTA74Stab'
		PDamageFactor=0.600000
		WallPDamageFactor=0.400000
		MomentumTransfer=100
		HookStopFactor=1.700000
		HookPullForce=100.000000
		UseRunningDamage=True
		RunningSpeedThreshold=1000.000000
		SpreadMode=FSM_Rectangle
		FlashScaleFactor=1.000000
		FireSound=(Sound=SoundGroup'BW_Core_WeaponSound.EKS43.EKS-Slash',Radius=32.000000,bAtten=True)
		Chaos=-1.000000
		SplashDamage=false
		RecommendSplashDamage=false
		BotRefireRate=0.700000
		WarnTargetPct=0.050000
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		FireInterval=0.300000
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
		FireEffectParams(0)=InstantEffectParams'ClassicSecondaryEffectParams'
	End Object

	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.010000),(InVal=0.200000,OutVal=0.200000),(InVal=0.300000,OutVal=0.270000),(InVal=0.600000,OutVal=-0.250000),(InVal=0.700000,OutVal=-0.250000),(InVal=1.000000,OutVal=0.100000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.180000),(InVal=0.200000,OutVal=0.300000),(InVal=0.300000,OutVal=0.170000),(InVal=0.600000,OutVal=-0.150000),(InVal=0.700000,OutVal=0.100000),(InVal=1.000000,OutVal=0.500000)))
		XRandFactor=0.200000
		YRandFactor=0.200000
		MaxRecoil=1024.000000
		DeclineTime=1.000000
		DeclineDelay=0.300000
		ViewBindFactor=0.200000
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
		ViewBindFactor=0.800000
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
		PlayerSpeedFactor=0.825000
		PlayerJumpFactor=1.000000
		SightingTime=0.350000
		SightOffset=(X=-12.000000,Z=14.300000)
		SightPivot=(Pitch=768)
		MagAmmo=25
		CockAnimRate=1.000000
		ReloadAnimRate=1.000000
		ViewOffset=(X=-4.000000,Y=10.000000,Z=-10.000000)
		SightDisplayFOV=40
		ZoomType=ZT_Logarithmic
		MinZoom=2
		MaxZoom=57.29
		ScopeViewTex=Texture'BW_Core_WeaponTex.SRS900.SRS900ScopeView'
		WeaponModes(0)=(ModeName="Semi-Auto",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(1)=(Value=4.000000)
		WeaponModes(2)=(ModeName="Full Auto",ModeID="WM_FullAuto")
		InitialWeaponMode=2
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
	End Object
	Layouts(0)=WeaponParams'ClassicParams'
}
