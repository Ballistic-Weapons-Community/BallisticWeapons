//=============================================================================
// BC_ClickConfirm
//
// Makes a button that throws work away take two clicks. The first click
// turns DEFAULTS into SURE? and does nothing else, a second click within
// a few seconds goes through. The button goes back to normal after that time
// or when another button is armed.
//
// The owner keeps one of these and checks it in its click handler:
//   if (Sender == b_None && !Confirm.Check(b_None)) return true;
//=============================================================================
class BC_ClickConfirm extends Object;

var GUIButton			Armed;
var string				ArmedCaption, ArmedHint;	// what the button said before it was armed
var() float				Wait;
var localized string	AgainHint, ArmedText;

// True for the second click while the button is armed
function bool Check(GUIButton B)
{
	if (B == None)
		return true;
	if (Armed == B)
	{
		Disarm();
		return true;
	}
	Disarm();
	Armed = B;
	ArmedCaption = B.Caption;
	ArmedHint = B.Hint;
	// as short as the captions it stands in for, so the row's text keeps its size
	B.Caption = ArmedText;
	B.SetHint(AgainHint @ ArmedHint);
	B.OnTimer = TimeUp;
	B.SetTimer(Wait, false);
	return false;
}

function Disarm()
{
	if (Armed == None)
		return;
	Armed.KillTimer();
	Armed.Caption = ArmedCaption;
	Armed.SetHint(ArmedHint);
	Armed = None;
}

function TimeUp(GUIComponent Sender)
{
	if (Sender == Armed)
		Disarm();
}

defaultproperties
{
	Wait=3.0
	AgainHint="Click again to confirm."
	ArmedText="SURE?"
}
