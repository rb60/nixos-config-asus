{pkgs, ...}:
{
	programs.plasma =
	{
		enable = true;
		powerdevil.AC = 
		{ 
			dimKeyboard.enable = true;
			keyboardBrightness = 100;
		};
	};
}
