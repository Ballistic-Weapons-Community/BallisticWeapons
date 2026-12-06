class PD97WeaponParamsClassic extends PD97WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//Rocket
	Begin Object Class=PD97Params_PrimaryEffect_projectile Name=ClassicPrimaryEffectParams_Rocket
		ProjectileClass=Class'BWBP_OP_Pro.PD97Rocket'
		SpawnOffset=(X=15.000000,Y=15.000000,Z=-10.000000)
		AccelSpeed=2000.000000
		Speed=4500.000000
		MaxSpeed=10000.000000
		Damage=40.000000
		DamageRadius=128.000000
		MomentumTransfer=20000.000000
		Recoil=256.000000
		FireSound=(Sound=SoundGroup'BWBP_OP_Sounds.PD97.PD97-RocketFire',Volume=1.0)
	End Object

	Begin Object Class=PD97Params_PrimaryFire Name=ClassicPrimaryFireParams_Rocket
        TargetState="Projectile"
		FireEffectParams(0)=ProjectileEffectParams'ClassicPrimaryEffectParams_Rocket'
	End Object
	
	//Dart
	Begin Object Class=PD97Params_PrimaryEffect_projectile Name=ClassicPrimaryEffectParams_Dart
		ProjectileClass=Class'BWBP_OP_Pro.PD97Dart'
		Speed=15000.000000
		Damage=30
		Recoil=128.000000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.OA-SMG.OA-SMG_FireDart',Volume=0.5,Radius=24)
	End Object

	Begin Object Class=PD97Params_PrimaryFire Name=ClassicPrimaryFireParams_Dart
        TargetState="Projectile"
		FireInterval=0.400000
		FireEffectParams(0)=ProjectileEffectParams'ClassicPrimaryEffectParams_Dart'
	End Object
	
	//Shotgun
	Begin Object Class=PD97Params_PrimaryEffect_shotgun Name=ClassicPrimaryEffectParams
	End Object

	Begin Object Class=PD97Params_PrimaryFire Name=ClassicPrimaryFireParams
		FireEffectParams(0)=ShotgunEffectParams'ClassicPrimaryEffectParams'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	//Tazer
	Begin Object Class=PD97Params_SecondaryEffect Name=ClassicSecondaryEffectParams
		ProjectileClass=Class'BWBP_OP_Pro.PD97TazerProj'
		AccelSpeed=8000.000000
		Speed=2240.000000
		MaxSpeed=10000.000000
		Damage=10
	End Object

	Begin Object Class=PD97Params_SecondaryFire Name=ClassicSecondaryFireParams
		FireInterval=0.300000
		FireEffectParams(0)=ProjectileEffectParams'ClassicSecondaryEffectParams'
	End Object
	
	//Tracker
	Begin Object Class=PD97Params_SecondaryEffect Name=ClassicSecondaryEffectParams_Tracker
		ProjectileClass=Class'BWBP_OP_Pro.PD97TrackerProj'
		AccelSpeed=8000.000000
		Speed=2240.000000
		MaxSpeed=10000.000000
		Damage=10
	End Object

	Begin Object Class=PD97Params_SecondaryFire Name=ClassicSecondaryFireParams_Tracker
		TargetState="Tracker"
		FireInterval=0.100000
		FireEffectParams(0)=ProjectileEffectParams'ClassicSecondaryEffectParams_Tracker'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		ViewBindFactor=0.45
		XRandFactor=0.10000
		YRandFactor=0.10000
		MaxRecoil=8192.000000
		DeclineTime=1.500000
		DeclineDelay=0.500000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicAimParams
		ADSMultiplier=0.150000
		AimAdjustTime=0.450000
		ChaosDeclineTime=0.450000
		SprintChaos=0.400000
		JumpChaos=0.200000
		JumpOffSet=(Pitch=1000,Yaw=-500)
		FallingChaos=0.400000
		ChaosSpeedThreshold=1400.000000
		ChaosTurnThreshold=196608.000000
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=PD97Params_Layout Name=ClassicParams
		//Layout core
		LayoutName="Shotgun"
		SpecialHint="-"
		LayoutTags="shotgun"
		Weight=30
		//Visual
		WeaponName="PD97 Shotgun Revolver"
		//Stats
		PlayerSpeedFactor=1.05
		PlayerJumpFactor=1.05
		InventorySize=4
		SightMoveSpeedFactor=1
		WeaponModes(0)=(ModeName="Semi-Auto",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(1)=(ModeName="Burst Fire",ModeID="WM_BigBurst",Value=3.000000,bUnavailable=True)
		WeaponModes(2)=(ModeName="Full Auto",ModeID="WM_FullAuto")
		InitialWeaponMode=0
		bNeedCock=True
		ViewOffset=(X=1.000000,Y=7.000000,Z=-1.800000)
		bDualMixing=true
        RecoilParams(0)=RecoilParams'ClassicRecoilParams'
        AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
    End Object 

	Begin Object Class=PD97Params_Layout Name=ClassicParams_Rocket
		//Layout core
		LayoutName="Missile"
		AltFireHint="Place tracker"
		Weight=15
		//Visual
		WeaponName="PD97 Missile Revolver"
		//Stats
		PlayerSpeedFactor=1.05
		PlayerJumpFactor=1.05
		InventorySize=4
		SightMoveSpeedFactor=1
		WeaponModes(0)=(ModeName="Semi-Auto",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(1)=(ModeName="Burst Fire",ModeID="WM_BigBurst",Value=3.000000,bUnavailable=True)
		WeaponModes(2)=(ModeName="Full Auto",ModeID="WM_FullAuto")
		InitialWeaponMode=2
		bNeedCock=True
		ViewOffset=(X=1.000000,Y=7.000000,Z=-1.800000)
		bDualMixing=true
        RecoilParams(0)=RecoilParams'ClassicRecoilParams'
        AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams_Rocket'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams_Tracker'
    End Object 
	
	Begin Object Class=PD97Params_Layout Name=ClassicParams_Dart
		//Layout core
		LayoutName="Plague Dart"
		SpecialHint="-"
		Weight=10
		//Visual
		WeaponName="PD97 Dart Revolver"
		//Stats
		PlayerSpeedFactor=1.05
		PlayerJumpFactor=1.05
		InventorySize=4
		SightMoveSpeedFactor=1
		WeaponModes(0)=(ModeName="Semi-Auto",ModeID="WM_SemiAuto",Value=1.000000)
		WeaponModes(1)=(ModeName="Burst Fire",ModeID="WM_BigBurst",Value=3.000000,bUnavailable=True)
		WeaponModes(2)=(ModeName="Full Auto",ModeID="WM_FullAuto")
		InitialWeaponMode=2
		bNeedCock=True
		ViewOffset=(X=1.000000,Y=7.000000,Z=-1.800000)
		bDualMixing=true
        RecoilParams(0)=RecoilParams'ClassicRecoilParams'
        AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams_Dart'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
    End Object 
    Layouts(0)=WeaponParams'ClassicParams'
    Layouts(1)=WeaponParams'ClassicParams_Rocket'
    Layouts(2)=WeaponParams'ClassicParams_Dart'
	
	//Camos ====================================
}