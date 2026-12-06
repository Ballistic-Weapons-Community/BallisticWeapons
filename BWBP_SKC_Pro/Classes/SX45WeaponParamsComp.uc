class SX45WeaponParamsComp extends SX45WeaponParams;

defaultproperties
{

	//=================================================================
	// FIRE PARAMS WEAPON MODE 0 - STANDARD
	//=================================================================	
	
	Begin Object Class=SX45Params_StandardPrimaryEffect Name=ArenaStandardPrimaryEffectParams
		DecayRange=(Min=788,Max=1838)
		RangeAtten=0.67
		Damage=25
		HeadMult=2.00
		MuzzleFlashClass=Class'BWBP_SKC_Pro.SX45FlashEmitter'
		FireSound=(Sound=SoundGroup'BWBP_SKC_Sounds.SX45.SX45-Fire',Volume=1.700000)
		Recoil=256.000000
	End Object

	Begin Object Class=FireParams Name=ArenaStandardPrimaryFireParams
		FireInterval=0.2000
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1	
	FireEffectParams(0)=InstantEffectParams'ArenaStandardPrimaryEffectParams'
	End Object
	
	//Supp
	Begin Object Class=SX45Params_StandardPrimaryEffect Name=ArenaStandardPrimaryEffectParams_Supp
		DecayRange=(Min=788,Max=1838)
		RangeAtten=0.67
		Damage=25
		HeadMult=2.00
		MuzzleFlashClass=Class'BallisticProV55.XK2SilencedFlash' //
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.SX45.SX45-FireSupp',Volume=2.300000,Radius=64.000000,batten=false) //
		Recoil=200.000000
	End Object

	Begin Object Class=FireParams Name=ArenaStandardPrimaryFireParams_Supp
		FireInterval=0.2000
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1	
	FireEffectParams(0)=InstantEffectParams'ArenaStandardPrimaryEffectParams_Supp'
	End Object
		
	//=================================================================
	// FIRE PARAMS WEAPON MODE 1 - CRYOGENIC
	//=================================================================	
	
	Begin Object Class=SX45Params_CryoPrimaryEffect Name=ArenaCryoPrimaryEffectParams
		DecayRange=(Min=788,Max=1838)
		RangeAtten=0.67
		Damage=35
		HeadMult=2.00
		LimbMult=0.75f
		FlashScaleFactor=0.06
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.SX45.SX45-FrostFire',Volume=1.200000)
		Recoil=256.000000
	End Object

	Begin Object Class=FireParams Name=ArenaCryoPrimaryFireParams
		FireInterval=0.275
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1	
	FireEffectParams(0)=InstantEffectParams'ArenaCryoPrimaryEffectParams'
	End Object
	
	//=================================================================
	// FIRE PARAMS WEAPON MODE 2 - RADIATION
	//=================================================================	
	
	Begin Object Class=SX45Params_RadPrimaryEffect Name=ArenaRadPrimaryEffectParams
		DecayRange=(Min=788,Max=1838)
		RangeAtten=0.67
		Damage=26
		HeadMult=2.00
		LimbMult=0.75f
		FlashScaleFactor=2.5
		FireSound=(Sound=Sound'BWBP_SKC_Sounds.SX45.SX45-RadFire',Volume=1.200000)
		Recoil=128.000000
	End Object

	Begin Object Class=FireParams Name=ArenaRadPrimaryFireParams
		FireInterval=0.275
		FireEndAnim=
		AimedFireAnim="SightFire"
		FireAnimRate=1	
	FireEffectParams(0)=InstantEffectParams'ArenaRadPrimaryEffectParams'
	End Object

    //=================================================================
    // SECONDARY FIRE
    //=================================================================		
	
	//Amp
	Begin Object Class=FireEffectParams Name=ArenaSecondaryEffectParams
		BotRefireRate=0.300000
	End Object
	
	Begin Object Class=FireParams Name=ArenaSecondaryFireParams
		FireInterval=0.200000
		AmmoPerFire=0
		FireEffectParams(0)=FireEffectParams'ArenaSecondaryEffectParams'
	End Object		
	
	//Scope
	Begin Object Class=FireEffectParams Name=ArenaSecondaryEffectParams_Scope
		BotRefireRate=0.300000
	End Object
	
	Begin Object Class=FireParams Name=ArenaSecondaryFireParams_Scope
		TargetState="Scope"
		FireInterval=0.200000
		AmmoPerFire=0
		FireEffectParams(0)=FireEffectParams'ArenaSecondaryEffectParams_Scope'
	End Object	

	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ArenaRecoilParams
		ViewBindFactor=0.6
		XRandFactor=0.05
		YRandFactor=0.05
		ClimbTime=0.05
		DeclineDelay=0.200000
		DeclineTime=0.500000
		CrouchMultiplier=1
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		AimAdjustTime=0.450000
		ChaosDeclineTime=0.450000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=SX45Params_Layout Name=ArenaParams_Irons
		//Layout core
		LayoutName="Iron Sights"
		//Attachments
		WeaponMaterialSwaps(0)=(Material=Texture'BW_Core_WeaponTex.Misc.Invisible',Index=2,PIndex=1)
		WeaponMaterialSwaps(1)=(Material=Texture'BW_Core_WeaponTex.Misc.Invisible',Index=3,PIndex=2)
		//Functions
		ViewOffset=(X=8,Y=8,Z=-6)
		DisplaceDurationMult=0.33
		SightMoveSpeedFactor=0.9
		SightingTime=0.200000
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
		AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaStandardPrimaryFireParams'
		FireParams(1)=FireParams'ArenaCryoPrimaryFireParams'
		FireParams(2)=FireParams'ArenaRadPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
	End Object

	Begin Object Class=SX45Params_Layout Name=ArenaParams_RDS
		//Layout core
		LayoutName="RDS"
		Weight=30
		//Attachments
		//Functions
		ViewOffset=(X=8,Y=8,Z=-6)
		DisplaceDurationMult=0.33
		SightingTime=0.200000
		SightMoveSpeedFactor=0.9
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
		AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaStandardPrimaryFireParams'
		FireParams(1)=FireParams'ArenaCryoPrimaryFireParams'
		FireParams(2)=FireParams'ArenaRadPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
	End Object
	
	Begin Object Class=SX45Params_Layout Name=ArenaParams_Supp
		//Layout core
		LayoutName="Suppressed"
		LayoutTags="no_amp"
		//Attachments
		GunAugments(0)=(GunAugmentClass=class'BallisticProV55.Augment_SuppressorOsprey',BoneName="tip",Scale=0.08,AugmentOffset=(X=-2,Y=0.2),AugmentRot=(Pitch=0,Roll=16384,Yaw=32768))
		//ADS
		SightMoveSpeedFactor=0.9
		SightingTime=0.200000
		//Functions
		ViewOffset=(X=8,Y=8,Z=-6)
		DisplaceDurationMult=0.33
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
		AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaStandardPrimaryFireParams_Supp'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams_Scope'
	End Object

	Layouts(0)=WeaponParams'ArenaParams_Irons'
	Layouts(1)=WeaponParams'ArenaParams_Supp'
	//Layouts(1)=WeaponParams'ArenaParams_RDS'  // downgrade
	
	//Camos =====================================
}