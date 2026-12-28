//=============================================================================
// BallisticMod.
//
// FIXME.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2006 RuneStorm. All Rights Reserved.
//=============================================================================
class BallisticMod extends Info
	exportstructs
	config(BallisticPreferences);

enum ELLHDetailMode
{
	DM_SuperLow,
	DM_Low,
	DM_High
};

var() globalconfig ELLHDetailMode	EffectsDetailMode;
var() globalconfig bool				bEjectBrass;
var() globalconfig bool				bMuzzleSmoke;
var() globalconfig bool				bBulletFlybys;
var() globalconfig bool				bUseMotionBlur;
var() globalconfig bool				bLiveReflections;

var   BallisticMod					BallisticMod;

static function InitializeMod()
{
	log("Ballistic Core: Initialized Mod: FIXME");
}

static function BallisticMod Get(actor a)
{
	local BallisticMod BM;

	if (default.BallisticMod != None)
		return default.BallisticMod;
	foreach A.AllActors(class'BallisticMod', BM)
		if (BM != None)
		{
			default.BallisticMod = BM;
			return default.BallisticMod;
		}
	return None;
}

defaultproperties
{
     EffectsDetailMode=DM_High
     bEjectBrass=True
     bMuzzleSmoke=True
     bBulletFlybys=True
     bAlwaysRelevant=True
     RemoteRole=ROLE_SimulatedProxy
}
