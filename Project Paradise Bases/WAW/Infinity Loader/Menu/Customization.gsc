    LoadSettings()
    {
        self.presets = [];

        self.presets["X"] = 155; // 145
        self.presets["Y"] = -20; // 0

        self.presets["Option_BG"] = dividecolor(0, 0, 0);
        self.presets["Title_BG"] = dividecolor(255, 255, 255); 
        self.presets["Outline_BG"] = dividecolor(0, 0, 0);
        self.presets["Text"] = dividecolor(255, 255, 255);
        self.presets["Option_Font"] = "default";
        self.presets["Font_Scale"] = 1;
        self.presets["Toggle_BG"] = dividecolor(230, 150, 80); 
        self.presets["MenuTitle_Color"] = dividecolor(230, 150, 80); 
        self.presets["Scroller_BG"] = dividecolor(230, 150, 80); 
        self.presets["Scroller_Shader"] = "hudsoftline";
    }

    watermark()
    {
        self endon("disconnect");
        self endon("game_ended");

        wm = self createFontString("objective", 1);
        wm.x = -30;
        wm.y = 425;
        wm.alpha = 1; 
        wm.hidewheninmenu = true;
        wm.hideWhenInKillcam = true;
        wm settext("[{+speed_throw}] + [{+melee}] = Paradise");
        self thread monitorMenuState(wm);
        
        return wm;
    }

    monitorMenuState(wm)
    {
        self endon("disconnect");
        self endon("game_ended");

        for(;;)
        {
            wait 0.05; 

            if(isDefined(self.menu["isOpen"]) && self.menu["isOpen"])
                wm settext("[{+attack}]/[{+speed_throw}] = Scroll [{+usereload}] = Select  [{+melee}] = Back/Close");
            else
                wm settext("[{+speed_throw}] + [{+melee}] = Paradise");
        }
    }