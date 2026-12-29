class A73WeaponParamsClassic extends A73WeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=ProjectileEffectParams Name=ClassicPrimaryEffectParams
		ProjectileClass=Class'BallisticProV55.A73Projectile'
		SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
		Speed=2500.000000
		MaxSpeed=9000.000000
		AccelSpeed=60000.000000
		Damage=27.0
		DamageRadius=64.000000
		MomentumTransfer=100.000000
		HeadMult=2.1
		LimbMult=0.5
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitter'
		FireSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=45.000000
		Chaos=-1.0
		Heat=0
		Inaccuracy=(X=8,Y=4)
		WarnTargetPct=0.200000	
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams
		FireInterval=0.115000
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=ProjectileEffectParams'ClassicPrimaryEffectParams'
	End Object
	
	//Rapid
	Begin Object Class=ProjectileEffectParams Name=ClassicPrimaryEffectParams_Rapid
		ProjectileClass=Class'BallisticProV55.A73ProjectileBal'
		SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
		Speed=50.000000
		MaxSpeed=3000.000000
		AccelSpeed=60000.000000
		Damage=20.0
		DamageRadius=74.000000
		MomentumTransfer=100.000000
		HeadMult=2.0
		LimbMult=0.45
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitterBal'
		FireSound=(Sound=Sound'BW_Core_WeaponSound.A73.A73Fire',Pitch=1.1,Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=40.000000
		Chaos=-1.0
		Heat=0
		Inaccuracy=(X=8,Y=4)
		WarnTargetPct=0.200000	
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams_Rapid
		FireInterval=0.080000
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=ProjectileEffectParams'ClassicPrimaryEffectParams_Rapid'
	End Object
	
	//Elite layout pri
	Begin Object Class=ProjectileEffectParams Name=ClassicPrimaryEffectParams_Elite
		ProjectileClass=Class'BallisticProV55.A73ProjectileB'
		SpawnOffset=(X=10.000000,Y=10.000000,Z=-9.000000)
		Speed=85.000000
		MaxSpeed=4500.000000
		AccelSpeed=100000.000000
		Damage=40.0
		DamageRadius=64.000000
		MomentumTransfer=100.000000
		HeadMult=2.5
		LimbMult=0.5
		SpreadMode=FSM_Rectangle
		MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitterB'
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.A73E.A73E-Fire',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=102.000000
		Chaos=-1.0
		Inaccuracy=(X=9,Y=6)
		WarnTargetPct=0.200000	
	End Object

	Begin Object Class=FireParams Name=ClassicPrimaryFireParams_Elite
		AmmoPerFire=2
		FireInterval=0.157500
		BurstFireRateFactor=1.00
		FireEndAnim=	
	FireEffectParams(0)=ProjectileEffectParams'ClassicPrimaryEffectParams_Elite'
	End Object

    //=================================================================
    // SECONDARY FIRE
    //=================================================================

    Begin Object Class=A73Params_SecondaryEffect Name=ClassicSecondaryEffectParams
    	MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitter'
        Speed=3000.000000
        MaxSpeed=7000.000000
        Damage=70.000000
        DamageRadius=100.000000
		RadiusFallOffType=RFO_Linear
        Chaos=0.500000
        ProjectileClass=Class'BallisticProV55.A73PowerProjectile'
    End Object

    Begin Object Class=FireParams Name=ClassicSecondaryFireParams
        AmmoPerFire=8
	    FireEndAnim=
        AimedFireAnim="Fire"
	    FireInterval=0.800000
        FireEffectParams(0)=ProjectileEffectParams'ClassicSecondaryEffectParams'
    End Object
	
	//Pink alt for layout 2
	Begin Object Class=A73Params_SecondaryEffect Name=ClassicSecondaryEffectParams_Rapid
    	MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitterBal'
        Speed=3000.000000
        MaxSpeed=7000.000000
        Damage=70.000000
        DamageRadius=100.000000
		RadiusFallOffType=RFO_Linear
        Chaos=0.500000
        ProjectileClass=Class'BallisticProV55.A73PowerProjectileBal'
    End Object

    Begin Object Class=FireParams Name=ClassicSecondaryFireParams_Rapid
        AmmoPerFire=8
	    FireEndAnim=
        AimedFireAnim="Fire"
	    FireInterval=0.800000
        FireEffectParams(0)=ProjectileEffectParams'ClassicSecondaryEffectParams_Rapid'
    End Object
	
	//Elite layout alt
	Begin Object Class=A73Params_SecondaryEffect Name=ClassicSecondaryEffectParams_Elite
    	MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitterB'
        Speed=1500.000000
        AccelSpeed=0.000000 //is this working?
        MaxSpeed=2000.000000
        Damage=90.000000
        DamageRadius=270.000000
		RadiusFallOffType=RFO_Linear
		SplashDamage=True
		RecommendSplashDamage=True
        Recoil=241.000000
        Chaos=0.020000
        FireSound=(Sound=Sound'BWBP_SKC_Sounds.A73E.A73E-Power',Volume=1.200000,Slot=SLOT_Interact,bNoOverride=False)
		ProjectileClass=Class'BallisticProV55.A73PowerProjectileB'
    End Object

    Begin Object Class=FireParams Name=ClassicSecondaryFireParams_Elite
        AmmoPerFire=10
	    FireEndAnim=
        AimedFireAnim="Fire"
	    FireInterval=0.850000
        FireEffectParams(0)=ProjectileEffectParams'ClassicSecondaryEffectParams_Elite'
    End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ClassicRecoilParams
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.010000),(InVal=0.200000,OutVal=0.200000),(InVal=0.300000,OutVal=0.270000),(InVal=0.600000,OutVal=-0.250000),(InVal=0.700000,OutVal=-0.250000),(InVal=1.000000,OutVal=0.100000)))
		YCurve=(Points=(,(InVal=0.100000,OutVal=0.180000),(InVal=0.200000,OutVal=0.300000),(InVal=0.300000,OutVal=0.170000),(InVal=0.600000,OutVal=-0.150000),(InVal=0.700000,OutVal=0.100000),(InVal=1.000000,OutVal=0.500000)))
		PitchFactor=0.800000
		YawFactor=0.800000
		XRandFactor=0.200000
		YRandFactor=0.200000
		MaxRecoil=1024.000000
		DeclineTime=1.500000
		ViewBindFactor=0.250000
		HipMultiplier=1.000000
		CrouchMultiplier=0.600000
		bViewDecline=True
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ClassicAimParams
		AimSpread=(Min=16,Max=2048)
		CrouchMultiplier=0.600000
		ADSMultiplier=0.700000
		ViewBindFactor=0.150000
		SprintChaos=0.400000
		SprintOffSet=(Pitch=-500,Yaw=-1024)
		JumpOffSet=(Pitch=-5000,Yaw=-1000)
		JumpChaos=0.400000
		FallingChaos=0.400000
		AimDamageThreshold=75.000000
		ChaosDeclineTime=2.000000
		ChaosSpeedThreshold=650.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=A73Params_Layout Name=ClassicParams
		//Layout core
		LayoutName="Standard"
		Weight=30
		AllowedCamos(0)=0
		//Attachments
		//Function
		InventorySize=7
		SightMoveSpeedFactor=0.500000
		MagAmmo=40
		//SightOffset=(X=-12.000000,Z=14.300000)
		//ReloadAnimRate=1.000000
		//CockAnimRate=1.000000
		ViewOffset=(X=3.000000,Y=13.000000,Z=-6.000000)
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
	End Object
	
	Begin Object Class=WeaponParams Name=ClassicParams_CQC //Firehose from 2.5
		//Layout core
		LayoutName="CQC"
		Weight=10
		AllowedCamos(0)=1
		//Attachments
		//Function
		InventorySize=7
		SightMoveSpeedFactor=0.500000
		MagAmmo=25
		//SightOffset=(X=-12.000000,Z=14.300000)
		SightPivot=(Pitch=450)
		//ReloadAnimRate=1.000000
		//CockAnimRate=1.000000
		ViewOffset=(X=3.000000,Y=13.000000,Z=-6.000000)
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams_Rapid'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams_Rapid'
	End Object
	
	Begin Object Class=WeaponParams Name=ClassicParams_Elite //slow, powerful
		//Layout core
		LayoutName="Elite"
		Weight=10
		AllowedCamos(0)=2
		//Attachments
		//Function
		InventorySize=7
		SightMoveSpeedFactor=0.500000
		MagAmmo=40
		//SightOffset=(X=-12.000000,Z=14.300000)
		SightPivot=(Pitch=450)
		//ReloadAnimRate=0.800000
		//CockAnimRate=0.800000
		ViewOffset=(X=3.000000,Y=13.000000,Z=-6.000000)
		RecoilParams(0)=RecoilParams'ClassicRecoilParams'
		AimParams(0)=AimParams'ClassicAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams_Elite'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams_Elite'
	End Object
	
	Layouts(0)=WeaponParams'ClassicParams'
	Layouts(1)=WeaponParams'ClassicParams_CQC'
	Layouts(2)=WeaponParams'ClassicParams_Elite'
	
	//Camos =========================================
}