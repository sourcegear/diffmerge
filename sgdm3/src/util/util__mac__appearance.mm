#if defined(__WXMAC__)
//////////////////////////////////////////////////////////////////
// util__mac__appearance.mm
// mac-specific code for the light/dark appearance.

//////////////////////////////////////////////////////////////////

#include <ConfigPch.h>
#include <ConfigDcl.h>
#include <util.h>

#include <AppKit/AppKit.h>

//////////////////////////////////////////////////////////////////

void util__mac__follow_system_appearance(void)
{
	// let the application follow the system appearance again.
	//
	// wxApp::SetAppearance(System) sets the appearance that is in
	// effect at that moment, so after we forced light or dark it
	// would stay that way.  clearing it is what really means
	// "use the system appearance".

	if (@available(macOS 10.14, *))
		[NSApp setAppearance:nil];
}

//////////////////////////////////////////////////////////////////
#endif//__WXMAC__
