class RS8WeaponParamsRealistic extends RS8WeaponParams;

defaultproperties
{

	//=================================================================
	// PRIMARY FIRE
	//=================================================================	
	
	//.40
	Begin Object Class=RS8Params_PrimaryEffect Name=RealisticPrimaryEffectParams
		TraceRange=(Min=3500.000000,Max=3500.000000) //.40
		WaterTraceRange=1500.0
		DecayRange=(Min=800.0,Max=3500.0)
		Damage=37.0
		HeadMult=2.2
		LimbMult=0.6
		PenetrationEnergy=9.000000
		PenetrateForce=35
		PDamageFactor=0.6
		WallPDamageFactor=0.4
		SpreadMode=FSM_Rectangle
		FlashScaleFactor=0.750000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.OA-AR.OA-AR_Fire1',Pitch=1.100000,Volume=1.50000,Slot=SLOT_Interact,bNoOverride=False)
		Recoil=680.000000
		Chaos=0.080000
		Inaccuracy=(X=11,Y=11)
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams
		FireInterval=0.150000
		BurstFireRateFactor=1.00
		FireAnimRate=2.000000	
	FireEffectParams(0)=InstantEffectParams'RealisticPrimaryEffectParams'
	End Object
	
	//10mm
	Begin Object Class=RS8Params_PrimaryEffect Name=RealisticPrimaryEffectParams_Heavy
		TraceRange=(Min=4000.000000,Max=4000.000000) //10mm Super
		WaterTraceRange=1500.0
		DecayRange=(Min=800.0,Max=4000.0)
		Damage=50.0
		HeadMult=2.2
		LimbMult=0.6
		PenetrationEnergy=9.000000
		PenetrateForce=35
		PDamageFactor=0.6
		WallPDamageFactor=0.4
		SpreadMode=FSM_Rectangle
		FlashScaleFactor=0.850000
		FireSound=(Sound=SoundGroup'BW_Core_WeaponSound.Pistol.RS8-HFire',Volume=1.500000)
		Recoil=1000.000000
		Chaos=0.080000
		Inaccuracy=(X=11,Y=11)
	End Object

	Begin Object Class=FireParams Name=RealisticPrimaryFireParams_Heavy
		FireInterval=0.250000
		BurstFireRateFactor=1.00
		FireAnimRate=1.500000	
	FireEffectParams(0)=InstantEffectParams'RealisticPrimaryEffectParams_Heavy'
	End Object
		
	//=================================================================
	// SECONDARY FIRE
	//=================================================================	
	
	Begin Object Class=FireEffectParams Name=RealisticSecondaryEffectParams
		FireSound=(Volume=1.000000,Radius=255.000000,Pitch=1.000000,bNoOverride=True)
		Recoil=0.0
		Chaos=-1.0
		BotRefireRate=0.300000
        EffectString="Laser sight"
	End Object
		
	Begin Object Class=FireParams Name=RealisticSecondaryFireParams
		TargetState="Laser"
		FireInterval=0.700000
		AmmoPerFire=0
		BurstFireRateFactor=1.00
	FireEffectParams(0)=FireEffectParams'RealisticSecondaryEffectParams'
	End Object
	
	//Scope
	Begin Object Class=FireEffectParams Name=RealisticSecondaryEffectParams_Scope
		BotRefireRate=0.300000
	End Object
	
	Begin Object Class=FireParams Name=RealisticSecondaryFireParams_Scope
		TargetState="Scope"
		FireInterval=0.200000
		AmmoPerFire=0
		FireEffectParams(0)=FireEffectParams'RealisticSecondaryEffectParams_Scope'
	End Object	
	
	//Stab
	Begin Object Class=RS8Params_SecondaryEffect_melee Name=RealisticSecondaryEffectParams_TacKnife
		Damage=46.0
	End Object
	
	Begin Object Class=FireParams Name=RealisticSecondaryFireParams_TacKnife
		AmmoPerFire=0
		BurstFireRateFactor=1.00
		FireAnim="Stab"
		FireEffectParams(0)=MeleeEffectParams'RealisticSecondaryEffectParams_TacKnife'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=RealisticRecoilParams
		XCurve=(Points=(,(InVal=1.000000,OutVal=1.000000)))
		PitchFactor=0.500000
		YawFactor=0.100000
		XRandFactor=0.400000
		YRandFactor=0.400000
		MaxRecoil=1536.000000
		DeclineTime=0.400000
		DeclineDelay=0.120000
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
		AimSpread=(Min=512,Max=1024)
		AimAdjustTime=0.400000
		CrouchMultiplier=0.820000
		ADSMultiplier=0.700000
		AimDamageThreshold=300
		ViewBindFactor=0.050000
		SprintChaos=0.400000
		SprintOffSet=(Pitch=-4608,Yaw=-512)
		JumpChaos=0.025000
		JumpOffSet=(Pitch=1000,Yaw=-500)
		FallingChaos=0.400000
		ChaosDeclineTime=0.600000
		ChaosSpeedThreshold=800.000000
		ChaosTurnThreshold=1000000.000000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=RS8Params_Layout Name=RealisticParams
		//Layout core
		LayoutName=".40 Suppressed"
		AllowedCamos(3)=3
		AllowedCamos(4)=4
		//ADS
		SightMoveSpeedFactor=0.500000
		SightingTime=0.12
		SightOffset=(X=-43,Y=-1.4,Z=13.4)
		SightPivot=(Pitch=-200,Roll=-1050)
		//Stats
		PlayerSpeedFactor=1.100000
		InventorySize=3
		WeaponPrice=750
		MagAmmo=14
		bMagPlusOne=True
		ViewOffset=(X=20.00,Y=10.00,Z=-8.00)
		WeaponName="RS8 .40 Handgun"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
	End Object
	
	Begin Object Class=RS8Params_Layout Name=RealisticParams_TacKnife
		//Layout core
		LayoutName=".40 Tac Knife"
		AltFireHint="Stab"
		SpecialHint="Laser sight on/off"
		LayoutTags="tacknife"
		AllowedCamos(3)=3
		AllowedCamos(4)=4
		//Attachments
		LayoutMesh=SkeletalMesh'BW_Core_WeaponAnim.RS8Melee_FPm'
		ViewOffset=(X=20.00,Y=10.00,Z=-8.00)
		//ADS
		SightMoveSpeedFactor=0.500000
		SightingTime=0.12
		SightOffset=(X=-30,Y=0.26,Z=3.5)
		SightPivot=(Pitch=0,Roll=0)
		bAdjustHands=false
		RootAdjust=(Yaw=0,Pitch=0)
		WristAdjust=(Yaw=0,Pitch=0)
		//Stats
		bDualBlocked=true
		PlayerSpeedFactor=1.100000
		InventorySize=3
		WeaponPrice=750
		MagAmmo=14
		bMagPlusOne=True
		WeaponName="RS8 .40 Handgun (Tac Knife)"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams_TacKnife'
	End Object
	
	Begin Object Class=RS8Params_Layout Name=RealisticParams_10mm
		//Layout core
		LayoutName="10mm RDS"
		SpecialHint="-"
		LayoutTags="comp"
		WeaponPrice=750
		//Attachments
		LayoutMesh=SkeletalMesh'BW_Core_WeaponAnim.RS8Heavy_FPm'
		ViewOffset=(X=0.000000,Y=10.000000,Z=-10.000000)
		AllowedCamos(0)=5
		AllowedCamos(1)=6
		AllowedCamos(2)=7
		//ADS
		SightMoveSpeedFactor=0.500000
		SightingTime=0.120000
		SightOffset=(X=0,Y=-2,Z=21.8)
		SightPivot=(Pitch=0,Roll=-1050)
		//Functions
		PlayerSpeedFactor=1.100000
		InventorySize=3
		MagAmmo=14
		bMagPlusOne=True
		WeaponName="RS8 10mm Handgun (RDS)"
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams_Heavy'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams_Scope'
	End Object
	
	Layouts(0)=WeaponParams'RealisticParams'
	Layouts(1)=WeaponParams'RealisticParams_TacKnife'
	Layouts(2)=WeaponParams'RealisticParams_10mm'
	
//Camos =====================================
}