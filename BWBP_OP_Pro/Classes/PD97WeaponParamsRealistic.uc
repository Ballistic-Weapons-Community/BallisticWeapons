class PD97WeaponParamsRealistic extends PD97WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//Shotgun
	Begin Object Class=PD97Params_PrimaryEffect_shotgun Name=RealisticPrimaryEffectParams
	End Object

	Begin Object Class=PD97Params_PrimaryFire Name=RealisticPrimaryFireParams
		FireEffectParams(0)=ShotgunEffectParams'RealisticPrimaryEffectParams'
	End Object
	
	//Dart
	Begin Object Class=PD97Params_PrimaryEffect_projectile Name=RealisticPrimaryEffectParams_Dart
		ProjectileClass=Class'BWBP_OP_Pro.PD97Dart'
		Speed=15000.000000
		Damage=30
		Recoil=128.000000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.OA-SMG.OA-SMG_FireDart',Volume=0.5,Radius=24)
	End Object

	Begin Object Class=PD97Params_PrimaryFire Name=RealisticPrimaryFireParams_Dart
        TargetState="Projectile"
		FireInterval=0.400000
		FireEffectParams(0)=ProjectileEffectParams'RealisticPrimaryEffectParams_Dart'
	End Object
	
	//Rocket
	Begin Object Class=PD97Params_PrimaryEffect_projectile Name=RealisticPrimaryEffectParams_Rocket
		ProjectileClass=Class'BWBP_OP_Pro.PD97Rocket'
		AccelSpeed=2000.000000
		Speed=4500.000000
		MaxSpeed=10000.000000
		Damage=80.000000
		DamageRadius=192.000000
		Recoil=256.000000
		FireSound=(Sound=SoundGroup'BWBP_OP_Sounds.PD97.PD97-RocketFire',Volume=1.0)
	End Object

	Begin Object Class=PD97Params_PrimaryFire Name=RealisticPrimaryFireParams_Rocket
        TargetState="Projectile"
		FireEffectParams(0)=ProjectileEffectParams'RealisticPrimaryEffectParams_Rocket'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	//Tazer
	Begin Object Class=PD97Params_SecondaryEffect Name=RealisticSecondaryEffectParams
		ProjectileClass=Class'BWBP_OP_Pro.PD97TazerProj'
		AccelSpeed=8000.000000
		Speed=2240.000000
		MaxSpeed=10000.000000
		Damage=80
	End Object

	Begin Object Class=PD97Params_SecondaryFire Name=RealisticSecondaryFireParams
		FireInterval=0.300000
		FireEffectParams(0)=ProjectileEffectParams'RealisticSecondaryEffectParams'
	End Object
	
	//Tracker
	Begin Object Class=PD97Params_SecondaryEffect Name=RealisticSecondaryEffectParams_Tracker
		ProjectileClass=Class'BWBP_OP_Pro.PD97TrackerProj'
		AccelSpeed=8000.000000
		Speed=8000.000000
		MaxSpeed=10000.000000
		Damage=25
	End Object

	Begin Object Class=PD97Params_SecondaryFire Name=RealisticSecondaryFireParams_Tracker
		TargetState="Tracker"
		FireInterval=0.100000
		FireEffectParams(0)=ProjectileEffectParams'RealisticSecondaryEffectParams_Tracker'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=RealisticRecoilParams
		XCurve=(Points=(,(InVal=1.000000,OutVal=1.000000)))
		YCurve=(Points=(,(InVal=0.60000,OutVal=0.40000),(InVal=7.00000,OutVal=0.50000),(InVal=1.00000,OutVal=0.40000)))
		PitchFactor=0.500000
		YawFactor=0.200000
		XRandFactor=0.50000
		YRandFactor=0.50000
		MaxRecoil=3000.000000
		DeclineTime=1.500000
		DeclineDelay=0.500000
		ViewBindFactor=0.400000
		ADSViewBindFactor=0.400000
		HipMultiplier=1.000000
		CrouchMultiplier=0.700000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		AimSpread=(Min=576,Max=1152)
		CrouchMultiplier=0.700000
		ADSMultiplier=0.700000
		ViewBindFactor=0.050000
		ChaosDeclineTime=0.800000
		ChaosSpeedThreshold=650.000000
		SprintChaos=0.400000
		JumpChaos=0.200000
		JumpOffSet=(Pitch=1000,Yaw=-500)
		FallingChaos=0.400000
		ChaosTurnThreshold=196608.000000
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=PD97Params_Layout Name=RealisticParams
		//Layout core
		LayoutName="Shotgun"
		SpecialHint="-"
		LayoutTags="shotgun"
		Weight=30
		//Visual
		WeaponName="PD97 .410 Shotgun Revolver"
		//Stats
		//SightOffset=(X=-10.000000,Y=-4.400000,Z=12.130000)
		//ViewOffset=(X=5.000000,Y=8.000000,Z=-10.000000)
		PlayerSpeedFactor=1.05
		PlayerJumpFactor=1.05
		InventorySize=4
		WeaponPrice=600
		SightMoveSpeedFactor=1
		WeaponModes(0)=(ModeName="Semi-Auto",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(1)=(ModeName="Burst Fire",ModeID="WM_BigBurst",Value=3.000000,bUnavailable=True)
		WeaponModes(2)=(ModeName="Full Auto",ModeID="WM_FullAuto",bUnavailable=True)
		InitialWeaponMode=0
        RecoilParams(0)=RecoilParams'RealisticRecoilParams'
        AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
    End Object 

	Begin Object Class=PD97Params_Layout Name=RealisticParams_Rocket
		//Layout core
		LayoutName="Missile"
		AltFireHint="Place tracker"
		Weight=15
		//Visual
		WeaponName="PD97 Missile Revolver"
		//Stats
		//SightOffset=(X=-10.000000,Y=-4.400000,Z=12.130000)
		//ViewOffset=(X=5.000000,Y=8.000000,Z=-10.000000)
		PlayerSpeedFactor=1.05
		PlayerJumpFactor=1.05
		InventorySize=4
		WeaponPrice=600
		SightMoveSpeedFactor=1
		WeaponModes(0)=(ModeName="Semi-Auto",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(1)=(ModeName="Burst Fire",ModeID="WM_BigBurst",Value=3.000000,bUnavailable=True)
		WeaponModes(2)=(ModeName="Full Auto",ModeID="WM_FullAuto",bUnavailable=True)
		InitialWeaponMode=0
        RecoilParams(0)=RecoilParams'RealisticRecoilParams'
        AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams_Rocket'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams_Tracker'
    End Object 

	Begin Object Class=PD97Params_Layout Name=RealisticParams_Dart
		//Layout core
		LayoutName="Plague Dart"
		SpecialHint="-"
		Weight=10
		//Visual
		WeaponName="PD97 Dart Revolver"
		//Stats
		//SightOffset=(X=-10.000000,Y=-4.400000,Z=12.130000)
		//ViewOffset=(X=5.000000,Y=8.000000,Z=-10.000000)
		PlayerSpeedFactor=1.05
		PlayerJumpFactor=1.05
		InventorySize=4
		WeaponPrice=600
		SightMoveSpeedFactor=1
		WeaponModes(0)=(ModeName="Semi-Auto",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(1)=(ModeName="Burst Fire",ModeID="WM_BigBurst",Value=3.000000,bUnavailable=True)
		WeaponModes(2)=(ModeName="Full Auto",ModeID="WM_FullAuto",bUnavailable=True)
		InitialWeaponMode=0
        RecoilParams(0)=RecoilParams'RealisticRecoilParams'
        AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams_Dart'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
    End Object 
	
    Layouts(0)=WeaponParams'RealisticParams'
    Layouts(1)=WeaponParams'RealisticParams_Rocket'
    Layouts(2)=WeaponParams'RealisticParams_Dart'
	
	//Camos ====================================
}