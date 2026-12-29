class AK490WeaponParamsTactical extends AK490WeaponParams;

static simulated function SetAttachmentParams(BallisticAttachment BWA)
{
	BWA.ModeInfos[0].TracerChance = 0;
}

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=AK490Params_PrimaryEffect Name=TacticalPrimaryEffectParams
        DecayRange=(Min=1838,Max=5250) // 35-100m
		RangeAtten=0.67
		Damage=45 // 7.62 short
        HeadMult=3.25
        LimbMult=0.75
        PenetrationEnergy=48
		Inaccuracy=(X=32,Y=32)
		MuzzleFlashClass=Class'AK490FlashEmitter'
		FlashScaleFactor=1.1
		Recoil=250.000000
		Chaos=0.04000
		FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.AK47.AK47-Fire',Volume=1.500000,Slot=SLOT_Interact,bNoOverride=False)
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams
		AimedFireAnim="SightFire"
		FireInterval=0.11000
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams'
	End Object
	
	//Long Barrel
	Begin Object Class=AK490Params_PrimaryEffect Name=TacticalPrimaryEffectParams_HB
        DecayRange=(Min=1838,Max=5250) // 35-100m
		RangeAtten=0.67
		Damage=45 // 7.62 short
        HeadMult=3.25
        LimbMult=0.75
        PenetrationEnergy=48
		Inaccuracy=(X=24,Y=24) //-
		MuzzleFlashClass=Class'BallisticProV55.M50FlashEmitter' //
		FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.AK47.AK490-Fire',Volume=1.500000,Slot=SLOT_Interact,bNoOverride=False) //
		Recoil=230.000000
		Chaos=0.06000 //+
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams_HB
		AimedFireAnim="SightFire"
		FireInterval=0.13000 //-
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams_HB'
	End Object
	
	//Suppressed
	Begin Object Class=AK490Params_PrimaryEffect Name=TacticalPrimaryEffectParams_S
        DecayRange=(Min=1838,Max=5250) // 35-100m
		RangeAtten=0.67
		Damage=45 // 7.62 short
        HeadMult=3.25
        LimbMult=0.75
        PenetrationEnergy=48
		Inaccuracy=(X=20,Y=20) //--
		MuzzleFlashClass=Class'BallisticProV55.XK2SilencedFlash' //
		FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.AK47.AK490-SilFire',Volume=1.500000,Radius=768.000000,batten=false) //
		Recoil=210.000000 //--
		Chaos=0.08000 //++
	End Object

	Begin Object Class=FireParams Name=TacticalPrimaryFireParams_S
		AimedFireAnim="SightFire"
		FireInterval=0.13000 //-
		FireEndAnim=	
		FireEffectParams(0)=InstantEffectParams'TacticalPrimaryEffectParams_S'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	Begin Object Class=AK490Params_SecondaryEffect_projectile Name=TacticalSecondaryEffectParams
		Damage=75
        HeadMult=3.25
        LimbMult=0.75
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.AK47.AK47-KnifeFire',Volume=0.50000,Radius=32) // stealth
	End Object

	Begin Object Class=FireParams Name=TacticalSecondaryFireParams
		FireInterval=0.650000
		PreFireTime=0.450000
		PreFireAnim="PreKnifeFire"
		FireAnim="KnifeFire"	
		FireEffectParams(0)=ProjectileEffectParams'TacticalSecondaryEffectParams'
	End Object
	
	//Scope
	Begin Object Class=FireEffectParams Name=TacticalSecondaryEffectParams_Scope
		BotRefireRate=0.300000
	End Object
	
	Begin Object Class=FireParams Name=TacticalSecondaryFireParams_Scope
		TargetState="Scope"
		FireInterval=0.200000
		AmmoPerFire=0
		FireEffectParams(0)=FireEffectParams'TacticalSecondaryEffectParams_Scope'
	End Object	
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=TacticalRecoilParams
		ViewBindFactor=0.25
		ADSViewBindFactor=0.7
		EscapeMultiplier=1.25
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.05000),(InVal=0.200000,OutVal=0.060000),(InVal=0.300000,OutVal=0.10000),(InVal=0.400000,OutVal=0.150000),(InVal=0.5,OutVal=0.170000),(InVal=0.65000000,OutVal=0.100000),(InVal=0.75000000,OutVal=0.05000),(InVal=1.000000,OutVal=0.080000)))
		YCurve=(Points=(,(InVal=0.200000,OutVal=0.170000),(InVal=0.300000,OutVal=0.35000),(InVal=0.600000,OutVal=0.650000),(InVal=0.800000,OutVal=0.750000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.1
		YRandFactor=0.1
		MaxRecoil=6144
		ClimbTime=0.04
		DeclineDelay=0.15
		DeclineTime=1.25
		CrouchMultiplier=0.85
		HipMultiplier=1.25
		MaxMoveMultiplier=2.5
	End Object

	Begin Object Class=RecoilParams Name=TacticalRecoilParams_Scope
		ViewBindFactor=0.25
		ADSViewBindFactor=1.0 //
		EscapeMultiplier=1.00 //
		XCurve=(Points=(,(InVal=0.100000,OutVal=0.05000),(InVal=0.200000,OutVal=0.060000),(InVal=0.300000,OutVal=0.10000),(InVal=0.400000,OutVal=0.150000),(InVal=0.5,OutVal=0.170000),(InVal=0.65000000,OutVal=0.100000),(InVal=0.75000000,OutVal=0.05000),(InVal=1.000000,OutVal=0.080000)))
		YCurve=(Points=(,(InVal=0.200000,OutVal=0.170000),(InVal=0.300000,OutVal=0.35000),(InVal=0.600000,OutVal=0.650000),(InVal=0.800000,OutVal=0.750000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.1
		YRandFactor=0.1
		MaxRecoil=6144
		ClimbTime=0.04
		DeclineDelay=0.15
		DeclineTime=1.25
		CrouchMultiplier=0.85
		HipMultiplier=1.30 //
		MaxMoveMultiplier=2.5
	End Object
	
	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=TacticalAimParams
		ADSViewBindFactor=0
		ADSMultiplier=0.35
		AimAdjustTime=0.6
		AimSpread=(Min=256,Max=1024)
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ChaosDeclineTime=1.250000
		ChaosSpeedThreshold=300
	End Object

	Begin Object Class=AimParams Name=TacticalAimParams_Scope
		ADSViewBindFactor=1
		ADSMultiplier=0.7
		AimAdjustTime=0.6
		AimSpread=(Min=256,Max=1024)
		SprintOffset=(Pitch=-2048,Yaw=-2048)
		ChaosDeclineTime=1.250000
		ChaosSpeedThreshold=300
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

	Begin Object Class=WeaponParams Name=TacticalParams
		//Layout core
		Weight=30
		LayoutName="Carbine"
		//Visual
		SightOffset=(X=-6.500000,Y=0.02,Z=2.55)
		SightPivot=(Pitch=64)
		// ADS handling
        SightMoveSpeedFactor=0.6
		SightingTime=0.32
		//Function
		InventorySize=7
		DisplaceDurationMult=1
		MagAmmo=25
		WeaponName="AK-490U Battle Rifle"
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams'
    End Object 

	Begin Object Class=WeaponParams Name=TacticalParams_Supp
		//Layout core
		Weight=5
		LayoutName="Suppressed"
		LayoutTags="no_knife"
		//Visual
		LayoutMesh=SkeletalMesh'BWBP_SKC_Anim.AKM490_FPm'
		WeaponBoneScales(0)=(BoneName="Mount",Slot=50,Scale=0f)
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_SuppressorAK',BoneName="Muzzle",AugmentOffset=(x=0,y=-0.5,z=0),Scale=0.075,AugmentRot=(Pitch=32768,Roll=-16384,Yaw=0))
		SightOffset=(X=0.000000,Y=0.00000,Z=2.20000)
		SightPivot=(Pitch=0)
		// ADS handling
        SightMoveSpeedFactor=0.6
		SightingTime=0.35
		//Function
		InventorySize=7
		DisplaceDurationMult=1
		MagAmmo=25
		WeaponName="AKM-490 Battle Rifle (Supp)"
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams_S'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams_Scope'
    End Object 

	Begin Object Class=WeaponParams Name=TacticalParams_Holo
		//Layout core
		Weight=5
		LayoutName="Holosight"
		LayoutTags="no_knife"
		//Visual
		LayoutMesh=SkeletalMesh'BWBP_SKC_Anim.AKM490_FPm'
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_ReflexRU',BoneName="Muzzle",Scale=0.05,AugmentOffset=(x=-30,y=-3.8,z=-0.2),AugmentRot=(Pitch=32768,Roll=-16384,Yaw=0))
		SightOffset=(X=0.000000,Y=-0.270000,Z=5.8000)
		// ADS handling
        SightMoveSpeedFactor=0.6
		SightingTime=0.35
		//Function
		InventorySize=7
		DisplaceDurationMult=1
		MagAmmo=25
		WeaponName="AKM-490 Battle Rifle (Holo)"
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
		FireParams(0)=FireParams'TacticalPrimaryFireParams_HB'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams_Scope'
    End Object 

	Begin Object Class=WeaponParams Name=TacticalParams_Scope
		//Layout core
		Weight=5
		LayoutName="3X Scope"
		LayoutTags="no_knife"
		//Visual
		LayoutMesh=SkeletalMesh'BWBP_SKC_Anim.AKM490_FPm'
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_4XScope',BoneName="Muzzle",Scale=0.07,AugmentOffset=(x=-26,y=-3.6,z=-0.1),AugmentRot=(Pitch=32768,Roll=-16384,Yaw=0))
		SightOffset=(X=3.000000,Y=-0.100000,Z=5.000000)
		SightPivot=(Pitch=64)
		ScopeViewTex=Texture'BWBP_SKC_Tex.VSK.VSKScopeView'
		// Zoom
		ZoomType=ZT_Fixed
		MaxZoom=3
		// ADS handling
        SightMoveSpeedFactor=0.35
		SightingTime=0.45 //+.1
		//Function
		InventorySize=7
		DisplaceDurationMult=1
		MagAmmo=25
		WeaponName="AKM-490 Battle Rifle (3X)"
        RecoilParams(0)=RecoilParams'TacticalRecoilParams_Scope'
        AimParams(0)=AimParams'TacticalAimParams_Scope'
		FireParams(0)=FireParams'TacticalPrimaryFireParams_HB'
		AltFireParams(0)=FireParams'TacticalSecondaryFireParams_Scope'
    End Object 
	
    Layouts(0)=WeaponParams'TacticalParams'
    Layouts(1)=WeaponParams'TacticalParams_Supp'
    Layouts(2)=WeaponParams'TacticalParams_Holo'
    //Layouts(3)=WeaponParams'TacticalParams_Scope'
	
	//Camos =====================================
}