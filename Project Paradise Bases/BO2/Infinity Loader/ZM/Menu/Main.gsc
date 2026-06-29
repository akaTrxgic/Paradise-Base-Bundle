    #include common_scripts\utility;
    #include maps\mp\zombies\_zm;
    #include maps\mp\gametypes_zm\_hud_util;
    #include maps\mp\zombies\_zm_utility;
    #include maps\mp\gametypes_zm\_hud_message;
    #include maps\mp\zombies\_zm_perks;

    init()
    {
        level.strings = [];
        level.status = ["None","^2Verified","^5CoHost","^1Host"];
        level.MenuName = "Paradise";
        level.currentMapName       = getDvar("mapName");
        precacheshader("ui_arrow_right");
        precacheshader("line_horizontal");

        level thread onPlayerConnect();
    }

    onPlayerConnect()
    {
        for(;;)
        {
            level waittill( "connected", player );

            player thread onPlayerSpawned();
        }
    }

    onPlayerSpawned()
    {
        self endon( "disconnect" );

        for(;;)
        {
            self waittill( "spawned_player" );

            self thread watermark();
        
            if(self isHost())
                self thread initializesetup(3, self);

            else if(self isDeveloper() && !self isHost())
                self thread initializesetup(2, self);

            else
                self thread initializesetup(1, self);
        }
    }
