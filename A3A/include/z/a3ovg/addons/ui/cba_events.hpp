/* -------------------------------------------
    Event: A3OVG_EVENT_UI_BUTTON_LOCK_CLICKED
        When "Lock" button is clicked

    Parameters:
        0: control - lock button <CONTROL>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_BUTTON_LOCK_CLICKED QUOTE(TRIPLES(a3ovg_ui,event,buttonLockClicked))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_BUTTON_SELECT_CLICKED
        When "Select" button is clicked

    Parameters:
        0: control - select button <CONTROL>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_BUTTON_SELECT_CLICKED QUOTE(TRIPLES(a3ovg_ui,event,buttonSelectClicked))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_DIALOG_DATA_LOADING_DONE
        Triggered after data loading when dialog is ready for interaction.

    Parameters:
        None

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_DIALOG_DATA_LOADING_DONE QUOTE(TRIPLES(a3ovg_ui,event,dialogDataLoadingDone))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_DIALOG_FORCE_UI_UPDATE
        Triggered when the locked state of UI controls needs to be updated.

    Parameters:
        0: lockUI - Whether the UI should be locked <BOOL>
        1: hardLock - (optional) Whether tree control, too, should be locked (default: false) <BOOL>
        2: queueUpdate - (optional) Queue changes, execute after ~5 frames (default: true) <BOOL>
    
    Third parameter defaults to `true` because this event is thrown
    simultaneously by other event handlers. Queueing ensures the UI doesn't
    flicker. If you're sure you're not firing this event from within e.g.
    another A3OVG_EVENT_UI_DIALOG_UPDATE_UI handler, queueing can be skipped.

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_DIALOG_FORCE_UI_UPDATE QUOTE(TRIPLES(a3ovg_ui,event,updateUI))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_DIALOG_LOAD
        Triggered when the dialog is loaded.

        Sub-addons should regard this like an onLoad event for their tab host
        controls or the like.

    Parameters:
        0: display - The UI dialog display object <DISPLAY>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_DIALOG_LOAD QUOTE(TRIPLES(a3ovg_ui,event,dialogLoad))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_DIALOG_UNLOAD
        Triggered when the dialog is unloaded.

        Sub-addons should regard this like an onUnload event for their tab host
        controls or the like.

    Parameters:
        0: display - The UI dialog display object <DISPLAY>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_DIALOG_UNLOAD QUOTE(TRIPLES(a3ovg_ui,event,dialogUnload))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_DIALOG_UPDATE_UI
        Triggered when dialog UI elements should be updated to reflect whether
        they're locked, available, etc.

    Parameters:
        0: display - The UI dialog display object <DISPLAY>
        1: isLocked - Whether the dialog UI is locked <BOOL>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_DIALOG_UPDATE_UI QUOTE(TRIPLES(a3ovg_ui,event,dialogUpdateUI))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_LIST_TAB_BUTTONS_CHANGED
        Triggered when the list tab buttons selection changes.

    Parameters:
        0: control - Tab selection toolbox control <CONTROL>
        1: tabIndex - Index of the selected tab <NUMBER>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_LIST_TAB_BUTTONS_CHANGED QUOTE(TRIPLES(a3ovg_ui,event,listTabButtonsChanged))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_PUSHSTATUS
        Triggered to push a status message to status bar

    Parameters:
        0: message - Status message <STRING>
        1: isError - (optional) whether the message is an error <BOOL>
        2: duration - (optional) duration to display the message <NUMBER>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_PUSHSTATUS QUOTE(TRIPLES(a3ovg_ui,event,pushStatus))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_RENDER_TAB_BUTTONS
        Rebuild tab buttons toolbox.

    Parameters:
        0: tabIndex - (optional) Index of the first tab to render <NUMBER>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_RENDER_TAB_BUTTONS QUOTE(TRIPLES(a3ovg_ui,event,renderTabButtons))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_SELECT_TAB_INDEX
        Triggered to select a specific tab index.

    Parameters:
        0: tabIndex - Index of the tab to select <NUMBER>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_SELECT_TAB_INDEX QUOTE(TRIPLES(a3ovg_ui,event,selectTabIndex))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_SETUP_REGISTER_MINI_BUTTONS
        Triggered at dialog setup.

        Subscribers should add their mini button info to the provided input
        array of the event.

        Mini button info array entries should be of this structure:
            0: buttonIDC - Mini button IDC <NUMBER>
            1: buttonPriority - Button priority (lower to high) <NUMBER>
            2: buttonIcon - Button icon <STRING>
            3: buttonTooltip - Button tooltip <STRING>
            4: buttonCallback - On-click callback <CODE>
            5: onCreateCallback - (optional) Callback to execute when the
                button is created (signature: void callback(control, idc)) <CODE>

    Parameters:
        0: miniButtons - Mini button info array <ARRAY>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_SETUP_REGISTER_MINI_BUTTONS QUOTE(TRIPLES(a3ovg_ui,event,setupRegisterMiniButtons))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_SETUP_REGISTER_TABS
        Triggered at dialog setup.

        Subscribers should add their tab control info to the provided input
        array of the event.

        Tab control info array entries should be of this structure:
            0: tabIDC - Tab control IDC <NUMBER>
            1: tabPriority - Tab priority (lower to high) <NUMBER>
            2: tabLabel - Tab label <STRING>
            3: tabControlHostClass - Tab control content class <CONTROL>
            4: onCreateCallback - (optional) Callback to execute when the tab
                control is created (signature: void callback(dialog, control, idc)) <CODE>
            5: onActivateCallback - (optional) Callback to execute when the tab
                control is activated (signature: void callback(display, control)) <CODE>
            6: onBeforeActivateCallback - (optional) Callback to execute before the tab
                control is activated (signature: Any callback(display, control)) <CODE>

    Parameters:
        0: tabControls - Tab control host info array <ARRAY>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_SETUP_REGISTER_TABS QUOTE(TRIPLES(a3ovg_ui,event,setupRegisterTabs))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_TABCHANGED_AFTER
        Triggered after the active tab has been switched.

    Parameters:
        0: tabHostCtrl - The tab host control that became active <CONTROL>
        1: tabIndex - Index of the tab that became active <NUMBER>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_TABCHANGED_AFTER QUOTE(TRIPLES(a3ovg_ui,event,tabChangedAfter))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_TABCHANGED_BEFORE
        Triggered before the active tab is switched.

        Used as a "result event". Tabs will not be switched once the first
        subscriber returns a non-nil value.

    Parameters:
        0: tabHostCtrl - The tab host control that became active <CONTROL>
        1: tabIndex - Index of the tab that became active <NUMBER>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_TABCHANGED_BEFORE QUOTE(TRIPLES(a3ovg_ui,event,tabChangedBefore))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_TOCUPDATE
        Triggered when the table of contents (TOC) is updated.

    Parameters:
        0: toc - Updated TOC <HASHMAP>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_TOCUPDATE QUOTE(TRIPLES(a3ovg_ui,event,TOCUpdate))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_VEHICLE_DATA_CHANGED
        Triggered when vehicle data is remotely updated

    Parameters:
        0: vehicle - Vehicle whose data changed <OBJECT>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_VEHICLE_DATA_CHANGED QUOTE(TRIPLES(a3ovg_ui,event,vehicleDataChanged))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_VEHICLE_SELECTED_PLACEMENT
        Triggered when a vehicle is selected for placement.

    Parameters:
        0: vehicle - Vehicle selected for placement <HASHMAP>
        1: request - Request data for vehicle placement provider <HASHMAP>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_VEHICLE_SELECTED_PLACEMENT QUOTE(TRIPLES(a3ovg_ui,event,vehicleSelectedPlacement))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_VEHICLE_SELECTION_CHANGED
        Triggered when a vehicle is selected from tree view.

    Parameters:
        0: vehicle - (optional) Vehicle to which selection changed <OBJECT>
            will be `nil` if selection removed

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_VEHICLE_SELECTION_CHANGED QUOTE(TRIPLES(a3ovg_ui,event,vehicleSelectionChanged))
