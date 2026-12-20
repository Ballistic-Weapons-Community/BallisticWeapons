// Ported from BW 2.5 by port25.py () gen=3c3890a2f8c2
class MagniCannonWeaponParamsClassic extends BallisticWeaponParams;

#exec OBJ LOAD FILE=BWBP_Vehicles_Sound.uax
#exec OBJ LOAD FILE=BWBP_SkrithInv_Tex.utx
// Classic values: the BW 2.5 add-on's own numbers (port25.py), used in every game style for now.

defaultproperties
{
	Begin Object Class=ProjectileEffectParams Name=ClassicPrimaryEffectParams
		ProjectileClass=Class'BWBP_SWC_Pro.MagniShell'
		SpawnOffset=(X=100.000000,Y=8.000000,Z=-7.000000)
		Speed=5500.000000
		MaxSpeed=8000.000000
		DamageRadius=300.000000
		MomentumTransfer=6025.000000
		Damage=100
		bLimitMomentumZ=False
		RadiusFallOffType=RFO_Linear
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BWBP_SWC_Pro.MagniMuzzleFlash'
		FlashScaleFactor=1.000000
		FireSound=(Sound=Sound'BWBP_Vehicles_Sound.ThorTank.ThorTankCannon',Slot=SLOT_Interact,bNoOverride=False)
		Recoil=100000.000000
		Chaos=0.020000
		PushbackForce=1000.000000
		Inaccuracy=(X=1200,Y=20)
		SplashDamage=True
		RecommendSplashDamage=True
		BotRefireRate=0.95
		WarnTargetPct=0.200000
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.150000
		AmmoPerFire=2
		PreFireTime=0.0
		bCockAfterFire=True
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

	Begin Object Class=ProjectileEffectParams Name=ClassicSecondaryEffectParams
		ProjectileClass=Class'BWBP_SWC_Pro.MagniShell'
		SpawnOffset=(X=100.000000,Y=8.000000,Z=-7.000000)
		Speed=5500.000000
		MaxSpeed=8000.000000
		DamageRadius=300.000000
		MomentumTransfer=6025.000000
		Damage=100
		bLimitMomentumZ=False
		RadiusFallOffType=RFO_Linear
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BWBP_SWC_Pro.MagniMuzzleFlash'
		FlashScaleFactor=1.000000
		FireSound=(Sound=Sound'BWBP_Vehicles_Sound.ThorTank.ThorTankCannon',Slot=SLOT_Interact,bNoOverride=False)
		Recoil=50000.000000
		Chaos=0.020000
		Inaccuracy=(X=600,Y=0)
		SplashDamage=True
		RecommendSplashDamage=True
		BotRefireRate=0.95
		WarnTargetPct=0.200000
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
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
		FireEffectParams(0)=ProjectileEffectParams'ClassicSecondaryEffectParams'
	End Object

	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		XCurve=(Points=(,(InVal=0.200000,OutVal=-0.100000),(InVal=0.300000,OutVal=-0.200000),(InVal=1.000000,OutVal=-0.300000)))
		YCurve=(Points=(,(InVal=0.300000,OutVal=0.500000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.200000
		YRandFactor=0.200000
		MaxRecoil=1024.000000
		DeclineTime=0.900000
		DeclineDelay=0.300000
		ViewBindFactor=0.900000
		PitchFactor=1.000000
		YawFactor=0.000000
		CrouchMultiplier=0.700000
		HipMultiplier=1.000000
		bViewDecline=True
	End Object

	Begin Object Class=AimParams Name=ClassicAimParams
		AimSpread=(Min=32,Max=2048)
		AimAdjustTime=1.000000
		CrouchMultiplier=0.700000
		ADSMultiplier=0.700000
		ViewBindFactor=0.400000
		SprintChaos=0.400000
		SprintOffset=(Pitch=-1000,Yaw=-2048)
		JumpChaos=1.000000
		JumpOffset=(Pitch=2000,Yaw=-5000)
		FallingChaos=0.400000
		AimDamageThreshold=100
		ChaosDeclineTime=5.000000
		ChaosSpeedThreshold=500
		ChaosTurnThreshold=131072
	End Object

	Begin Object Class=WeaponParams Name=ClassicParams
		InventorySize=7
		PlayerSpeedFactor=0.750000
		PlayerJumpFactor=0.750000
		SightingTime=0.350000
		SightOffset=(X=-50.000000,Z=17.000000)
		SightPivot=(Pitch=512)
		MagAmmo=8
		CockAnimRate=1.000000
		ReloadAnimRate=1.000000
		ViewOffset=(X=20.000000,Y=10.000000,Z=-13.000000)
		SightDisplayFOV=30
		bNeedCock=True
		ZoomType=ZT_Logarithmic
		MinZoom=2
		MaxZoom=11.43
		ScopeViewTex=Texture'BWBP_SkrithInv_Tex.MiniThor.MiniThorScopeView'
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
