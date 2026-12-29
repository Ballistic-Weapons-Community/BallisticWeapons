class PD97WeaponParamsComp extends PD97WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//Dart
	Begin Object Class=PD97Params_PrimaryEffect_projectile Name=ArenaPrimaryEffectParams_Dart
		ProjectileClass=Class'BWBP_OP_Pro.PD97Dart'
		Speed=15000.000000
		Damage=20
		Recoil=128.000000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.OA-SMG.OA-SMG_FireDart',Volume=0.5,Radius=24)
	End Object

	Begin Object Class=PD97Params_PrimaryFire Name=ArenaPrimaryFireParams_Dart
        TargetState="Projectile"
		FireInterval=0.400000
		FireEffectParams(0)=ProjectileEffectParams'ArenaPrimaryEffectParams_Dart'
	End Object
	
	//Rocket
	Begin Object Class=PD97Params_PrimaryEffect_projectile Name=ArenaPrimaryEffectParams_Rocket
		ProjectileClass=Class'BWBP_OP_Pro.PD97Rocket'
		AccelSpeed=2000.000000
		Speed=4500.000000
		MaxSpeed=10000.000000
		Damage=40.000000
		DamageRadius=192.000000
		Recoil=256.000000
		FireSound=(Sound=SoundGroup'BWBP_OP_Sounds.PD97.PD97-RocketFire',Volume=1.0)
	End Object

	Begin Object Class=PD97Params_PrimaryFire Name=ArenaPrimaryFireParams_Rocket
        TargetState="Projectile"
		FireEffectParams(0)=ProjectileEffectParams'ArenaPrimaryEffectParams_Rocket'
	End Object
	
	//Shotgun
	Begin Object Class=PD97Params_PrimaryEffect_shotgun Name=ArenaPrimaryEffectParams
	End Object

	Begin Object Class=PD97Params_PrimaryFire Name=ArenaPrimaryFireParams
		FireEffectParams(0)=ShotgunEffectParams'ArenaPrimaryEffectParams'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	//Tazer
	Begin Object Class=PD97Params_SecondaryEffect Name=ArenaSecondaryEffectParams
		ProjectileClass=Class'BWBP_OP_Pro.PD97TazerProj'
		Speed=10240.000000
		Damage=8
	End Object

	Begin Object Class=PD97Params_SecondaryFire Name=ArenaSecondaryFireParams
		FireInterval=0.300000
		FireEffectParams(0)=ProjectileEffectParams'ArenaSecondaryEffectParams'
	End Object
	
	//Tracker
	Begin Object Class=PD97Params_SecondaryEffect Name=ArenaSecondaryEffectParams_Tracker
		ProjectileClass=Class'BWBP_OP_Pro.PD97TrackerProj'
		Speed=10240.000000
		Damage=8
	End Object

	Begin Object Class=PD97Params_SecondaryFire Name=ArenaSecondaryFireParams_Tracker
		TargetState="Tracker"
		FireInterval=0.100000
		FireEffectParams(0)=ProjectileEffectParams'ArenaSecondaryEffectParams_Tracker'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ArenaRecoilParams
		ViewBindFactor=0.45
		XRandFactor=0.10000
		YRandFactor=0.10000
		MaxRecoil=8192.000000
		ClimbTime=0.04
		DeclineDelay=0.5
		DeclineTime=1.500000
		CrouchMultiplier=1
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		ADSMultiplier=0.150000
		JumpChaos=0.200000
		AimAdjustTime=0.450000
		ChaosDeclineTime=0.450000
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=PD97Params_Layout Name=ArenaParams
		//Layout core
		LayoutName="Shotgun"
		SpecialHint="-"
		LayoutTags="shotgun"
		Weight=30
		//Visual
		WeaponName="PD97 Shotgun Revolver"
		//Stats
		ReloadAnimRate=1.25
		CockAnimRate=1.25
		//SightOffset=(X=0.000000,Y=-4.400000,Z=12.130000)		
		PlayerJumpFactor=1.05
		InventorySize=2
		SightMoveSpeedFactor=0.9
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 

	Begin Object Class=PD97Params_Layout Name=ArenaParams_Rocket
		//Layout core
		LayoutName="Missile"
		AltFireHint="Place tracker"
		Weight=15
		//Visual
		WeaponName="PD97 Missile Revolver"
		//Stats
		ReloadAnimRate=1.25
		CockAnimRate=1.25
		//SightOffset=(X=0.000000,Y=-4.400000,Z=12.130000)		
		PlayerJumpFactor=1.05
		InventorySize=2
		SightMoveSpeedFactor=0.9
		InitialWeaponMode=2
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams_Rocket'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams_Tracker'
    End Object 

	Begin Object Class=PD97Params_Layout Name=ArenaParams_Dart
		//Layout core
		LayoutName="Plague Dart"
		SpecialHint="-"
		Weight=10
		//Visual
		WeaponName="PD97 Dart Revolver"
		//Stats
		ReloadAnimRate=1.25
		CockAnimRate=1.25
		//SightOffset=(X=0.000000,Y=-4.400000,Z=12.130000)		
		PlayerJumpFactor=1.05
		InventorySize=2
		SightMoveSpeedFactor=0.9
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams_Dart'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 
	
    Layouts(0)=WeaponParams'ArenaParams'
    Layouts(1)=WeaponParams'ArenaParams_Rocket'
    Layouts(2)=WeaponParams'ArenaParams_Dart'
	
	//Camos ====================================
}