class BOGPWeaponParamsRealistic extends BOGPWeaponParams;

defaultproperties
{

	//=================================================================
	// PRIMARY FIRE
	//=================================================================	
	
	Begin Object Class=BOGPParams_GrenadeEffect Name=RealisticGrenadeEffectParams
		Speed=2400.000000
		Damage=180.000000
		DamageRadius=400.000000
		MomentumTransfer=30000.000000
		HeadMult=1.0
		LimbMult=1.0
		SpreadMode=FSM_Rectangle
		Recoil=1280.000000
		Chaos=-1.0
		Inaccuracy=(X=128,Y=128)
		bLimitMomentumZ=False
		bOverrideArming=true
		ArmingDelay=0.25
		UnarmedDetonateOn=DT_Disarm
		UnarmedPlayerImpactType=PIT_Bounce
		ArmedDetonateOn=DT_Impact
		ArmedPlayerImpactType=PIT_Detonate
	End Object

	Begin Object Class=FireParams Name=RealisticGrenadeFireParams
		FireInterval=0.100000
		BurstFireRateFactor=1.00
		bCockAfterFire=True
		PreFireAnim=	
	FireEffectParams(0)=GrenadeEffectParams'RealisticGrenadeEffectParams'
	End Object
	
	Begin Object Class=BOGPParams_FlareEffect_projectile Name=RealisticFlareEffectParams
		RadiusFallOffType=RFO_Linear
	End Object

	Begin Object Class=FireParams Name=RealisticFlareFireParams
		PreFireAnim=
		FireEffectParams(0)=ProjectileEffectParams'RealisticFlareEffectParams'
		bCockAfterFire=True
	End Object 
		
	//=================================================================
	// SECONDARY FIRE
	//=================================================================	
	
	Begin Object Class=FireEffectParams Name=RealisticSecondaryEffectParams
		FireSound=(Volume=1.000000,Radius=255.000000,Pitch=1.000000,bNoOverride=True)
		Recoil=0.0
		Chaos=-1.0
		BotRefireRate=0.300000
        EffectString="Switch grenade"
	End Object
		
	Begin Object Class=FireParams Name=RealisticSecondaryFireParams
		FireInterval=0.200000
		AmmoPerFire=0
		BurstFireRateFactor=1.00
	FireEffectParams(0)=FireEffectParams'RealisticSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=RealisticRecoilParams
		XCurve=(Points=(,(InVal=1.000000,OutVal=1.000000)))
		YawFactor=0.000000
		XRandFactor=0.300000
		YRandFactor=0.300000
		MaxRecoil=1280.000000
		ViewBindFactor=0.200000
		ADSViewBindFactor=0.200000
		HipMultiplier=1.000000
		CrouchMultiplier=0.900000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		AimSpread=(Min=600,Max=1024)
		CrouchMultiplier=0.900000
		ADSMultiplier=0.900000
		ViewBindFactor=0.050000
		SprintChaos=0.400000
		SprintOffSet=(Pitch=-4608,Yaw=-512)
		JumpChaos=0.200000
		JumpOffSet=(Pitch=1000,Yaw=-500)
		FallingChaos=0.400000
		AimDamageThreshold=300.000000
		ChaosDeclineTime=0.800000
		ChaosSpeedThreshold=600.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WeaponParams Name=RealisticParams
		WeaponBoneScales(0)=(BoneName="Scope",Slot=5,Scale=0f)
		PlayerSpeedFactor=1.100000
		InventorySize=3
		SightMoveSpeedFactor=0.500000
		MagAmmo=1
		ViewOffset=(X=3.000000,Y=5.000000,Z=-3.500000)
		//ViewOffset=(X=5.000000,Y=6.000000,Z=-7.000000)
		//SightOffset=(X=-10.000000,Y=-0.650000,Z=10.500000)
		//SightPivot=(Pitch=1024,Roll=-1024)
		SightPivot=(Pitch=300)
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticGrenadeFireParams'
		FireParams(1)=FireParams'RealisticFlareFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
	End Object
	Layouts(0)=WeaponParams'RealisticParams'
	
	//Camos ====================================
}