class FlameSwordWeaponParamsClassic extends BallisticWeaponParams;

defaultproperties
{    
    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
    Begin Object Class=FlameSwordParams_PrimaryEffect Name=ClassicPrimaryEffectParams
        Damage=90
    End Object
    
    Begin Object Class=FireParams Name=ClassicPrimaryFireParams
        FireInterval=0.7
        AmmoPerFire=0
        FireAnim="Slash1"
        FireEffectParams(0)=MeleeEffectParams'ClassicPrimaryEffectParams'
    End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
    Begin Object Class=FireEffectParams Name=ClassicSecondaryEffectParams

    End Object
    
    Begin Object Class=FireParams Name=ClassicSecondaryFireParams
        FireInterval=2.000000
        AmmoPerFire=0
        FireAnim="SpellShield"
        FireAnimRate=2
        FireEffectParams(0)=FireEffectParams'ClassicSecondaryEffectParams'
    End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

    Begin Object Class=RecoilParams Name=UniversalRecoilParams
        ViewBindFactor=0.00
        PitchFactor=0
        YawFactor=0
        DeclineTime=1.500000
    End Object

	//=================================================================
	// AIM
	//=================================================================

    Begin Object Class=AimParams Name=UniversalAimParams
        ViewBindFactor=0.00
        AimSpread=(Min=0,Max=0)
        ChaosDeclineTime=0.320000
    End Object

	//=================================================================
	// BASIC PARAMS
	//=================================================================

    Begin Object Class=WeaponParams Name=UniversalParams
        
        DisplaceDurationMult=0.33
        MagAmmo=1
        InventorySize=2
		//ViewOffset=(X=20.000000,Y=10.000000,Z=-20.000000)
        RecoilParams(0)=RecoilParams'UniversalRecoilParams'
        AimParams(0)=AimParams'UniversalAimParams'
		FireParams(0)=FireParams'ClassicPrimaryFireParams'
		AltFireParams(0)=FireParams'ClassicSecondaryFireParams'
    End Object 
    Layouts(0)=WeaponParams'UniversalParams'
}