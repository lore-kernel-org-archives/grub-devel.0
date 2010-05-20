Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OFAF8-0000x3-Ta
	for mharc-grub-devel@gnu.org; Thu, 20 May 2010 14:13:14 -0400
Received: from [140.186.70.92] (port=48952 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OFAF5-0000vs-0W
	for grub-devel@gnu.org; Thu, 20 May 2010 14:13:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <colin@gibibit.com>) id 1OFAF1-0004i6-RA
	for grub-devel@gnu.org; Thu, 20 May 2010 14:13:10 -0400
Received: from gateway13.websitewelcome.com ([67.18.68.4]:35672)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <colin@gibibit.com>) id 1OFAF1-0004hv-M8
	for grub-devel@gnu.org; Thu, 20 May 2010 14:13:07 -0400
Received: (qmail 13985 invoked from network); 20 May 2010 18:16:57 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway13.websitewelcome.com with SMTP; 20 May 2010 18:16:57 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=default; d=gibibit.com;
	h=Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:Content-Transfer-Encoding;
	b=iSdWcpxcJp3CTj+sqcEEHGj7XHcjjJYKjvng7okrkDADL6NXvpjpBUtXOhu60D1MsWzV/cibyWAUFq6Qwx6BFSfPIF5of/zIqoVGtR7YCs0pPOHf03jWEJ42fzR4fCQh;
Received: from spk.venturedesignservices.com ([65.61.115.34]:27673 helo=svelte)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.69) (envelope-from <colin@gibibit.com>)
	id 1OFAEt-0006Oy-Ag; Thu, 20 May 2010 13:12:59 -0500
Date: Thu, 20 May 2010 11:13:02 -0700
From: Colin D Bennett <colin@gibibit.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100520111302.07f58484@svelte>
In-Reply-To: <20100520173554.GA21862@riva.ucam.org>
References: <20100520173554.GA21862@riva.ucam.org>
X-Mailer: Claws Mail 3.7.4 (GTK+ 2.20.0; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: cjwatson@ubuntu.com
Subject: Re: Converting Ubuntu CDs to GRUB
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 20 May 2010 18:13:12 -0000

On Thu, 20 May 2010 18:35:54 +0100
Colin Watson <cjwatson@ubuntu.com> wrote:

> I would like to convert Ubuntu CDs to boot using GRUB for Ubuntu
> 10.10.
> 
> This is a bit ambitious.  We're currently using ISOLINUX with SuSE's
> gfxboot extensions, and extensive theming to offer various custom
> menus. A number of the facilities we depend on there aren't yet
> present in gfxmenu, and while I can probably get away without all of
> them I don't think I'll be able to strip it all the way down to the
> point of a single boot menu.
> 
> Nevertheless, I think this is worth pursuing for various reasons:
> we're probably going to need to use GRUB to support EFI-based
> machines anyway; maintaining gfxboot-theme-ubuntu is really no fun at
> all; and I'd like to see GRUB get to the point where it can handle
> these requirements easily.  Judging from the images on the front page
> of http://grub.gibibit.com/, I gather that this was at least
> considered as a goal for gfxmenu!

It certainly was one of the goals.  In the past, boot loaders have been
second-class citizens from an appearance and usability standpoint, but
I would like to see that change.  GRUB should eventually have mouse
support as well, but at the very least it should have a flexible and
beautiful graphical interface.  I think that the rEFIt menu
<http://refit.sourceforge.net/screen.html> is nice looking and GRUB
should be able to provide such a simple and clean interface.

> I've written up a brief description of our needs here:
> 
>   https://wiki.ubuntu.com/FoundationsTeam/Specs/MaverickCDBoot
> 
> I think that the extensions we'd need in gfxmenu amount to:
> 
>   * Supplementary menu support, with menus bound to keys

How do you envision these supplementary menus?  Are they pop-up menus
spatially separate from the main boot menu?

>    * Either scrolling menus or grid menus, preferably grid

Would this grid be a grid of boot menu entries, like the rEFIt screen
shot I linked to above?

>   * The ability to bind functions to menus to process selections

Currently menu items each run the code defined by the GRUB 'menuitem'
command.  Would you want something different to happen that can't be
implemented this way?

>   * Checkbox widgets

Should checkbox widgets be able to be part of a menu?  How should
checkboxes by selected/deselected?  By navigating to them and pressing
Enter, or via a dedicated hotkey?

Currently the "boot menu" is itself a widget that displays menu items,
but menu items are not widgets themselves. If you want arbitrary
widgets to be selectable with the arrow keys we should figure out how
best to handle it.

> Needless to say I'm willing to take on the bulk of the work here, but
> I'm very new to gfxmenu and I would greatly appreciate review from
> those who've spent more time thinking about it and hacking on it.  In
> particular, I'd appreciate thoughts on how this kind of thing might
> best be represented in extensions to the theme format.

There are different possible approaches to setting up special menus.
One possibility is to create the various menus/menu items in grub.cfg
and then simply have the theme set up the menu widget which will then
use the menu data defined in grub.cfg to create/navigate the menu tree.

Another possibility is to explicitly instantiate widgets in the theme
for specific purposes.  For instance, you could create checkbox widgets
and somehow associate each one with a GRUB environment variable name,
which would be set according to the checkbox state.

The language chooser could be implemented as a special widget, or
perhaps a better option would be to create a generic "choice" widget
which gets its list of possible choices from a file included by
grub.cfg and sets a GRUB environment variable when the selected value
is changed.  (Note that environment variables can then have a "hook"
defined to take some action when the value is changed.)

How could GRUB script code define option names/values for a choice
box?  The issue is that you normally want some internal value for
each choice and a label to display to the user for the choice.  It
seems kind of a kludge but if you had a choice box given the name
"language" then it might get its possible choices from an environment
variable called "language_options", defined in grub.cfg (or more likely
in a file included in grub.cfg) something like

set language_options="en English
de Deutsch 
fr Francais"

and so on.  It would be nice if we could avoid using magic text
characters like space and newline but since GRUB script doesn't have
good data structures, it's simplest to use plain text, unless I'm
missing something.  (Lua makes defining and using such data structures
fantastically easy...)

Another thought:  I think it would be really fantastic to do some of the
more complex widget work in Lua.  I have created some test widgets that
are written 100% in Lua and do animation, etc.  It makes it much easier
to do things like manipulating lists, and creating widgets with
customized behavior.

Regards,
Colin

