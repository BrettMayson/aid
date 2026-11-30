class RscText;
class RscStructuredText;
class RscControlsGroupNoScrollbars;

// Same look as the contact infobox (aid_map_peer)
class RscDisplayMainMap {
    class controls {
        class GVAR(markerHover): RscControlsGroupNoScrollbars {
            idc = IDC_MARKER_HOVER;
            show = 0;
            w = HOVER_WIDTH;
            h = 0.14;
            class controls {
                class Name: RscText {
                    idc = IDC_MARKER_HOVER_NAME;
                    x = 0;
                    y = 0;
                    w = HOVER_WIDTH;
                    h = 0.04;
                    colorBackground[] = {"(profilenamespace getvariable ['GUI_BCG_RGB_R',0.13])","(profilenamespace getvariable ['GUI_BCG_RGB_G',0.54])","(profilenamespace getvariable ['GUI_BCG_RGB_B',0.21])","(profilenamespace getvariable ['GUI_BCG_RGB_A',0.8])"};
                    text = "";
                };
                class Info: RscStructuredText {
                    idc = IDC_MARKER_HOVER_INFO;
                    x = 0;
                    y = 0.04;
                    w = HOVER_WIDTH;
                    h = 0.1;
                    colorBackground[] = {0.05,0.05,0.05,0.75};
                };
            };
        };
    };
};
