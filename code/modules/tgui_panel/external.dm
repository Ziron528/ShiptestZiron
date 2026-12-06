/**
 * Copyright (c) 2020 Aleksej Komarov
 * SPDX-License-Identifier: MIT
 */

/client/var/datum/tgui_panel/tgui_panel

/**
 * tgui panel / chat troubleshooting verb
 */
/client/verb/fix_tgui_panel()
	set name = "Fix chat New"
	set category = "Special Verbs"
	set waitfor = FALSE
	log_tgui(src, "Started fixing.", context = "verb/fix_tgui_panel")
	if(!tgui_panel || !istype(tgui_panel))
		log_tgui(src, "tgui_panel datum is missing", context = "verb/fix_tgui_panel")
		tgui_panel = new(src, "browseroutput")
	// Old chat stays visible until the new page is ready; the panel itself hides it
	winset(src, "output", "is-disabled=0;is-visible=1")
	winset(src, "browseroutput", "is-disabled=0;is-visible=1")
	tgui_panel.initialize_attempts = 0
	if(tgui_panel.is_ready())
		tgui_panel.send_roundrestart() // the old page flushes its chat history to storage on this message
		sleep(3)
	tgui_panel.initialize(force = TRUE)
