//=============================================================================
// SoftStart - turns soft particles on from a mod that has its own setting for
// them. The mod spawns one of these on the player's machine, and destroys it
// when the player turns the setting off. If it loads the class by name it
// doesn't need this package to compile, and runs fine without it:
//
//   C = class<Actor>(DynamicLoadObject("SoftParticles.SoftStart", class'Class', true));
//   if (C != None)
//       Soft = Spawn(C);
//=============================================================================
class SoftStart extends Info;

var SoftDepth Depth;

simulated event Tick(float DeltaTime)
{
	Depth = class'SoftDepth'.static.Wake(self);
	// (the mod's setting counts here, whatever SoftParticles.ini says)
	if (Depth != None)
		Depth.bOn = true;
	if (Depth != None || Level.NetMode == NM_DedicatedServer)
		Disable('Tick');
}

simulated event Destroyed()
{
	if (Depth != None)
		Depth.Destroy();
	Super.Destroyed();
}

defaultproperties
{
     RemoteRole=ROLE_None
     bGameRelevant=True
}
