// Ported from BW 2.5 by port25.py () gen=caae7d5feae1
class Fifty6MachinePistolWeaponParamsClassic extends BallisticWeaponParams;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
// Classic values: the BW 2.5 add-on's own numbers (port25.py), used in every game style for now.

defaultproperties
{
	Begin Object Class=InstantEffectParams Name=ClassicPrimaryEffectParams
		TraceRange=(Min=5000.000000,Max=5000.000000)
		WaterTraceRange=2000
		RangeAtten=0.600000
		Damage=17
		HeadMult=3.38
		LimbMult=0.44
		DamageType=Class'BWBP_SWC_Pro.DTFifty6SMG'
		DamageTypeHead=Class'BWBP_SWC_Pro.DTFifty6SMGHead'
		DamageTypeArm=Class'BWBP_SWC_Pro.DTFifty6SMG'
		PenetrationEnergy=16.000000
		PenetrateForce=135
		bPenetrate=True
		PDamageFactor=0.600000
		WallPDamageFactor=0.400000
		MomentumTransfer=5000
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.Fifty9FlashEmitter'
		FlashScaleFactor=0.600000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.UZI.UZI-Fire',Volume=0.900000)
		Recoil=42.000000
		Chaos=-1.000000
		Inaccuracy=(X=20,Y=20)
		SplashDamage=false
		RecommendSplashDamage=false
		BotRefireRate=0.95
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.100000
		AmmoPerFire=1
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
		FireEffectParams(0)=InstantEffectParams'ClassicPrimaryEffectParams'
	End Object

	Begin Object Class=InstantEffectParams Name=ClassicSecondaryEffectParams
		TraceRange=(Min=5000.000000,Max=5000.000000)
		WaterTraceRange=2000
		RangeAtten=0.600000
		Damage=17
		HeadMult=3.38
		LimbMult=0.44
		DamageType=Class'BWBP_SWC_Pro.DTFifty6SMG'
		DamageTypeHead=Class'BWBP_SWC_Pro.DTFifty6SMGHead'
		DamageTypeArm=Class'BWBP_SWC_Pro.DTFifty6SMG'
		PenetrationEnergy=16.000000
		PenetrateForce=135
		bPenetrate=True
		PDamageFactor=0.600000
		WallPDamageFactor=0.400000
		MomentumTransfer=5000
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.Fifty9FlashEmitter'
		FlashScaleFactor=0.600000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.UZI.UZI-Fire',Volume=0.900000)
		Recoil=128.000000
		Chaos=-1.000000
		Inaccuracy=(X=64,Y=64)
		SplashDamage=false
		RecommendSplashDamage=false
		BotRefireRate=0.95
	End Object

	Begin Object Class=FireParams Name=ClassicSecondaryFireParams
		FireInterval=0.045000
		AmmoPerFire=1
		PreFireTime=0.0
		PreFireAnim="PreAltFire"
		FireAnim="AltFire"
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
		SightOffset=(X=-10.000000,Y=-0.800000,Z=13.100000)
		SightPivot=(Pitch=900,Roll=-800)
		MagAmmo=45
		CockAnimRate=1.000000
		ReloadAnimRate=1.000000
		ViewOffset=(X=14.000000,Y=8.000000,Z=-10.000000)
		SightDisplayFOV=40
		bNeedCock=True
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
