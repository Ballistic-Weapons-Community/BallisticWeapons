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
var() globalconfig bool				bSoftParticles;

var   BallisticMod					BallisticMod;

static function InitializeMod()
{
	log("Ballistic Core: Initialized Mod: FIXME");
}

// Turns soft particles on or off as bSoftParticles says. The SoftParticles package draws them and is loaded by name,
// everything else runs without it.
static function ApplySoftParticles(Actor A)
{
	local class<Actor> StartClass;
	local Actor Start;

	if (A.Level.NetMode == NM_DedicatedServer)
		return;
	StartClass = class<Actor>(DynamicLoadObject("SoftParticles.SoftStart", class'Class', true));
	if (StartClass == None)
		return;
	foreach A.DynamicActors(StartClass, Start)
		break;
	if (default.bSoftParticles && Start == None)
		A.Spawn(StartClass);
	else if (!default.bSoftParticles && Start != None)
		Start.Destroy();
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
