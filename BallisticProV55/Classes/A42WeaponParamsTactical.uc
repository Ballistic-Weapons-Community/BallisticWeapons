//=============================================================================
// A42WeaponParams
//=============================================================================
class A42WeaponParamsTactical extends A42WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	

    Begin Object Class=A42Params_ProjEffect Name=TacticalProjEffectParams
    	ProjectileClass=Class'BallisticProV55.A42Projectile'
        Speed=4000.000000
        MaxSpeed=10000.000000
        Damage=45.000000
        HeadMult=2.5
        LimbMult=0.75
	    MuzzleFlashClass=Class'BallisticProV55.A42FlashEmitter'
	    Recoil=96.000000
	    FireSound=(Sound=Sound'BW_Core_WeaponSound.A42.A42-Fire',Volume=0.700000)
    End Object

    Begin Object Class=FireParams Name=TacticalProjFireParams
        FireInterval=0.155
        FireEndAnim=
		AimedFireAnim="Fire"
        FireEffectParams(0)=ProjectileEffectParams'TacticalProjEffectParams'
    End Object

	//Triple Shot
    Begin Object Class=A42Params_ProjEffect Name=TacticalProjEffectParams_Tri
    	ProjectileClass=Class'BallisticProV55.A42ProjectileBal'
        MaxSpeed=10000.000000
        Damage=30.000000
        HeadMult=2.5
        LimbMult=0.75
        MaxDamageGainFactor=0.15
	    MuzzleFlashClass=Class'BallisticProV55.A42FlashEmitterBal'
	    Recoil=280.000000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.A42.A42-Fire',Volume=0.750000,Pitch=1.10000)
    End Object

    Begin Object Class=FireParams Name=TacticalProjFireParams_Tri
		TargetState="SpreadShot"
		FireInterval=0.240000
        FireEndAnim=
		AimedFireAnim="Fire"
        FireEffectParams(0)=ProjectileEffectParams'TacticalProjEffectParams_Tri'
    End Object

    //=================================================================
    // SECONDARY FIRE
    //=================================================================	

    Begin Object Class=A42Params_BeamEffect Name=TacticalBeamEffectParams
    	MuzzleFlashClass=Class'BallisticProV55.A42FlashEmitter'
        HeadMult=2
        LimbMult=0.75
    End Object

    Begin Object Class=FireParams Name=TacticalBeamFireParams
        AmmoPerFire=7
        FireAnim="SecFire"
	    FireInterval=0.300000
        FireEffectParams(0)=InstantEffectParams'TacticalBeamEffectParams'
    End Object

	//Red beam for the Elite layout
    Begin Object Class=A42Params_BeamEffect Name=TacticalBeamEffectParams_Tri
    	MuzzleFlashClass=Class'BallisticProV55.A42FlashEmitterBal'
        HeadMult=2
        LimbMult=0.75
    End Object

    Begin Object Class=FireParams Name=TacticalBeamFireParams_Tri
        AmmoPerFire=7
        FireAnim="SecFire"
	    FireInterval=0.300000
        FireEffectParams(0)=InstantEffectParams'TacticalBeamEffectParams_Tri'
    End Object

    //=================================================================
	// RECOIL
	//=================================================================

    Begin Object Class=RecoilParams Name=TacticalRecoilParams
        XCurve=(Points=(,(InVal=0.100000),(InVal=0.200000,OutVal=0.05000),(InVal=0.400000,OutVal=0.0800000),(InVal=0.600000,OutVal=0.0200000),(InVal=0.700000,OutVal=0.1),(InVal=1.000000,OutVal=0.000000)))
        YCurve=(Points=(,(InVal=0.100000,OutVal=0.100000),(InVal=0.200000,OutVal=0.200000),(InVal=0.400000,OutVal=0.350000),(InVal=0.550000,OutVal=0.550000),(InVal=0.700000,OutVal=0.750000),(InVal=1.000000,OutVal=1.0)))
		XRandFactor=0.1
		YRandFactor=0.1
		ViewBindFactor=0.5
		ClimbTime=0.03
        DeclineDelay=0.195
		DeclineTime=0.75
		CrouchMultiplier=1
        HipMultiplier=1
		MaxMoveMultiplier=1.25
    End Object

    //=================================================================
	// AIM
	//=================================================================

    Begin Object Class=AimParams Name=TacticalAimParams
		ADSViewBindFactor=0.00
		ADSMultiplier=0.35
		AimAdjustTime=0.50
        AimSpread=(Min=128,Max=512)
		SprintOffset=(Pitch=-2048,Yaw=-1024)
        ChaosDeclineTime=0.450000
        ChaosSpeedThreshold=300
    End Object

    //=================================================================
	// BASIC PARAMS
	//=================================================================	

    Begin Object Class=A42Params_Layout Name=TacticalParams
		//Layout
		//Visual
		//Stats
		bDualBlocked=True
        SightMoveSpeedFactor=0.6
        DisplaceDurationMult=0.5
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
        FireParams(0)=FireParams'TacticalProjFireParams'
        AltFireParams(0)=FireParams'TacticalBeamFireParams'
    End Object 

    Begin Object Class=A42Params_Layout Name=TacticalParams_Tri
		//Layout core
		LayoutName="Elite"
		LayoutTags="elite"
		Weight=10
		//Visual
		AllowedCamos(0)=1
		//Stats
		bDualBlocked=True
        SightMoveSpeedFactor=0.6
        DisplaceDurationMult=0.5
        RecoilParams(0)=RecoilParams'TacticalRecoilParams'
        AimParams(0)=AimParams'TacticalAimParams'
        FireParams(0)=FireParams'TacticalProjFireParams_Tri'
        AltFireParams(0)=FireParams'TacticalBeamFireParams_Tri'
    End Object 
    Layouts(0)=WeaponParams'TacticalParams'
    Layouts(1)=WeaponParams'TacticalParams_Tri'
	
	//Camos =========================================
	Begin Object Class=WeaponCamo Name=A42_Green
		Index=2
		CamoName="Green"
		Weight=30
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.A42Camos.A512_ExpShine",Index=1,AIndex=0,PIndex=0)
	End Object
	
	//Camos(2)=WeaponCamo'A42_Green'
}