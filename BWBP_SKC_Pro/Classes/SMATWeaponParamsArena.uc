class SMATWeaponParamsArena extends SMATWeaponParams;

defaultproperties
{    
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=SMATParams_PrimaryEffect Name=ArenaPrimaryEffectParams
		ProjectileClass=Class'BWBP_SKC_Pro.SMATRocket'
		Speed=2000.000000
		MaxSpeed=55000.000000
		AccelSpeed=55000.000000
		Damage=400
		DamageRadius=160.000000
		MomentumTransfer=75000.000000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.SMAA.SMAT-FireOld',Volume=7.600000)
		Chaos=0.500000
		WarnTargetPct=0.8	
	End Object

	Begin Object Class=SMATParams_PrimaryFire Name=ArenaPrimaryFireParams
		FireEffectParams(0)=ProjectileEffectParams'ArenaPrimaryEffectParams'
	End Object
	
	//Ice
	Begin Object Class=SMATParams_PrimaryEffect Name=ArenaPrimaryEffectParams_Ice
		ProjectileClass=Class'BWBP_SKC_Pro.SMATRocketIce'
		Speed=2000.000000
		MaxSpeed=55000.000000
		AccelSpeed=55000.000000
		Damage=120
		DamageRadius=1024.000000
		MomentumTransfer=75000.000000
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.SMAA.SMAT-FireIce',Volume=9.600000,Slot=SLOT_Interact,bNoOverride=False)
		Chaos=0.500000
		WarnTargetPct=0.8	
	End Object

	Begin Object Class=SMATParams_PrimaryFire Name=ArenaPrimaryFireParams_Ice
		FireEffectParams(0)=ProjectileEffectParams'ArenaPrimaryEffectParams_Ice'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=SMATParams_SecondaryEffect Name=ArenaSecondaryEffectParams
		Damage=1512.000000
		Recoil=2048.000000
		Chaos=0.500000
		WarnTargetPct=0.8	
	End Object
	
	Begin Object Class=FireParams Name=ArenaSecondaryFireParams
		FireInterval=1.500000
		bCockAfterFire=True
		FireEndAnim=	
		FireEffectParams(0)=ProjectileEffectParams'ArenaSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ArenaRecoilParams
     	YawFactor=0.000000
     	DeclineTime=1.000000
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		ADSMultiplier=0.4
		SprintOffset=(Pitch=-6000,Yaw=-1000)
		JumpOffset=(Pitch=-6000,Yaw=-1500)
		AimAdjustTime=1.000000
		AimSpread=(Min=1024,Max=3048)
		ChaosSpeedThreshold=1000.000000
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

    Begin Object Class=WeaponParams Name=ArenaParams
		LayoutName="HEDP Warhead"
		Weight=30
		
	    CockAnimRate=1.250000
		ReloadAnimRate=1.250000
		//SightOffset=(X=-3.000000,Y=-6.000000,Z=4.500000)
		//ViewOffset=(X=20.000000,Y=15.000000,Z=-10.000000)
		SightingTime=0.550000	
        DisplaceDurationMult=1.25
        MagAmmo=1        
		InventorySize=8
		PlayerSpeedFactor=0.95
		SightMoveSpeedFactor=0.6
        ZoomType=ZT_Logarithmic
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 

    Begin Object Class=WeaponParams Name=ArenaParams_Ice
		LayoutName="CRYO Warhead"
		Weight=10
		
	    CockAnimRate=1.250000
		ReloadAnimRate=1.250000
		//SightOffset=(X=-3.000000,Y=-6.000000,Z=4.500000)
		//ViewOffset=(X=20.000000,Y=15.000000,Z=-10.000000)
		SightingTime=0.550000	
        DisplaceDurationMult=1.25
        MagAmmo=1        
		InventorySize=8
		PlayerSpeedFactor=0.95
		SightMoveSpeedFactor=0.6
        ZoomType=ZT_Logarithmic
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams_Ice'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
    End Object 
	
    Layouts(0)=WeaponParams'ArenaParams'
    Layouts(1)=WeaponParams'ArenaParams_Ice'
	
	//Camos ====================================
}