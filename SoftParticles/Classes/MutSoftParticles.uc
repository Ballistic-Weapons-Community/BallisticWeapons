//=============================================================================
// MutSoftParticles - soft particles for the game's own xEmitter effects
// (rocket and flak explosions, shock and bio hits and so on), for everybody
// in the game. Type "soft" in the console for the settings.
//=============================================================================
class MutSoftParticles extends Mutator;

simulated event Tick(float DeltaTime)
{
	// (on a client it takes a moment until there is a player)
	if (Level.NetMode == NM_DedicatedServer || class'SoftDepth'.static.Wake(self) != None)
		Disable('Tick');
}

defaultproperties
{
     bAddToServerPackages=True
     GroupName="SoftParticles"
     FriendlyName="Soft Particles"
     Description="Explosions, smoke and sparks fade out where they meet a wall or a floor instead of being cut off in a straight line. Needs Direct3D 9, 11 or AntiDrv. Type soft in the console for the settings."
     bAlwaysRelevant=True
     RemoteRole=ROLE_SimulatedProxy
}
