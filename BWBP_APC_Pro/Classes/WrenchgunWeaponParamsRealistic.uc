class WrenchgunWeaponParamsRealistic extends BallisticWeaponParams;

defaultproperties
{

    //=================================================================
    // PRIMARY FIRE
    //=================================================================	
	
	
		Begin Object Class=WrenchgunParams_PrimaryEffect Name=RealisticPrimaryEffectParams
		End Object

		Begin Object Class=FireParams Name=RealisticPrimaryFireParams
			FireInterval=0.350000
			FireAnim="FireCombined"
			AimedFireAnim="SightFireCombined"
			FireAnimRate=0.800000	
		FireEffectParams(0)=ProjectileEffectParams'RealisticPrimaryEffectParams'
		End Object
		
    //=================================================================
    // SECONDARY FIRE
    //=================================================================	
	
	
		Begin Object Class=WrenchgunParams_SecondaryEffect Name=RealisticSecondaryEffectParams
		End Object

		Begin Object Class=FireParams Name=RealisticSecondaryFireParams
			FireInterval=0.350000
			FireAnim="FireCombined"
			AimedFireAnim="SightFireCombined"
			FireAnimRate=0.800000	
		FireEffectParams(0)=ProjectileEffectParams'RealisticSecondaryEffectParams'
		End Object
		
	//=================================================================
	// RECOIL
	//=================================================================

	Begin Object Class=RecoilParams Name=RealisticRecoilParams
		ViewBindFactor=0.350000
		XCurve=(Points=(,(InVal=0.200000,OutVal=0.100000),(InVal=0.300000,OutVal=0.200000),(InVal=1.000000,OutVal=0.300000)))
		YCurve=(Points=(,(InVal=0.300000,OutVal=0.300000),(InVal=1.000000,OutVal=1.000000)))
		XRandFactor=0.200000
		YRandFactor=0.200000
		MaxRecoil=8192.000000
		DeclineTime=0.900000
		DeclineDelay=0.400000
	End Object

	//=================================================================
	// AIM
	//=================================================================

	Begin Object Class=AimParams Name=RealisticAimParams
		ViewBindFactor=None
		AimSpread=(Min=0,Max=128)
	End Object
    
	//=================================================================
	// BASIC PARAMS
	//=================================================================	
	
	Begin Object Class=WrenchgunParams_Layout Name=RealisticParams
		RecoilParams(0)=RecoilParams'RealisticRecoilParams'
		AimParams(0)=AimParams'RealisticAimParams'
		FireParams(0)=FireParams'RealisticPrimaryFireParams'
		AltFireParams(0)=FireParams'RealisticSecondaryFireParams'
	End Object
	Layouts(0)=WeaponParams'RealisticParams'


}