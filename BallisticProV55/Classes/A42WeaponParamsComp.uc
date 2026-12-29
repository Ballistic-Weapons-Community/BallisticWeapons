//=============================================================================
// A42WeaponParams
//=============================================================================
class A42WeaponParamsComp extends A42WeaponParams;

defaultproperties
{
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	

    Begin Object Class=A42Params_ProjEffect Name=ArenaProjEffectParams
    	ProjectileClass=Class'BallisticProV55.A42Projectile'
        Damage=38.000000
        MaxSpeed=4500.000000
	    MuzzleFlashClass=Class'BallisticProV55.A42FlashEmitter'
	    Recoil=96.000000
	    FireSound=(Sound=Sound'BW_Core_WeaponSound.A42.A42-Fire',Volume=0.700000)
    End Object

    Begin Object Class=FireParams Name=ArenaProjFireParams
        FireInterval=0.16
        FireEndAnim=
		AimedFireAnim="Fire"
        FireEffectParams(0)=ProjectileEffectParams'ArenaProjEffectParams'
    End Object

	//Spread Shot
    Begin Object Class=A42Params_ProjEffect Name=ArenaProjEffectParams_Tri
    	ProjectileClass=Class'BallisticProV55.A42ProjectileBal'
        Damage=18.000000
        MaxSpeed=4500.000000
	    MuzzleFlashClass=Class'BallisticProV55.A42FlashEmitterBal'
	    Recoil=280.000000
		FireSound=(Sound=Sound'BW_Core_WeaponSound.A42.A42-Fire',Volume=0.750000,Pitch=1.10000)
    End Object

    Begin Object Class=FireParams Name=ArenaProjFireParams_Tri
		TargetState="SpreadShot"
		FireInterval=0.240000
        FireEndAnim=
		AimedFireAnim="Fire"
        FireEffectParams(0)=ProjectileEffectParams'ArenaProjEffectParams_Tri'
    End Object

    //=================================================================
    // SECONDARY FIRE
    //=================================================================	

    Begin Object Class=A42Params_BeamEffect Name=ArenaBeamEffectParams
    	MuzzleFlashClass=Class'BallisticProV55.A42FlashEmitter'
    End Object

    Begin Object Class=FireParams Name=ArenaBeamFireParams
        AmmoPerFire=7
        FireAnim="SecFire"
	    FireInterval=0.300000
        FireEffectParams(0)=InstantEffectParams'ArenaBeamEffectParams'
    End Object

	//Red beam for the Elite layout
    Begin Object Class=A42Params_BeamEffect Name=ArenaBeamEffectParams_Tri
    	MuzzleFlashClass=Class'BallisticProV55.A42FlashEmitterBal'
    End Object

    Begin Object Class=FireParams Name=ArenaBeamFireParams_Tri
        AmmoPerFire=7
        FireAnim="SecFire"
	    FireInterval=0.300000
        FireEffectParams(0)=InstantEffectParams'ArenaBeamEffectParams_Tri'
    End Object

    //=================================================================
	// RECOIL
	//=================================================================

    Begin Object Class=RecoilParams Name=ArenaRecoilParams
        XCurve=(Points=(,(InVal=0.100000),(InVal=0.200000,OutVal=0.05000),(InVal=0.400000,OutVal=0.0800000),(InVal=0.600000,OutVal=0.0200000),(InVal=0.700000,OutVal=0.1),(InVal=1.000000,OutVal=0.000000)))
        YCurve=(Points=(,(InVal=0.100000,OutVal=0.100000),(InVal=0.200000,OutVal=0.200000),(InVal=0.400000,OutVal=0.350000),(InVal=0.550000,OutVal=0.550000),(InVal=0.700000,OutVal=0.750000),(InVal=1.000000,OutVal=1.0)))
        XRandFactor=0.100000
        YRandFactor=0.100000
		ViewBindFactor=0.5
		ClimbTime=0.03
        DeclineDelay=0.195
		DeclineTime=0.75
		CrouchMultiplier=1
        HipMultiplier=1
    End Object

    //=================================================================
	// AIM
	//=================================================================

    Begin Object Class=AimParams Name=ArenaAimParams
        AimSpread=(Min=64,Max=128)
        ChaosDeclineTime=0.450000
        ADSMultiplier=2 
    End Object

    //=================================================================
	// BASIC PARAMS
	//=================================================================	

    Begin Object Class=A42Params_Layout Name=ArenaParams
		//Layout
		//Visual
		//AllowedCamos(1)=2
		//Stats
		SightMoveSpeedFactor=0.9
        DisplaceDurationMult=0.5
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
        FireParams(0)=FireParams'ArenaProjFireParams'
        AltFireParams(0)=FireParams'ArenaBeamFireParams'
    End Object 

    Begin Object Class=A42Params_Layout Name=ArenaParams_Tri
		//Layout core
		LayoutName="Elite"
		LayoutTags="elite"
		Weight=10
		//Visual
		AllowedCamos(0)=1
		//Stats
		SightMoveSpeedFactor=0.9
        DisplaceDurationMult=0.5
        RecoilParams(0)=RecoilParams'ArenaRecoilParams'
        AimParams(0)=AimParams'ArenaAimParams'
        FireParams(0)=FireParams'ArenaProjFireParams_Tri' //
        AltFireParams(0)=FireParams'ArenaBeamFireParams_Tri'
    End Object 
	
    Layouts(0)=WeaponParams'ArenaParams'
    Layouts(1)=WeaponParams'ArenaParams_Tri'
	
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