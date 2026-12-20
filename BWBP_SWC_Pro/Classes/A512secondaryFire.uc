// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=aacbcbf41935
//=============================================================================
// A512secondaryFire.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class A512secondaryFire extends Fifty9secondaryFire;//BallisticMeleeFire;
/*

function ServerPlayFiring()
{
	BW.SafePlayAnim(FireAnim, FireAnimRate, TweenTime, ,"FIRE");
}

//Do the spread on the client side
function PlayFiring()
{
	if (ScopeDownOn == SDO_Fire)
		BW.TemporaryScopeDown(0.5, 0.9);
	// Slightly modified Code from original PlayFiring()
/*    if (FireCount > 0)
    {
        if (Weapon.HasAnim(FireLoopAnim))
            BW.SafePlayAnim(FireLoopAnim, FireLoopAnimRate, 0.0, ,"FIRE");
        else
            BW.SafePlayAnim(FireAnim, FireAnimRate, TweenTime, ,"FIRE");
    }
    else
*/        BW.SafePlayAnim(FireAnim, FireAnimRate, TweenTime, ,"FIRE");
    ClientPlayForceFeedback(FireForce);  // jdf
    FireCount++;
	// End code from normal PlayFiring()
}



function DoFireEffect()
{
}



simulated function bool HasAmmo()
{
	return true;
}
*/

simulated event ModeDoFire()
{
	FireAnim = SliceAnims[SliceAnim];
	SliceAnim++;
	if (SliceAnim >= SliceAnims.Length)
		SliceAnim = 0;

	Super(BallisticMeleeFire).ModeDoFire();
}

function NotifiedDoFireEffect()
{
	Super(BallisticMeleeFire).DoFireEffect();
}
defaultproperties
{
	Damage=(Min=30.000000)
	DamageType=Class'BWBP_SWC_Pro.DTA512Stab'
	DamageTypeHead=Class'BWBP_SWC_Pro.DTA512StabHead'
	DamageTypeArm=Class'BWBP_SWC_Pro.DTA512StabLimb'
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_A512Battery'
}
