class PD97WeaponParamsTactical extends PD97WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=PD97Params_PrimaryEffect_shotgun Name=TacticalPrimaryEffectParams
		TraceCount=7
	End Object

	Begin Object Class=PD97Params_PrimaryFire Name=TacticalPrimaryFireParams
		FireEffectParams(0)=ShotgunEffectParams'TacticalPrimaryEffectParams'
	End Object
	
	//Dart
	Begin Object Class=PD97Params_PrimaryEffect_projectile Name=TacticalPrimaryEffectParams_Dart
		ProjectileClass=Class'BWBP_OP_Pro.PD97Dart'
		Speed=15000.000000
		Damage=30
		Recoil=128.000000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.OA-SMG.OA-SMG_FireDart',Volume=0.5,Radius=24)
	End Object

	Begin Object Class=PD97Params_PrimaryFire Name=TacticalPrimaryFireParams_Dart
        TargetState="Projectile"
		FireInterval=0.400000
		FireEffectParams(0)=ProjectileEffectParams'TacticalPrimaryEffectParams_Dart'
	End Object
	
	//Rocket
	Begin Object Class=PD97Params_PrimaryEffect_projectile Name=TacticalPrimaryEffectParams_Rocket
		ProjectileClass=Class'BWBP_OP_Pro.PD97Rocket'
		AccelSpeed=2000.000000
		Speed=4500.000000
		MaxSpeed=10000.000000
		Damage=70.000000
		DamageRadius=192.000000
		Recoil=256.000000
		FireSound=(Sound=SoundGroup'BWBP_OP_Sounds.PD97.PD97-RocketFire',Volume=1.0)
	End Object

	Begin Object Class=PD97Params_PrimaryFire Name=TacticalPrimaryFireParams_Rocket
        TargetState="Projectile"
		FireEffectParams(0)=ProjectileEffectParams'TacticalPrimaryEffectParams_Rocket'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	//Tazer
	Begin Object Class=PD97Params_SecondaryEffect Name=TacticalSecondaryEffectParams
		ProjectileClass=Class'BWBP_OP_Pro.PD97TazerProj'
		Speed=10240.000000
		Damage=100
	End Object

	Begin Object Class=PD97Params_SecondaryFire Name=TacticalSecondaryFireParams
		FireInterval=0.300000
		FireEffectParams(0)=ProjectileEffectParams'TacticalSecondaryEffectParams'
	End Object
	
	//Tracker
	Begin Object Class=PD97Params_SecondaryEffect Name=TacticalSecondaryEffectParams_Tracker
		ProjectileClass=Class'BWBP_OP_Pro.PD97TrackerProj'
		Speed=10240.000000
		Damage=25
	End Object

	Begin Object Class=PD97Params_SecondaryFire Name=TacticalSecondaryFireParams_Tracker
		TargetState="Tracker"
		FireInterval=0.100000
		FireEffectParams(0)=ProjectileEffectParams'TacticalSecondaryEffectParams_Tracker'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=TacticalRecoilParams
		ViewBindFactor=0.15
		ADSViewBindFactor=0.5
		EscapeMultiplier=1.1
		XRandFactor=0.10000
		YRandFactor=0.10000
		MaxRecoil=8192.000000
		ClimbTime=0.04
		DeclineDelay=0.5
		DeclineTime=1.500000
		CrouchMultiplier=1
		HipMultiplier=1
		MaxMoveMultiplier=1.25
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=TacticalAimParams
		ADSViewBindFactor=0
		ADSMultiplier=0.35
		AimAdjustTime=0.5
        AimSpread=(Min=128,Max=512)
		SprintOffset=(Pitch=-2048,Yaw=-1024)
		JumpChaos=0.200000
		ChaosDeclineTime=0.450000
        ChaosSpeedThreshold=300
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=PD97Params_Layout Name=TacticalParams
		//Layout core
		LayoutName="Shotgun"
		SpecialHint="-"
		LayoutTags="shotgun"
		Weight=30
		//Visual
		WeaponName="PD97 Shotgun Revolver"
		//Stats
		//SightOffset=(X=0.000000,Y=-4.400000,Z=12.130000)
		InventorySize=2
		SightMoveSpeedFactor=0.6
		bDualBlocked=True
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 

	Begin Object Class=PD97Params_Layout Name=TacticalParams_Rocket
		//Layout core
		LayoutName="Missile"
		AltFireHint="Place tracker"
		Weight=15
		//Visual
		WeaponName="PD97 Missile Revolver"
		//Stats
		//SightOffset=(X=0.000000,Y=-4.400000,Z=12.130000)
		InventorySize=2
		SightMoveSpeedFactor=0.6
		bDualBlocked=True
		InitialWeaponMode=2
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams_Rocket'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams_Tracker'
    End Object 

	Begin Object Class=PD97Params_Layout Name=TacticalParams_Dart
		//Layout core
		LayoutName="Plague Dart"
		SpecialHint="-"
		Weight=10
		//Visual
		WeaponName="PD97 Dart Revolver"
		//Stats
		//SightOffset=(X=0.000000,Y=-4.400000,Z=12.130000)
		InventorySize=2
		SightMoveSpeedFactor=0.6
		bDualBlocked=True
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams_Dart'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 
	
    Layouts(0)=WeaponParams'TacticalParams'
    Layouts(1)=WeaponParams'TacticalParams_Rocket'
    Layouts(2)=WeaponParams'TacticalParams_Dart'
	
	//Camos ====================================
}