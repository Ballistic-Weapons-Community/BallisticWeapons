class A73WeaponParamsRealistic extends A73WeaponParams;

defaultproperties
{

	//=================================================================
	// PRIMARY FIRE
	//=================================================================	
	
	Begin Object Class=ProjectileEffectParams Name=RealisticPrimaryEffectParams
		ProjectileClass=Class'BallisticProV55.A73Projectile'
		SpawnOffset=(X=-5.000000,Y=6.000000,Z=-4.000000)
		Speed=1350.000000
		MaxSpeed=6000.000000
		AccelSpeed=18000.000000
		Damage=67.0
		DamageRadius=72.000000
		MomentumTransfer=200.000000
		bLimitMomentumZ=False
		HeadMult=2.0
		LimbMult=0.65
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitter'
		FlashScaleFactor=0.700000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73Fire',Volume=1.300000,Slot=SLOT_Interact,bNoOverride=false)
		Recoil=000.000000
		Chaos=0.00000
		Inaccuracy=(X=72,Y=72)
		WarnTargetPct=0.200000	
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams
		FireInterval=0.120000
		BurstFireRateFactor=1.00
		FireEndAnim=
		FireAnimRate=1.250000	
	FireEffectParams(0)=ProjectileEffectParams'RealisticPrimaryEffectParams'
	End Object
	
	//Rapid fire for layout 2
	Begin Object Class=ProjectileEffectParams Name=RealisticPrimaryEffectParams_Rapid
		ProjectileClass=Class'BallisticProV55.A73ProjectileBal'
		SpawnOffset=(X=-5.000000,Y=6.000000,Z=-4.000000)
		Speed=850.000000
		MaxSpeed=5000.000000
		AccelSpeed=13000.000000
		Damage=37.0
		DamageRadius=72.000000
		MomentumTransfer=200.000000
		bLimitMomentumZ=False
		HeadMult=2.0
		LimbMult=0.65
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitterBal'
		FlashScaleFactor=0.700000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73Fire',Pitch=1.1,Volume=1.300000,Slot=SLOT_Interact,bNoOverride=false)
		Recoil=000.000000
		Chaos=0.00000
		Inaccuracy=(X=72,Y=72)
		WarnTargetPct=0.200000	
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams_Rapid
		FireInterval=0.100000
		BurstFireRateFactor=1.00
		FireEndAnim=
		FireAnimRate=1.000000	
	FireEffectParams(0)=ProjectileEffectParams'RealisticPrimaryEffectParams_Rapid'
	End Object
	
	//Elite Layout, slow, powerful
	Begin Object Class=ProjectileEffectParams Name=RealisticPrimaryEffectParams_Elite
		ProjectileClass=Class'BallisticProV55.A73ProjectileB'
		SpawnOffset=(X=-5.000000,Y=6.000000,Z=-4.000000)
		Speed=1850.000000
		MaxSpeed=10000.000000
		AccelSpeed=18000.000000
		Damage=87.0
		DamageRadius=72.000000
		MomentumTransfer=200.000000
		bLimitMomentumZ=False
		HeadMult=2.0
		LimbMult=0.65
		SpreadMode=FSM_Rectangle
		FlashScaleFactor=0.700000
		MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitterB'
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.A73E.A73E-Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=000.000000
		Chaos=0.00000
		Inaccuracy=(X=72,Y=72)
		WarnTargetPct=0.200000	
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams_Elite
		AmmoPerFire=2
		FireInterval=0.135000
		BurstFireRateFactor=1.00
		FireEndAnim=
		FireAnimRate=1.100000	
	FireEffectParams(0)=ProjectileEffectParams'RealisticPrimaryEffectParams_Elite'
	End Object

    //=================================================================
    // SECONDARY FIRE
    //=================================================================

    Begin Object Class=A73Params_SecondaryEffect Name=RealisticSecondaryEffectParams
    	MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitter'
        SpawnOffset=(X=5.000000,Y=6.000000,Z=-4.000000)
        Speed=400.000000
        MaxSpeed=4200.000000
        Damage=150.000000
        DamageRadius=200.000000
        MomentumTransfer=100000.000000
		bLimitMomentumZ=False
        DamageGainEndTime=0.1
        Chaos=0.250000
        ProjectileClass=Class'BallisticProV55.A73PowerProjectile'
    End Object

    Begin Object Class=FireParams Name=RealisticSecondaryFireParams
        AmmoPerFire=6
	    FireEndAnim=
        AimedFireAnim="Fire"
	    FireInterval=1.000000
		FireAnimRate=0.90000	
        FireEffectParams(0)=ProjectileEffectParams'RealisticSecondaryEffectParams'
    End Object

	//pink layout alt
    Begin Object Class=A73Params_SecondaryEffect Name=RealisticSecondaryEffectParams_Rapid
    	MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitterBal'
        SpawnOffset=(X=5.000000,Y=6.000000,Z=-4.000000)
        Speed=400.000000
        MaxSpeed=4200.000000
        Damage=150.000000
        DamageRadius=200.000000
        MomentumTransfer=100000.000000
		bLimitMomentumZ=False
        DamageGainEndTime=0.1
        Chaos=0.250000
        ProjectileClass=Class'BallisticProV55.A73PowerProjectileBal'
    End Object

    Begin Object Class=FireParams Name=RealisticSecondaryFireParams_Rapid
        AmmoPerFire=6
	    FireEndAnim=
        AimedFireAnim="Fire"
	    FireInterval=1.000000
		FireAnimRate=0.90000	
        FireEffectParams(0)=ProjectileEffectParams'RealisticSecondaryEffectParams_Rapid'
    End Object
	
	//Elite layout alt
	Begin Object Class=A73Params_SecondaryEffect Name=RealisticSecondaryEffectParams_Elite
    	MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitterB'
        Speed=1500.000000
        AccelSpeed=0.000000
        MaxSpeed=2000.000000
        Damage=165.000000
        DamageRadius=280.000000
		SplashDamage=True
		RecommendSplashDamage=True
        Recoil=1460.000000
        Chaos=0.020000
        FireSound=(Sound=Sound'BWBP_SKC_Sounds.A73E.A73E-Power',Volume=1.400000,Slot=SLOT_Interact,bNoOverride=False)
		ProjectileClass=Class'BallisticProV55.A73PowerProjectileB'
    End Object

    Begin Object Class=FireParams Name=RealisticSecondaryFireParams_Elite
        AmmoPerFire=16
	    FireEndAnim=
        AimedFireAnim="Fire"
	    FireInterval=0.850000
        FireEffectParams(0)=ProjectileEffectParams'RealisticSecondaryEffectParams_Elite'
    End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=RealisticRecoilParams
		XCurve=(Points=(,(InVal=0.200000,OutVal=-0.100000),(InVal=0.600000,OutVal=0.400000),(InVal=1.000000,OutVal=0.200000)))
		YCurve=(Points=(,(InVal=0.500000,OutVal=0.300000),(InVal=0.700000,OutVal=0.500000),(InVal=1.000000,OutVal=0.500000)))
		PitchFactor=0.500000
		YawFactor=0.200000
		XRandFactor=0.270000
		YRandFactor=0.270000
		MaxRecoil=1280.000000
		DeclineTime=0.500000
		DeclineDelay=0.100000
		ViewBindFactor=0.200000
		ADSViewBindFactor=0.200000
		HipMultiplier=1.000000
		CrouchMultiplier=0.700000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		AimSpread=(Min=768,Max=1792)
		CrouchMultiplier=0.700000
		ADSMultiplier=0.700000
		ViewBindFactor=0.100000
		SprintChaos=0.400000
		SprintOffSet=(Pitch=-4096,Yaw=-2048)
		JumpOffSet=(Pitch=-5000,Yaw=-1000)
		JumpChaos=0.400000
		FallingChaos=0.400000
		ChaosDeclineTime=1.400000
		ChaosSpeedThreshold=525.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=A73Params_Layout Name=RealisticParams
		//Layout core
		LayoutName="Standard"
		Weight=30
		AllowedCamos(0)=0
		//Attachments
		//Function
		InventorySize=7
		SightMoveSpeedFactor=0.500000
		SightingTime=0.21
		MagAmmo=48
		//ViewOffset=(X=-4.000000,Y=6.000000,Z=-11.000000)
		//SightOffset=(X=-1-.000000,Z=14.300000)
		WeaponName="A77 Plasma Rifle"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
	End Object
	
	Begin Object Class=A73Params_Layout Name=RealisticParams_CQC
		//Layout core
		LayoutName="CQC"
		AllowedCamos(0)=1
		//Attachments
		//Function
		InventorySize=7
		SightMoveSpeedFactor=0.500000
		SightingTime=0.21
		MagAmmo=48
		//ViewOffset=(X=-4.000000,Y=6.000000,Z=-11.000000)
		//SightOffset=(X=-1-.000000,Z=14.300000)
		WeaponName="A77 Plasma Rifle"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams_Rapid'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams_Rapid'
	End Object
	
	Begin Object Class=A73Params_Layout Name=RealisticParams_Elite
		//Layout core
		LayoutName="Elite"
		AllowedCamos(0)=2
		//Attachments
		//Function
		InventorySize=7
		SightMoveSpeedFactor=0.500000
		SightingTime=0.21
		MagAmmo=48
		//ViewOffset=(X=-4.000000,Y=6.000000,Z=-11.000000)
		//SightOffset=(X=-1-.000000,Z=14.300000)
		WeaponName="A77 Plasma Rifle"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams_Elite'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams_Elite'
	End Object
	
	Layouts(0)=WeaponParams'RealisticParams'
	Layouts(1)=WeaponParams'RealisticParams_CQC'
	Layouts(2)=WeaponParams'RealisticParams_Elite'
	
	//Camos =========================================
}