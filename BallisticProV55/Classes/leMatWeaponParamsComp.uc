class leMatWeaponParamsComp extends leMatWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	Begin Object Class=leMatParams_PrimaryEffect Name=ArenaPrimaryEffectParams
        DecayRange=(Min=788,Max=1838)
		RangeAtten=0.5
		Damage=38
		Recoil=800.000000
		Chaos=0.0400000
		WarnTargetPct=0.35
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams
		FireInterval=0.32
		FireEndAnim=
		//AimedFireAnim="SightFire"
		FireAnimRate=1.5	
		FireEffectParams(0)=InstantEffectParams'ArenaPrimaryEffectParams'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	//Shot
	Begin Object Class=leMatParams_SecondaryEffect Name=ArenaSecondaryEffectParams
		TraceRange=(Min=2500.000000,Max=2500.000000)
        DecayRange=(Min=788,Max=1838)
		RangeAtten=0.5
		TraceCount=10
		Damage=7
		Recoil=1536.000000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.leMat.LM-SecFire',Volume=1.300000)
	End Object

	Begin Object Class=leMatParams_SecondaryFire Name=ArenaSecondaryFireParams
		FireInterval=None
		FireEffectParams(0)=ShotgunEffectParams'ArenaSecondaryEffectParams'
	End Object
	
	//Slug
	Begin Object Class=leMatParams_SecondaryEffect Name=ArenaSecondaryEffectParams_Slug
		TraceRange=(Min=2500.000000,Max=2500.000000)
        DecayRange=(Min=1050,Max=3150) // 20-60m
		RangeAtten=0.5
		Damage=60
		Recoil=1024.000000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.leMat.LM-SecFireSlug',Volume=1.500000)
	End Object

	Begin Object Class=leMatParams_SecondaryFire Name=ArenaSecondaryFireParams_Slug
		FireInterval=None
		FireEffectParams(0)=ShotgunEffectParams'ArenaSecondaryEffectParams_Slug'
	End Object
	
	//Decoy
	Begin Object Class=leMatParams_SecondaryEffect Name=ArenaSecondaryEffectParams_Decoy
		TraceRange=(Min=3150.000000,Max=3150.000000)
        DecayRange=(Min=1050,Max=3150) // 20-60m
		RangeAtten=0.5
		TracerClass=None //
		ImpactManager=Class'BallisticProV55.IM_Decoy' //
		Damage=35
        HeadMult=3.25
        LimbMult=0.75
		Recoil=256.000000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.OA-SMG.OA-SMG_FireDart',Volume=0.700000,Radius=48.000000,batten=false)
	End Object

	Begin Object Class=leMatParams_SecondaryFire Name=ArenaSecondaryFireParams_Decoy
		FireInterval=None
		FireEffectParams(0)=ShotgunEffectParams'ArenaSecondaryEffectParams_Decoy'
	End Object

	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ArenaRecoilParams
		ViewBindFactor=0.6
		XCurve=(Points=((InVal=0.0,OutVal=0.0),(InVal=0.2,OutVal=0.03),(InVal=0.36,OutVal=0.07),(InVal=0.62,OutVal=0.09),(InVal=0.6,OutVal=0.11),(InVal=1,OutVal=0.15)))
		XRandFactor=0.150000
		YRandFactor=0.150000
		ClimbTime=0.08
		DeclineTime=0.5
		DeclineDelay=0.25
		CrouchMultiplier=1
	End Object
	
	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		ADSMultiplier=2
		ChaosDeclineTime=0.450000
	End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================	

    Begin Object Class=leMatParams_Layout Name=ArenaParams
		LayoutName="20ga Shot"
		Weight=30
		
        CockAnimRate=1.250000
		ReloadAnimRate=1.250000
        DisplaceDurationMult=0.5
        SightingTime=0.200000
		SightMoveSpeedFactor=0.9
        InventorySize=2
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
        FireParams(0)=FireParams'ArenaPrimaryFireParams'
        AltFireParams(0)=FireParams'ArenaSecondaryFireParams';
    End Object 

    Begin Object Class=leMatParams_Layout Name=ArenaParams_Slug
		LayoutName="20ga Slug"
		AltFireHint="Shotgun slug"
		LayoutTags="slug"
		Weight=10
		
        CockAnimRate=1.250000
		ReloadAnimRate=1.250000
        DisplaceDurationMult=0.5
        SightingTime=0.200000
		SightMoveSpeedFactor=0.9
        InventorySize=2
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
        FireParams(0)=FireParams'ArenaPrimaryFireParams'
        AltFireParams(0)=FireParams'ArenaSecondaryFireParams_Slug';
    End Object 

    Begin Object Class=leMatParams_Layout Name=ArenaParams_Decoy
		LayoutName="Noisemaker"
		AltFireHint="Decoy shell"
		LayoutTags="decoy"
		Weight=5
		
        CockAnimRate=1.250000
		ReloadAnimRate=1.250000
        DisplaceDurationMult=0.5
        SightingTime=0.200000
		SightMoveSpeedFactor=0.9
        InventorySize=2
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
        FireParams(0)=FireParams'ArenaPrimaryFireParams'
        AltFireParams(0)=FireParams'ArenaSecondaryFireParams_Decoy';
    End Object 
	
    Layouts(0)=WeaponParams'ArenaParams'
    Layouts(1)=WeaponParams'ArenaParams_Slug'
    Layouts(2)=WeaponParams'ArenaParams_Decoy'
	
	//Camos =====================================
}