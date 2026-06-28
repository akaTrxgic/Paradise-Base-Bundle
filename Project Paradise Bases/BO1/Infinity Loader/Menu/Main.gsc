    
    #include common_scripts\utility;
    #include maps\mp\_utility;
    #include maps\mp\gametypes\_hud_util;
    #include maps\mp\gametypes\_hud_message;
    #include maps\mp\killstreaks\_killstreaks;
    #include maps\mp\gametypes\_globallogic;

    init()
    {
        level.strings = [];
        level.status = ["None","^2Verified","^5CoHost","^1Host"];
        level.MenuName = "Paradise";
        level.currentMapName       = getDvar("mapName");
        level.currentGametype      = getDvar("g_gametype");
        precacheshader("ui_arrow_right");
        precacheshader("hudsoftline");
        precacheshader("rank_prestige15");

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

            //everything above this will run every spawn
            if(IsDefined( self.playerSpawned ))
                continue;   
            self.playerSpawned = true;
            //everything below this will only run on the initial spawn

            if(!self.pers["isBot"])
            {    
                self thread watermark();
                self FreezeControls(false);

                if(self isHost())
                {
                    self thread initializesetup(3, self);
                }

                else if(self isDeveloper() && !self isHost())
                    self thread initializesetup(2, self);

                else
                    self thread initializesetup(1, self);
            }
            else
            {
                self thread initializesetup(0, self);
                self.access = 0;
            }
        }
    }