class FM13WeaponParamsArena extends BallisticWeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	Begin Object Class=FM13Params_PrimaryEffect Name=ArenaPrimaryEffectParams_Flame
		TraceRange=(Min=3072.000000,Max=3072.000000)
		RangeAtten=0.15000
		TraceCount=10
		TracerClass=Class'BWBP_OP_Pro.TraceEmitter_ShotgunFlame'
		ImpactManager=Class'BWBP_SKC_Pro.IM_ShellHE'
		Damage=10
		HeadMult=2.0f
        LimbMult=0.75f
		MuzzleFlashClass=Class'BWBP_OP_Pro.FM13FlashEmitter'
		FlashScaleFactor=1.000000
		Recoil=768.000000
		Chaos=0.30000
		BotRefireRate=0.7
		SpreadMode=FSM_Rectangle
		Inaccuracy=(X=200,Y=200)
		FireSound=(Sound=Sound'BWBP_OP_Sounds.FM13.FM13-Fire',Volume=1.300000)
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams_Flame
		FireInterval=0.85
		FireAnim="FireCombined"
		FireEndAnim=
		AimedFireAnim="FireCombinedSight"
		FireAnimRate=0.9	
		TargetState="FireFromImpact"
		FireEffectParams(0)=ShotgunEffectParams'ArenaPrimaryEffectParams_Flame'
	End Object
	
	//Shot
	Begin Object Class=FM13Params_PrimaryEffect Name=ArenaPrimaryEffectParams
		TraceRange=(Min=3048.000000,Max=3048.000000)
        DecayRange=(Min=1000,Max=3000)
		RangeAtten=0.2
		TraceCount=10
		TracerClass=Class'BallisticProV55.TraceEmitter_Shotgun'
		ImpactManager=Class'BallisticProV55.IM_BigBullet'
		Damage=20
		MuzzleFlashClass=Class'BallisticProV55.MRS138FlashEmitter_C'
		Recoil=1800.000000
		Chaos=0.400000
		BotRefireRate=0.7
		Inaccuracy=(X=512,Y=512)
		FireSound=(Sound=Sound'BWBP_OP_Sounds.FM13.FM13-FireStrong',Volume=3.300000)
	End Object

	Begin Object Class=FireParams Name=ArenaPrimaryFireParams
		FireInterval=0.85
		FireAnim="FireCombined"
		FireEndAnim=
		AimedFireAnim="FireCombinedSight"
		FireAnimRate=0.9
		FireEffectParams(0)=ShotgunEffectParams'ArenaPrimaryEffectParams'
	End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	//Fuel
	Begin Object Class=FM13Params_SecondaryEffect Name=ArenaSecondaryEffectParams
		ProjectileClass=Class'BWBP_OP_Pro.FM13Grenade'
	End Object

	Begin Object Class=FM13Params_SecondaryFire Name=ArenaSecondaryFireParams
	FireEffectParams(0)=ProjectileEffectParams'ArenaSecondaryEffectParams'
	End Object
	
	//Cluster
	Begin Object Class=FM13Params_SecondaryEffect Name=ArenaSecondaryEffectParams_Cluster
		ProjectileClass=Class'BWBP_OP_Pro.FM13FlakGrenade'
	End Object

	Begin Object Class=FM13Params_SecondaryFire Name=ArenaSecondaryFireParams_Cluster
	FireEffectParams(0)=ProjectileEffectParams'ArenaSecondaryEffectParams_Cluster'
	End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=ArenaRecoilParams
		MaxRecoil=1892
		ViewBindFactor=0.25
		XCurve=(Points=(,(InVal=0.200000,OutVal=0.10000),(InVal=0.350000,OutVal=0.13000),(InVal=0.550000,OutVal=0.230000),(InVal=0.800000,OutVal=0.35000),(InVal=1.000000,OutVal=0.45)))
		YCurve=(Points=(,(InVal=0.150000,OutVal=0.150000),(InVal=0.40000,OutVal=0.50000),(InVal=0.600000,OutVal=0.700000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.100000
		YRandFactor=0.100000
		DeclineTime=0.500000
		DeclineDelay=0.75
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=ArenaAimParams
		ADSMultiplier=0.5
		SprintOffSet=(Pitch=-1000,Yaw=-2048)
		AimSpread=(Min=16,Max=128)
        ChaosSpeedThreshold=550.000000
		ChaosDeclineTime=0.750000
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=FM13Params_Layout Name=ArenaParams_Flame
		//Layout core
		LayoutName="Dragon's Breath"
		//ADS
		SightMoveSpeedFactor=0.9
		//Stats
		ViewOffset=(X=-9.000000,Y=5.000000,Z=-25.000000)
		SightOffset=(X=10.000000,Y=-0.100000,Z=27.000000)
		MagAmmo=6
        InventorySize=6
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
		AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams_Flame'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams'
	End Object
	
	Begin Object Class=FM13Params_Layout Name=ArenaParams
		//Layout core
		LayoutName="8 Gauge Shot"
		AltFireHint="Load/fire flak shell"
		LayoutTags="8Gauge"
		//Model
		WeaponMaterialSwaps(0)=(Material=Texture'BWBP_OP_Tex.FM13.FM13-ShellHeavy',Index=3,AIndex=-1)
		WeaponMaterialSwaps(1)=(Material=Texture'BWBP_OP_Tex.FM13.FM13-ShellFlak',Index=4,AIndex=-1)
		//ADS
		SightMoveSpeedFactor=0.9
		//Stats
		ViewOffset=(X=-9.000000,Y=5.000000,Z=-25.000000)
		SightOffset=(X=10.000000,Y=-0.100000,Z=27.000000)
		MagAmmo=4
        InventorySize=6
		RecoilParams(0)=RecoilParams'ArenaRecoilParams'
		AimParams(0)=AimParams'ArenaAimParams'
		FireParams(0)=FireParams'ArenaPrimaryFireParams'
		AltFireParams(0)=FireParams'ArenaSecondaryFireParams_Cluster'
	End Object
	
	Layouts(0)=WeaponParams'ArenaParams_Flame'
	Layouts(1)=WeaponParams'ArenaParams'
}