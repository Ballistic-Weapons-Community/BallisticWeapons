class RCS715WeaponParamsTactical extends RCS715WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	//12ga Buckshot
	Begin Object Class=RCS715Params_PrimaryEffect_shotgun Name=TacticalPrimaryEffectParams
		TraceRange=(Min=4000.000000,Max=6000.000000)
        DecayRange=(Min=788,Max=2363) // 15-45m
		RangeAtten=0.3
		TraceCount=10
		Damage=15
        HeadMult=1.75
        LimbMult=0.85
		PushbackForce=150.000000
		MuzzleFlashClass=Class'BWBP_SKC_Pro.MK781FlashEmitter'
		Recoil=384.000000
		BotRefireRate=0.900000
		Inaccuracy=(X=256,Y=256)
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.M781.M781-Single',Pitch=1.100000,Volume=1.100000)
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams
		FireInterval=0.200000
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=2.50000	
		FireEffectParams(0)=ShotgunEffectParams'TacticalPrimaryEffectParams'
	End Object
	
	//12ga Frag
	Begin Object Class=GrenadeEffectParams Name=TacticalPrimaryEffectParams_Frag
		ProjectileClass=Class'BWBP_OP_Pro.RCS715Slug_HE'
		SpawnOffset=(X=15.000000,Y=10.000000,Z=-9.000000)
		Speed=500.000000
		AccelSpeed=800000.000000
		MaxSpeed=2000000.000000
		bCombinedSplashImpact=true
		Damage=75
        ImpactDamage=25
		PushbackForce=100.000000
		DamageRadius=200.000000
		MomentumTransfer=60000.000000
		MuzzleFlashClass=Class'BWBP_SKC_Pro.MK781FlashEmitter'
		Recoil=768.000000
		Chaos=1.000000
		BotRefireRate=0.5
		WarnTargetPct=0.75	
		FireSound=(Sound=SoundGroup'BWBP_OP_Sounds.RCS.RCS-FireFrag')
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams_Frag
		TargetState="Projectile"
		FireInterval=0.200000
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=2.50000	
	FireEffectParams(0)=ProjectileEffectParams'TacticalPrimaryEffectParams_Frag'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=RCS715Params_SecondaryEffect Name=TacticalSecondaryEffectParams
		Speed=2700.000000
		PushbackForce=180.000000
	End Object

	Begin Object Class=FireParams Name=TacticalSecondaryFireParams
		FireInterval=0.650000
		AmmoPerFire=0
		FireAnim="GLFire"
		FireAnimRate=1.250000	
		FireEffectParams(0)=ProjectileEffectParams'TacticalSecondaryEffectParams'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=TacticalRecoilParams
		ViewBindFactor=0.25
		ADSViewBindFactor=0.7
		EscapeMultiplier=1.4
		XCurve=(Points=(,(InVal=0.200000,OutVal=0.070000),(InVal=0.300000,OutVal=0.150000),(InVal=0.5,OutVal=0.250000),(InVal=0.750000,OutVal=0.30000),(InVal=1.000000,OutVal=0.350000)))
		YCurve=(Points=(,(InVal=0.300000,OutVal=0.5),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.100000
		YRandFactor=0.100000
		MaxRecoil=8192.000000
		ClimbTime=0.05
		DeclineDelay=0.25
		DeclineTime=1.0	
		CrouchMultiplier=0.85
		HipMultiplier=1.5
		MaxMoveMultiplier=2.5
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=TacticalAimParams
		ADSViewBindFactor=0
		ADSMultiplier=0.7
		AimAdjustTime=0.7
		AimSpread=(Min=384,Max=1280)
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		JumpOffset=(Pitch=-1024,Yaw=-1024)
        ChaosSpeedThreshold=300
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=WeaponParams Name=TacticalParams
		//Layout core
		LayoutName="12ga Shot"
		Weight=10
		//Attachments
        WeaponBoneScales(1)=(BoneName="LadderSightHinge",Slot=8,Scale=0f)
        WeaponBoneScales(2)=(BoneName="LadderSight",Slot=9,Scale=0f)
		//ADS
		SightMoveSpeedFactor=0.6
		SightingTime=0.45
		SightOffset=(X=0,Y=0,Z=1.4)
		//Function
		PlayerSpeedFactor=0.95
		InventorySize=6
		DisplaceDurationMult=1
		MagAmmo=15
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 

	Begin Object Class=WeaponParams Name=TacticalParams_Frag
		//Layout core
		LayoutName="12ga Frag"
		Weight=10
		//Attachments
        WeaponBoneScales(1)=(BoneName="RedDotSight",Slot=8,Scale=0f)
		//ADS
		SightMoveSpeedFactor=0.6
		SightingTime=0.45
		SightOffset=(X=0,Y=0,Z=3.4)
		//Function
		PlayerSpeedFactor=0.95
		InventorySize=6
		DisplaceDurationMult=1
		MagAmmo=20 //set to 8 once model changes
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams_Frag'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 
	
    Layouts(0)=WeaponParams'TacticalParams'
    Layouts(1)=WeaponParams'TacticalParams_Frag'
	
	//Camos =====================================
	//Camos(5)=WeaponCamo'RCS_Gold'
}