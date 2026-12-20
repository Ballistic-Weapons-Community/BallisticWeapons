// Ported from BW 2.5 by port25.py () gen=f5b94c083ba0
class A40SkrithPistolWeaponParamsClassic extends BallisticWeaponParams;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
// Classic values: the BW 2.5 add-on's own numbers (port25.py), used in every game style for now.

defaultproperties
{
	Begin Object Class=ProjectileEffectParams Name=ClassicPrimaryEffectParams
		ProjectileClass=Class'BWBP_SWC_Pro.A40Projectile'
		SpawnOffset=(X=10.000000,Y=10.000000,Z=-7.000000)
		Speed=50.000000
		MaxSpeed=3000.000000
		AccelSpeed=60000.000000
		DamageRadius=64.000000
		MomentumTransfer=100.000000
		Damage=20
		HeadMult=2
		LimbMult=0.47
		bLimitMomentumZ=False
		RadiusFallOffType=RFO_Linear
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.A42FlashEmitter'
		FlashScaleFactor=1.000000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73Fire',Slot=SLOT_Interact,bNoOverride=False)
		Recoil=24.000000
		Chaos=-1.000000
		Inaccuracy=(X=8,Y=4)
		SplashDamage=false
		RecommendSplashDamage=false
		BotRefireRate=0.95
		WarnTargetPct=0.300000
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.100000
		AmmoPerFire=5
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
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.000000),(InVal=0.200000,OutVal=-0.100000),(InVal=0.400000,OutVal=0.500000),(InVal=0.600000,OutVal=-0.500000),(InVal=0.700000),(InVal=1.000000,OutVal=0.100000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.100000),(InVal=0.200000,OutVal=0.200000),(InVal=0.400000,OutVal=0.300000),(InVal=0.600000,OutVal=-0.200000),(InVal=0.700000,OutVal=0.200000),(InVal=1.000000,OutVal=0.300000)))
		XRandFactor=0.200000
		YRandFactor=0.200000
		MaxRecoil=512.000000
		DeclineTime=1.000000
		DeclineDelay=0.100000
		ViewBindFactor=0.100000
		PitchFactor=1.000000
		YawFactor=1.000000
		CrouchMultiplier=0.700000
		HipMultiplier=1.000000
		bViewDecline=True
	End Object

	Begin Object Class=AimParams Name=ClassicAimParams
		AimSpread=(Min=64,Max=2048)
		AimAdjustTime=0.500000
		CrouchMultiplier=0.700000
		ADSMultiplier=0.700000
		ViewBindFactor=0.050000
		SprintChaos=0.400000
		JumpChaos=0.200000
		JumpOffset=(Pitch=2000)
		FallingChaos=0.400000
		AimDamageThreshold=100
		ChaosDeclineTime=1.000000
		ChaosSpeedThreshold=1300
		ChaosTurnThreshold=180000
	End Object

	Begin Object Class=WeaponParams Name=ClassicParams
		InventorySize=3
		PlayerSpeedFactor=1.100000
		PlayerJumpFactor=1.000000
		SightingTime=0.350000
		SightOffset=(X=-24.000000,Y=-3.100000,Z=15.000000)
		SightPivot=(Pitch=1024,Roll=-768)
		MagAmmo=300
		CockAnimRate=1.000000
		ReloadAnimRate=1.000000
		ViewOffset=(X=8.000000,Y=10.000000,Z=-10.000000)
		SightDisplayFOV=40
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
