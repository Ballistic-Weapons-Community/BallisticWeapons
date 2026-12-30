class M50Stats extends BallisticGunStats;

static simulated function SetAttachmentParams(BallisticAttachment BWA)
{
	if (class'BallisticReplicationInfo'.static.IsTactical())
		BWA.ModeInfos[0].TracerChance = 0;
}

defaultproperties
{
	bModeRules=False

	Begin Object Class=InstantEffectParams Name=PrimaryShot
		TraceRange=(Min=12000,Max=15000)
		DecayRange=(Min=1575,Max=3675)
		PenetrationEnergy=32
		RangeAtten=0.67
		Damage=23
		DamageType=Class'BallisticProV55.DTM50Assault'
		DamageTypeHead=Class'BallisticProV55.DTM50AssaultHead'
		DamageTypeArm=Class'BallisticProV55.DTM50AssaultLimb'
		PenetrateForce=150
		bPenetrate=True
		MuzzleFlashClass=Class'BallisticProV55.M50FlashEmitter'
		FlashScaleFactor=1.25
		Recoil=150
		Chaos=0.02
		WarnTargetPct=0.2
		FireSound=(Sound=Sound'BW_Core_WeaponSound.M50.M50Fire2',Volume=0.9,Slot=SLOT_Interact,bNoOverride=False)
		Classic(0)="DecayRange=(Min=0,Max=0) RangeAtten=1 Damage=25"
		Classic(1)="MuzzleFlashClass=Class'BallisticProV55.M50FlashEmitter_C' FlashScaleFactor=0.8 Recoil=72"
		Classic(2)="Chaos=-1 WaterTraceRange=12000 HeadMult=3.5 LimbMult=0.45 PDamageFactor=0.6"
		Classic(3)="WallPDamageFactor=0.4 Inaccuracy=(X=2,Y=2)"
		Realism(0)="TraceRange=(Min=1500,Max=7500) DecayRange=(Min=0,Max=0) PenetrationEnergy=18 RangeAtten=1"
		Realism(1)="Damage=45 PenetrateForce=50 FlashScaleFactor=0.6 Recoil=600 Chaos=0.05"
		Realism(2)="FireSound=(Volume=1.1,Pitch=1.15) WaterTraceRange=5000 HeadMult=2.25 LimbMult=0.65"
		Realism(3)="PDamageFactor=0.6 WallPDamageFactor=0.4 Inaccuracy=(X=9,Y=9)"
		Tactical(0)="DecayRange=(Min=1838,Max=5250) Damage=34 Recoil=180 Chaos=0 HeadMult=3.25 Inaccuracy=(X=32,Y=32)"
	End Object

	Begin Object Class=FireParams Name=PrimaryFire
		FireInterval=0.0825
		FireEndAnim=
		FireAnim="AimedFire"
		AimedFireAnim="AimedFire"
		FireEffectParams(0)=InstantEffectParams'PrimaryShot'
		Classic(0)="FireInterval=0.1 FireAnim=Fire BurstFireRateFactor=1"
		Realism(0)="FireInterval=0.085714 FireAnim=Fire BurstFireRateFactor=1"
	End Object

	Begin Object Class=GrenadeEffectParams Name=SecondaryShot
		ProjectileClass=Class'BallisticProV55.M50Grenade'
		SpawnOffset=(X=35,Y=5,Z=-15)
		Speed=4200
		MaxSpeed=4200
		Damage=100
		ImpactDamage=125
		DamageRadius=1024
		MuzzleFlashClass=Class'BallisticProV55.M50M900FlashEmitter'
		BotRefireRate=0.3
		WarnTargetPct=0.5
		FireSound=(Sound=Sound'BW_Core_WeaponSound.M50.M50GrenFire')
		Classic(0)="SpawnOffset=(X=15,Y=10,Z=-9) Speed=4000 MaxSpeed=0 Damage=120 ImpactDamage=0 DamageRadius=240"
		Classic(1)="WarnTargetPct=0.3 HeadMult=1 LimbMult=1 RadiusFallOffType=RFO_Linear Chaos=-1 SplashDamage=True"
		Classic(2)="RecommendSplashDamage=True"
		Realism(0)="SpawnOffset=(X=15,Y=10,Z=-9) Speed=3600 MaxSpeed=0 Damage=200 ImpactDamage=1 DamageRadius=400"
		Realism(1)="BotRefireRate=1.25 WarnTargetPct=0.3 HeadMult=1 LimbMult=1 Recoil=400 Chaos=-1 SplashDamage=True"
		Realism(2)="RecommendSplashDamage=True MomentumTransfer=30000 Inaccuracy=(X=128,Y=128) bOverrideArming=true"
		Realism(3)="ArmingDelay=0.25 UnarmedDetonateOn=DT_Disarm ArmedDetonateOn=DT_Impact"
		Realism(4)="ArmedPlayerImpactType=PIT_Detonate"
		Tactical(0)="Speed=2700 MaxSpeed=2700 Damage=120 ImpactDamage=50 DamageRadius=768 bOverrideArming=True"
		Tactical(1)="DetonateDelay=3"
	End Object

	Begin Object Class=FireParams Name=SecondaryFire
		FireInterval=0.8
		PreFireTime=0.45
		PreFireAnim="GrenadePrepFire"
		FireAnim="GrenadeFire"
		FireEffectParams(0)=GrenadeEffectParams'SecondaryShot'
		Classic(0)="FireInterval=0.4 PreFireTime=0 BurstFireRateFactor=1"
		Realism(0)="FireInterval=0.4 PreFireTime=0 BurstFireRateFactor=1 PreFireAnimRate=1.5"
	End Object

	Begin Object Class=InstantEffectParams Name=PrimaryShot_S
		TraceRange=(Min=12000,Max=15000)
		DecayRange=(Min=1575,Max=3675)
		PenetrationEnergy=32
		RangeAtten=0.67
		Damage=23
		DamageType=Class'BallisticProV55.DTM50Assault'
		DamageTypeHead=Class'BallisticProV55.DTM50AssaultHead'
		DamageTypeArm=Class'BallisticProV55.DTM50AssaultLimb'
		PenetrateForce=150
		bPenetrate=True
		MuzzleFlashClass=Class'BallisticProV55.XK2SilencedFlash'
		FlashScaleFactor=1.25
		FireSound=(Sound=Sound'BW_Core_WeaponSound.M50.M50FireSil',Volume=1.1,Radius=192,batten=false)
		Recoil=120
		Chaos=0.06
		WarnTargetPct=0.2
		Classic(0)="DecayRange=(Min=0,Max=0) RangeAtten=1 Damage=25 FlashScaleFactor=0.8 Recoil=72 Chaos=-1"
		Classic(1)="WaterTraceRange=12000 HeadMult=3.5 LimbMult=0.45 PDamageFactor=0.6 WallPDamageFactor=0.4"
		Classic(2)="Inaccuracy=(X=2,Y=2)"
		Realism(0)="TraceRange=(Min=1500,Max=7500) DecayRange=(Min=0,Max=0) PenetrationEnergy=18 RangeAtten=1"
		Realism(1)="Damage=45 PenetrateForce=50 Recoil=475 Chaos=0.1 WaterTraceRange=5000 HeadMult=2.25"
		Realism(2)="LimbMult=0.65 PDamageFactor=0.6 WallPDamageFactor=0.4 Inaccuracy=(X=6,Y=6)"
		Tactical(0)="DecayRange=(Min=1838,Max=5250) Damage=34 Recoil=160 Chaos=0.02 HeadMult=3.25"
		Tactical(1)="Inaccuracy=(X=20,Y=20)"
	End Object

	Begin Object Class=FireParams Name=PrimaryFire_S
		FireInterval=0.0875
		FireEndAnim=
		FireAnim="Fire"
		AimedFireAnim="SightFire"
		FireEffectParams(0)=InstantEffectParams'PrimaryShot_S'
		Classic(0)="FireInterval=0.105 BurstFireRateFactor=1"
		Realism(0)="FireInterval=0.090714 BurstFireRateFactor=1"
		Tactical(0)="FireInterval=0.0855 FireAnim='SightFire'"
	End Object

	Begin Object Class=FireEffectParams Name=SecondaryShot_Scope
		BotRefireRate=0.3
	End Object

	Begin Object Class=FireParams Name=SecondaryFire_Scope
		TargetState="Scope"
		FireInterval=0.2
		AmmoPerFire=0
		FireEffectParams(0)=FireEffectParams'SecondaryShot_Scope'
	End Object

	Begin Object Class=InstantEffectParams Name=PrimaryShot_HB
		TraceRange=(Min=12000,Max=15000)
		DecayRange=(Min=1575,Max=3675)
		PenetrationEnergy=32
		RangeAtten=0.67
		Damage=23
		DamageType=Class'BallisticProV55.DTM50Assault'
		DamageTypeHead=Class'BallisticProV55.DTM50AssaultHead'
		DamageTypeArm=Class'BallisticProV55.DTM50AssaultLimb'
		PenetrateForce=150
		bPenetrate=True
		MuzzleFlashClass=Class'BallisticProV55.XK2FlashEmitter'
		FlashScaleFactor=1.25
		FireSound=(Sound=Sound'BW_Core_WeaponSound.M50.M50Fire3',Volume=1.6,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=130
		Chaos=0.04
		WarnTargetPct=0.2
		Classic(0)="DecayRange=(Min=0,Max=0) RangeAtten=1 Damage=25"
		Classic(1)="MuzzleFlashClass=Class'BallisticProV55.XK2FlashEmitter_C' FlashScaleFactor=0.8 Recoil=52"
		Classic(2)="Chaos=-1 WaterTraceRange=12000 HeadMult=3.5 LimbMult=0.45 PDamageFactor=0.6"
		Classic(3)="WallPDamageFactor=0.4 Inaccuracy=(X=1,Y=1)"
		Realism(0)="TraceRange=(Min=1500,Max=7500) DecayRange=(Min=0,Max=0) PenetrationEnergy=18 RangeAtten=1"
		Realism(1)="Damage=45 PenetrateForce=50 FlashScaleFactor=1 Recoil=500 Chaos=0.08 WaterTraceRange=5000"
		Realism(2)="HeadMult=2.25 LimbMult=0.65 PDamageFactor=0.6 WallPDamageFactor=0.4 Inaccuracy=(X=6,Y=6)"
		Tactical(0)="DecayRange=(Min=1838,Max=5250) Damage=34 Recoil=180 Chaos=0.01 HeadMult=3.25"
		Tactical(1)="Inaccuracy=(X=20,Y=20)"
	End Object

	Begin Object Class=FireParams Name=PrimaryFire_HB
		FireInterval=0.0875
		FireEndAnim=
		FireAnim="Fire"
		AimedFireAnim="SightFire"
		FireEffectParams(0)=InstantEffectParams'PrimaryShot_HB'
		Classic(0)="FireInterval=0.105 BurstFireRateFactor=1"
		Realism(0)="FireInterval=0.090714 BurstFireRateFactor=1"
		Tactical(0)="FireInterval=0.0855 FireAnim='SightFire'"
	End Object

	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=Recoil
		ViewBindFactor=0.35
		XCurve=(Points=((InVal=0,OutVal=0),(InVal=0.15,OutVal=0.03),(InVal=0.3,OutVal=0.04),(InVal=0.4,OutVal=0.01),(InVal=0.6,OutVal=-0.04),(InVal=0.8,OutVal=0.07),(InVal=1,OutVal=0)))
		YCurve=(Points=((InVal=0,OutVal=0),(InVal=0.2,OutVal=0.21),(InVal=0.4,OutVal=0.35),(InVal=0.6,OutVal=0.6),(InVal=0.8,OutVal=0.75),(InVal=1,OutVal=1)))
		XRandFactor=0.1
		YRandFactor=0.1
		ClimbTime=0.04
		DeclineDelay=0.12
		DeclineTime=0.75
		CrouchMultiplier=0.85
		HipMultiplier=1.25
		Classic(0)="ViewBindFactor=0.6"
		Classic(1)="XCurve=(Points=(,(InVal=0.2,OutVal=0),(InVal=0.4,OutVal=-0.3),(InVal=0.6,OutVal=0.4),(InVal=0.8,OutVal=-0.5),(InVal=1)))"
		Classic(2)="YCurve=(Points=(,(InVal=0.1,OutVal=0.15),(InVal=0.25,OutVal=0.5),(InVal=0.3,OutVal=0.7),(InVal=0.6,OutVal=0.8),(InVal=1,OutVal=1)))"
		Classic(3)="XRandFactor=0.2 YRandFactor=0.3 ClimbTime=0 DeclineDelay=0.3 DeclineTime=2 CrouchMultiplier=0.5"
		Classic(4)="HipMultiplier=1 MaxRecoil=2048 bViewDecline=True"
		Realism(0)="ViewBindFactor=0.2"
		Realism(1)="XCurve=(Points=(,(InVal=0.4,OutVal=0.25),(InVal=0.6,OutVal=0.3),(InVal=1,OutVal=0.3)))"
		Realism(2)="YCurve=(Points=(,(InVal=0.4,OutVal=0.3),(InVal=0.7,OutVal=0.4),(InVal=1,OutVal=0.4)))"
		Realism(3)="XRandFactor=0.15 YRandFactor=0.15 ClimbTime=0 DeclineDelay=0.175 DeclineTime=0.725"
		Realism(4)="CrouchMultiplier=0.7 HipMultiplier=1.5 MaxRecoil=2800 bViewDecline=True"
		Realism(5)="XCurveAlt=(Points=(,(InVal=0.4,OutVal=0.25),(InVal=0.6,OutVal=0.3),(InVal=1,OutVal=0.3)))"
		Realism(6)="YCurveAlt=(Points=(,(InVal=0.4,OutVal=0.1),(InVal=0.7,OutVal=0.4),(InVal=1,OutVal=0.3)))"
		Realism(7)="YawFactor=0.15 ADSViewBindFactor=0.2 bUseAltSightCurve=True"
		Tactical(0)="ViewBindFactor=0.2"
		Tactical(1)="XCurve=(Points=((InVal=0,OutVal=0),(InVal=0.1,OutVal=0.02),(InVal=0.17,OutVal=-0.01),(InVal=0.25,OutVal=0.04),(InVal=0.4,OutVal=0.01),(InVal=0.6,OutVal=-0.04),(InVal=0.8,OutVal=0.07),(InVal=1,OutVal=0)))"
		Tactical(2)="XRandFactor=0.15 YRandFactor=0.15 ADSViewBindFactor=0.6 EscapeMultiplier=1.45"
		Tactical(3)="MaxMoveMultiplier=2.5"
	End Object

	Begin Object Class=RecoilParams Name=Recoil_Scope
		ViewBindFactor=0.35
		XCurve=(Points=((InVal=0,OutVal=0),(InVal=0.15,OutVal=0.03),(InVal=0.3,OutVal=0.04),(InVal=0.4,OutVal=0.01),(InVal=0.6,OutVal=-0.04),(InVal=0.8,OutVal=0.07),(InVal=1,OutVal=0)))
		YCurve=(Points=((InVal=0,OutVal=0),(InVal=0.2,OutVal=0.21),(InVal=0.4,OutVal=0.35),(InVal=0.6,OutVal=0.6),(InVal=0.8,OutVal=0.75),(InVal=1,OutVal=1)))
		XRandFactor=0.1
		YRandFactor=0.1
		ClimbTime=0.04
		DeclineDelay=0.12
		DeclineTime=0.75
		CrouchMultiplier=0.85
		HipMultiplier=1.25
		Classic(0)="ViewBindFactor=0.6"
		Classic(1)="XCurve=(Points=(,(InVal=0.2,OutVal=0),(InVal=0.4,OutVal=-0.3),(InVal=0.6,OutVal=0.4),(InVal=0.8,OutVal=-0.5),(InVal=1)))"
		Classic(2)="YCurve=(Points=(,(InVal=0.1,OutVal=0.15),(InVal=0.25,OutVal=0.5),(InVal=0.3,OutVal=0.7),(InVal=0.6,OutVal=0.8),(InVal=1,OutVal=1)))"
		Classic(3)="XRandFactor=0.2 YRandFactor=0.3 ClimbTime=0 DeclineDelay=0.3 DeclineTime=2 CrouchMultiplier=0.5"
		Classic(4)="HipMultiplier=1 MaxRecoil=2048 bViewDecline=True"
		Realism(0)="ViewBindFactor=0.2"
		Realism(1)="XCurve=(Points=(,(InVal=0.4,OutVal=0.25),(InVal=0.6,OutVal=0.3),(InVal=1,OutVal=0.3)))"
		Realism(2)="YCurve=(Points=(,(InVal=0.4,OutVal=0.3),(InVal=0.7,OutVal=0.4),(InVal=1,OutVal=0.4)))"
		Realism(3)="XRandFactor=0.15 YRandFactor=0.15 ClimbTime=0 DeclineDelay=0.175 DeclineTime=0.725"
		Realism(4)="CrouchMultiplier=0.7 HipMultiplier=1.5 MaxRecoil=2800 bViewDecline=True"
		Realism(5)="XCurveAlt=(Points=(,(InVal=0.4,OutVal=0.25),(InVal=0.6,OutVal=0.3),(InVal=1,OutVal=0.3)))"
		Realism(6)="YCurveAlt=(Points=(,(InVal=0.4,OutVal=0.1),(InVal=0.7,OutVal=0.4),(InVal=1,OutVal=0.3)))"
		Realism(7)="YawFactor=0.15 bUseAltSightCurve=True"
		Tactical(0)="ViewBindFactor=0.2"
		Tactical(1)="XCurve=(Points=((InVal=0,OutVal=0),(InVal=0.1,OutVal=0.02),(InVal=0.17,OutVal=-0.01),(InVal=0.25,OutVal=0.04),(InVal=0.4,OutVal=0.01),(InVal=0.6,OutVal=-0.04),(InVal=0.8,OutVal=0.07),(InVal=1,OutVal=0)))"
		Tactical(2)="XRandFactor=0.15 YRandFactor=0.15 MaxMoveMultiplier=2.5"
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=Aim
		ADSMultiplier=0.35
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		AimSpread=(Min=64,Max=512)
		ChaosDeclineTime=0.5
		ChaosSpeedThreshold=300
		Classic(0)="ADSMultiplier=0.7 SprintOffset=(Pitch=-1000) AimSpread=(Min=16,Max=2560) ChaosDeclineTime=2"
		Classic(1)="ChaosSpeedThreshold=500 CrouchMultiplier=0.5 ViewBindFactor=0.2 SprintChaos=0.4 JumpChaos=0.4"
		Classic(2)="JumpOffSet=(Pitch=-5000,Yaw=-1000) FallingChaos=0.4"
		Realism(0)="ADSMultiplier=0.7 SprintOffset=(Pitch=-3072,Yaw=-6144) AimSpread=(Min=16,Max=1536)"
		Realism(1)="ChaosDeclineTime=1.45 ChaosSpeedThreshold=550 CrouchMultiplier=0.7 ViewBindFactor=0.1"
		Realism(2)="SprintChaos=0.4 JumpChaos=0.4 JumpOffSet=(Pitch=-5000,Yaw=-1000) FallingChaos=0.4"
		Tactical(0)="AimSpread=(Min=256,Max=1024) ChaosDeclineTime=0.75 ADSViewBindFactor=0 AimAdjustTime=0.6"
	End Object

	Begin Object Class=AimParams Name=Aim_Scope
		ADSMultiplier=0.35
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		AimSpread=(Min=64,Max=512)
		ChaosDeclineTime=0.5
		ChaosSpeedThreshold=300
		Classic(0)="ADSMultiplier=0.7 SprintOffset=(Pitch=-1000) AimSpread=(Min=16,Max=2560) ChaosDeclineTime=2"
		Classic(1)="ChaosSpeedThreshold=500 CrouchMultiplier=0.5 ViewBindFactor=0.2 SprintChaos=0.4 JumpChaos=0.4"
		Classic(2)="JumpOffSet=(Pitch=-5000,Yaw=-1000) FallingChaos=0.4"
		Realism(0)="ADSMultiplier=0.7 SprintOffset=(Pitch=-3072,Yaw=-6144) AimSpread=(Min=16,Max=1536)"
		Realism(1)="ChaosDeclineTime=1.45 ChaosSpeedThreshold=550 CrouchMultiplier=0.7 ViewBindFactor=0.1"
		Realism(2)="SprintChaos=0.4 JumpChaos=0.4 JumpOffSet=(Pitch=-5000,Yaw=-1000) FallingChaos=0.4"
		Tactical(0)="ADSMultiplier=0.7 AimSpread=(Min=256,Max=1024) ChaosDeclineTime=0.75 AimAdjustTime=0.6"
	End Object

	//=================================================================
	// LAYOUTS
	//=================================================================

	Begin Object Class=WeaponParams Name=Layout
		LayoutName="Grenadier"
		Weight=30
		AllowedCamos(0)=0
		AllowedCamos(1)=1
		AllowedCamos(2)=2
		AllowedCamos(3)=3
		SightingTime=0.35
		SightMoveSpeedFactor=0.9
		SightOffset=(X=-8,Y=0.08,Z=2.7)
		SightPivot=(Pitch=200)
		CockAnimRate=1.25
		ReloadAnimRate=1.25
		MagAmmo=30
		InventorySize=6
		RecoilParams(0)=RecoilParams'Recoil'
		AimParams(0)=AimParams'Aim'
		FireParams(0)=FireParams'PrimaryFire'
		AltFireParams(0)=FireParams'SecondaryFire'
		Classic(0)="SightMoveSpeedFactor=0.5 CockAnimRate=1 ReloadAnimRate=1 InventorySize=7"
		Classic(1)="WeaponModes=((ModeName='Semi-Auto',ModeID='WM_SemiAuto',Value=1),(ModeName='Burst Fire',ModeID='WM_BigBurst',Value=3),(ModeName='Full Auto',ModeID='WM_FullAuto'))"
		Classic(2)="InitialWeaponMode=2 bNeedCock=True ViewOffset=(X=9,Y=7,Z=-2)"
		Realism(0)="SightingTime=0.25 SightMoveSpeedFactor=0.5 CockAnimRate=1 ReloadAnimRate=1 InventorySize=7"
		Realism(1)="WeaponModes=((ModeName='Semi-Auto',ModeID='WM_SemiAuto',Value=1),(ModeName='Burst Fire',ModeID='WM_BigBurst',Value=3),(ModeName='Full Auto',ModeID='WM_FullAuto'))"
		Realism(2)="InitialWeaponMode=2 WeaponPrice=2000 bMagPlusOne=True WeaponName='M50A1 5.56mm Assault Rifle'"
		Tactical(0)="LayoutName='Standard' SightMoveSpeedFactor=0.6 CockAnimRate=1 ReloadAnimRate=1 InventorySize=7"
		Tactical(1)="WeaponName='M50 Assault Rifle'"
	End Object

	Begin Object Class=WeaponParams Name=Layout_AdvSupp
		LayoutName="A3 Suppressed"
		SpecialHint="-"
		LayoutTags="no_grenade, suppressed"
		Weight=5
		AllowedCamos(0)=4
		AllowedCamos(1)=5
		AllowedCamos(2)=6
		LayoutMesh=SkeletalMesh'BW_Core_WeaponAnim.M50A3_FPm'
		AttachmentMesh=SkeletalMesh'BW_Core_WeaponAnim.M50A3_TPm'
		GunAugments(0)=(GunAugmentClass=Class'BallisticProV55.Augment_Suppressor',BoneName="tip",Scale=0.2,AugmentRot=(Pitch=32768,Roll=-16384,Yaw=0))
		WeaponBoneScales(0)=(BoneName="Sights",Slot=0,Scale=0)
		SightingTime=0.35
		SightMoveSpeedFactor=0.9
		SightOffset=(X=0,Y=0,Z=3.4)
		SightPivot=(Pitch=80,Roll=0,Yaw=0)
		CockAnimRate=1.25
		ReloadAnimRate=1.25
		MagAmmo=30
		InventorySize=6
		RecoilParams(0)=RecoilParams'Recoil'
		AimParams(0)=AimParams'Aim'
		FireParams(0)=FireParams'PrimaryFire_S'
		AltFireParams(0)=FireParams'SecondaryFire_Scope'
		Classic(0)="SightMoveSpeedFactor=0.5 CockAnimRate=1 ReloadAnimRate=1 InventorySize=7"
		Classic(1)="WeaponModes=((ModeName='Semi-Auto',ModeID='WM_SemiAuto',Value=1),(ModeName='Burst Fire',ModeID='WM_BigBurst',Value=3),(ModeName='Full Auto',ModeID='WM_FullAuto'))"
		Classic(2)="InitialWeaponMode=2 bNeedCock=True ViewOffset=(X=9,Y=7,Z=-2)"
		Realism(0)="SightingTime=0.25 SightMoveSpeedFactor=0.5 CockAnimRate=1 ReloadAnimRate=1 InventorySize=7"
		Realism(1)="WeaponModes=((ModeName='Semi-Auto',ModeID='WM_SemiAuto',Value=1),(ModeName='Burst Fire',ModeID='WM_BigBurst',Value=3),(ModeName='Full Auto',ModeID='WM_FullAuto'))"
		Realism(2)="InitialWeaponMode=2 WeaponPrice=2000 bMagPlusOne=True"
		Realism(3)="WeaponName='M50A3 5.56mm Assault Rifle (Sil)'"
		Tactical(0)="SightMoveSpeedFactor=0.6 CockAnimRate=1 ReloadAnimRate=1 InventorySize=7"
		Tactical(1)="WeaponName='M50A3 Assault Rifle (Sil)'"
	End Object

	Begin Object Class=WeaponParams Name=Layout_AdvHolo
		LayoutName="A3 Holo"
		SpecialHint="Cycle laser/flashlight"
		LayoutTags="no_grenade, lam"
		Weight=5
		AllowedCamos(0)=4
		AllowedCamos(1)=5
		AllowedCamos(2)=6
		LayoutMesh=SkeletalMesh'BW_Core_WeaponAnim.M50A3_FPm'
		AttachmentMesh=SkeletalMesh'BW_Core_WeaponAnim.M50A3_TPm'
		GunAugments(0)=(GunAugmentClass=Class'BallisticProV55.Augment_Holo',BoneName="tip",Scale=0.06,AugmentOffset=(x=-39,y=-1.4,z=-0.125),AugmentRot=(Pitch=32768,Roll=-16384,Yaw=0))
		GunAugments(1)=(GunAugmentClass=Class'BallisticProV55.Augment_LAM',BoneName="tip",Scale=0.04,AugmentOffset=(x=-20,y=0,z=-1.5),AugmentRot=(Pitch=0,Roll=32768,Yaw=0))
		WeaponBoneScales(0)=(BoneName="Irons",Slot=0,Scale=0)
		SightingTime=0.35
		SightMoveSpeedFactor=0.9
		SightOffset=(X=0,Y=0,Z=3.35)
		SightPivot=(Pitch=0,Roll=0,Yaw=1)
		CockAnimRate=1.25
		ReloadAnimRate=1.25
		MagAmmo=30
		InventorySize=6
		RecoilParams(0)=RecoilParams'Recoil'
		AimParams(0)=AimParams'Aim'
		FireParams(0)=FireParams'PrimaryFire_HB'
		AltFireParams(0)=FireParams'SecondaryFire_Scope'
		Classic(0)="SightMoveSpeedFactor=0.5 CockAnimRate=1 ReloadAnimRate=1 InventorySize=7"
		Classic(1)="WeaponModes=((ModeName='Semi-Auto',ModeID='WM_SemiAuto',Value=1),(ModeName='Burst Fire',ModeID='WM_BigBurst',Value=3),(ModeName='Full Auto',ModeID='WM_FullAuto'))"
		Classic(2)="InitialWeaponMode=2 bNeedCock=True ViewOffset=(X=9,Y=7,Z=-2)"
		Realism(0)="SightingTime=0.25 SightMoveSpeedFactor=0.5 CockAnimRate=1 ReloadAnimRate=1 InventorySize=7"
		Realism(1)="WeaponModes=((ModeName='Semi-Auto',ModeID='WM_SemiAuto',Value=1),(ModeName='Burst Fire',ModeID='WM_BigBurst',Value=3),(ModeName='Full Auto',ModeID='WM_FullAuto'))"
		Realism(2)="InitialWeaponMode=2 WeaponPrice=2000 bMagPlusOne=True"
		Realism(3)="WeaponName='M50A3 5.56mm Assault Rifle (Holo)'"
		Tactical(0)="SightMoveSpeedFactor=0.6 CockAnimRate=1 ReloadAnimRate=1 InventorySize=7"
		Tactical(1)="WeaponName='M50A3 Assault Rifle (Holo)'"
	End Object

	// Tactical doesn't use this one yet, its numbers are here for when it does
	Begin Object Class=WeaponParams Name=Layout_AdvScope
		LayoutName="A3 Scope"
		SpecialHint="-"
		LayoutTags="no_grenade"
		Weight=5
		AllowedCamos(0)=4
		AllowedCamos(1)=5
		AllowedCamos(2)=6
		LayoutMesh=SkeletalMesh'BW_Core_WeaponAnim.M50A3_FPm'
		AttachmentMesh=SkeletalMesh'BW_Core_WeaponAnim.M50A3_TPm'
		GunAugments(0)=(GunAugmentClass=Class'BallisticProV55.Augment_3XScope',BoneName="tip",Scale=0.065,AugmentOffset=(x=-43,y=-1.75,z=-0.125),AugmentRot=(Pitch=32768,Roll=-16384,Yaw=0))
		WeaponBoneScales(0)=(BoneName="Irons",Slot=0,Scale=0)
		ScopeViewTex=Texture'BW_Core_WeaponTex.Attachment.SKAR-Scope'
		ZoomType=ZT_Fixed
		MaxZoom=3
		SightMoveSpeedFactor=0.35
		SightingTime=0.4
		SightOffset=(X=0,Y=0,Z=3.5)
		SightPivot=(Pitch=0,Roll=0,Yaw=1)
		CockAnimRate=1.25
		ReloadAnimRate=1.25
		MagAmmo=30
		InventorySize=6
		RecoilParams(0)=RecoilParams'Recoil_Scope'
		AimParams(0)=AimParams'Aim_Scope'
		FireParams(0)=FireParams'PrimaryFire_HB'
		AltFireParams(0)=FireParams'SecondaryFire_Scope'
		Classic(0)="LayoutName='A3 4X Scope' MaxZoom=4 SightMoveSpeedFactor=0.5 CockAnimRate=1 ReloadAnimRate=1"
		Classic(1)="InventorySize=7"
		Classic(2)="WeaponModes=((ModeName='Semi-Auto',ModeID='WM_SemiAuto',Value=1),(ModeName='Burst Fire',ModeID='WM_BigBurst',Value=3),(ModeName='Full Auto',ModeID='WM_FullAuto',bUnavailable=True))"
		Classic(3)="InitialWeaponMode=1 bNeedCock=True ViewOffset=(X=9,Y=7,Z=-2)"
		Realism(0)="LayoutName='A3 4X Scope' MaxZoom=4 SightMoveSpeedFactor=0.5 SightingTime=0.3 CockAnimRate=1"
		Realism(1)="ReloadAnimRate=1 InventorySize=7"
		Realism(2)="WeaponModes=((ModeName='Semi-Auto',ModeID='WM_SemiAuto',Value=1),(ModeName='Burst Fire',ModeID='WM_BigBurst',Value=3),(ModeName='Full Auto',ModeID='WM_FullAuto'))"
		Realism(3)="InitialWeaponMode=2 WeaponPrice=2000 bMagPlusOne=True"
		Realism(4)="WeaponName='M50A3 5.56mm Assault Rifle (4X)'"
		Tactical(0)="bDisabled=True LayoutName='A3 3X Scope' SpecialHint='' SightingTime=0.45 CockAnimRate=1"
		Tactical(1)="ReloadAnimRate=1 InventorySize=7 WeaponName='M50A3 Assault Rifle (3X)'"
	End Object

	Layouts(0)=WeaponParams'Layout'
	Layouts(1)=WeaponParams'Layout_AdvSupp'
	Layouts(2)=WeaponParams'Layout_AdvHolo'
	Layouts(3)=WeaponParams'Layout_AdvScope'

	//=================================================================
	// CAMOS
	//=================================================================

	Begin Object Class=WeaponCamo Name=M50_Silver
		Index=0
		CamoName="Silver"
		Weight=30
	End Object

	Begin Object Class=WeaponCamo Name=M50_Black
		Index=1
		CamoName="Black"
		Weight=10
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(Material=Texture'BW_Core_WeaponTex.M50A3.M50SkinA-D',Index=1,AIndex=0,PIndex=0)
		WeaponMaterialSwaps(2)=(Material=Texture'BW_Core_WeaponTex.M50A3.M50SkinB-D',Index=2,AIndex=1,PIndex=1)
		WeaponMaterialSwaps(3)=(Material=Texture'BW_Core_WeaponTex.M50.M50Laser',Index=4,AIndex=3,PIndex=4)
		WeaponMaterialSwaps(4)=(Material=Texture'BW_Core_WeaponTex.M50A3.M50Gren-D',Index=5,AIndex=4,PIndex=3)
		WeaponMaterialSwaps(5)=(Material=Texture'BW_Core_WeaponTex.M50.M900Grenade',Index=6,AIndex=-1,PIndex=-1)
	End Object

	Begin Object Class=WeaponCamo Name=M50_Jungle
		Index=2
		CamoName="Jungle"
		Weight=3
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.M50Camos.M30A2-SATiger",Index=1,AIndex=0,PIndex=0)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.M50Camos.M30A2-SBTiger",Index=2,AIndex=1,PIndex=1)
	End Object

	Begin Object Class=WeaponCamo Name=M50_Gold
		Index=3
		CamoName="Gold"
		Weight=1
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.M50Camos.M50_Main1_S1",Index=1,AIndex=0,PIndex=0)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.M50Camos.M50_Main2_S1",Index=2,AIndex=1,PIndex=1)
		WeaponMaterialSwaps(3)=(MaterialName="BWBP_Camos_Tex.M50Camos.M50_Laser_S1",Index=4,AIndex=3,PIndex=4)
		WeaponMaterialSwaps(4)=(MaterialName="BWBP_Camos_Tex.M50Camos.M50_Main3_S1",Index=5,AIndex=4,PIndex=3)
	End Object

	Begin Object Class=WeaponCamo Name=M50A3_Black
		Index=4
		CamoName="Black"
		Weight=30
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(Material=Texture'BW_Core_WeaponTex.M50A3.M50SkinA-D',Index=1,AIndex=0,PIndex=0)
		WeaponMaterialSwaps(2)=(Material=Texture'BW_Core_WeaponTex.M50A3.M50SkinB-D',Index=2,AIndex=1,PIndex=1)
		WeaponMaterialSwaps(3)=(Material=Texture'BW_Core_WeaponTex.M50A3.M50A3-CoverBlack',Index=3,AIndex=4,PIndex=-1)
		WeaponMaterialSwaps(4)=(Material=Texture'BW_Core_WeaponTex.M50A3.M50A3-MainBlack',Index=4,AIndex=2,PIndex=-1)
		WeaponMaterialSwaps(5)=(Material=Texture'BW_Core_WeaponTex.M50A3.M50A3-Barrel',Index=5,AIndex=5,PIndex=-1)
		WeaponMaterialSwaps(6)=(Material=Texture'BW_Core_WeaponTex.M50A3.M50A3-Misc',Index=6,AIndex=3,PIndex=-1)
	End Object

	Begin Object Class=WeaponCamo Name=M50A3_Desert
		Index=5
		CamoName="Desert"
		Weight=10
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(Material=Texture'BW_Core_WeaponTex.M50A3.M50SkinA-D',Index=1,AIndex=0,PIndex=0)
		WeaponMaterialSwaps(2)=(Material=Texture'BW_Core_WeaponTex.M50A3.M50SkinB-D',Index=2,AIndex=1,PIndex=-1)
		WeaponMaterialSwaps(3)=(MaterialName="BWBP_Camos_Tex.M50A3.M50A3-CoverTan",Index=3,AIndex=4,PIndex=-1)
		WeaponMaterialSwaps(4)=(MaterialName="BWBP_Camos_Tex.M50A3.M50A3-MainTan",Index=4,AIndex=2,PIndex=-1)
		WeaponMaterialSwaps(5)=(Material=Texture'BW_Core_WeaponTex.M50A3.M50A3-Barrel',Index=5,AIndex=5,PIndex=-1)
		WeaponMaterialSwaps(6)=(Material=Texture'BW_Core_WeaponTex.M50A3.M50A3-Misc',Index=6,AIndex=3,PIndex=-1)
	End Object

	Begin Object Class=WeaponCamo Name=M50A3_Red
		Index=6
		CamoName="Red"
		Weight=5
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(Material=Texture'BW_Core_WeaponTex.M50A3.M50SkinA-D',Index=1,AIndex=0,PIndex=0)
		WeaponMaterialSwaps(2)=(Material=Texture'BW_Core_WeaponTex.M50A3.M50SkinB-D',Index=2,AIndex=1,PIndex=-1)
		WeaponMaterialSwaps(3)=(MaterialName="BWBP_Camos_Tex.M50A3.M50A3-CoverRed",Index=3,AIndex=4,PIndex=-1)
		WeaponMaterialSwaps(4)=(Material=Texture'BW_Core_WeaponTex.M50A3.M50A3-MainBlack',Index=4,AIndex=2,PIndex=-1)
		WeaponMaterialSwaps(5)=(Material=Texture'BW_Core_WeaponTex.M50A3.M50A3-Barrel',Index=5,AIndex=5,PIndex=-1)
		WeaponMaterialSwaps(6)=(Material=Texture'BW_Core_WeaponTex.M50A3.M50A3-Misc',Index=6,AIndex=3,PIndex=-1)
	End Object

	Camos(0)=WeaponCamo'M50_Silver'
	Camos(1)=WeaponCamo'M50_Black'
	Camos(2)=WeaponCamo'M50_Jungle'
	Camos(3)=WeaponCamo'M50_Gold'
	Camos(4)=WeaponCamo'M50A3_Black'
	Camos(5)=WeaponCamo'M50A3_Desert'
	Camos(6)=WeaponCamo'M50A3_Red'
}
