//=============================================================================
// BC_ThirdPersonSettings
//
// The third person camera's settings (see BallisticPlayer.CalcThirdPersonView),
// kept on each player's machine in User.ini and always read through the class
// defaults, so the keys and the menu (ConfigTab_ThirdPerson) change them at
// once. They are not on the player class: the game saves that one from the
// values a player held when it spawned, which would undo a later change.
//=============================================================================
class BC_ThirdPersonSettings extends Object
	config(User);

var config bool		bThirdPerson;			// Third person on foot. The behind view key (ToggleBehindView) switches it
var config float	Distance;				// How far behind the eyes the camera sits
var config float	Height;					// How far above the eyes
var config float	Side;					// How far to the right of them, to the left below 0. Swap Shoulder flips it
var config float	Smoothing;				// 0: the camera keeps exactly to the player. 1: it follows loosely
var config bool		bSightsFirstPerson;		// First person while the sights are up

// The camera places the menu's presets set and the Next Camera Position key goes through, nearest first. Side is for the
// right shoulder; the key keeps the shoulder in use
struct CameraPlace
{
	var float	Distance, Height, Side;
};
var CameraPlace		Places[3];

// The preset the camera is at now (on either shoulder), or -1
static final function int CurrentPlace()
{
	local int i;

	for (i = 0; i < ArrayCount(default.Places); i++)
		if (Abs(default.Distance - default.Places[i].Distance) < 0.5 && Abs(default.Height - default.Places[i].Height) < 0.5
			&& Abs(Abs(default.Side) - default.Places[i].Side) < 0.5)
			return i;
	return -1;
}

defaultproperties
{
	Places(0)=(Distance=75,Height=4,Side=36)
	Places(1)=(Distance=110,Height=12,Side=32)
	Places(2)=(Distance=210,Height=55,Side=0)
	Distance=110
	Height=12
	Side=32
	Smoothing=0.3
	bSightsFirstPerson=True
}
