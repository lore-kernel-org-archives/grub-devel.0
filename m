Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CyeWA-0006MV-Ex
	for mharc-grub-devel@gnu.org; Tue, 08 Feb 2005 18:11:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CyeW7-0006LO-3G
	for grub-devel@gnu.org; Tue, 08 Feb 2005 18:11:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CyeW2-0006J3-LF
	for grub-devel@gnu.org; Tue, 08 Feb 2005 18:11:31 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CyeW2-0006It-GF
	for grub-devel@gnu.org; Tue, 08 Feb 2005 18:11:30 -0500
Received: from [213.165.64.20] (helo=mail.gmx.net)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1CyeCn-0006MU-0Z
	for grub-devel@gnu.org; Tue, 08 Feb 2005 17:51:37 -0500
Received: (qmail invoked by alias); 08 Feb 2005 22:51:35 -0000
Received: from p3EE0FFC0.dip.t-dialin.net (EHLO pc1.trash.bin) (62.224.255.192)
	by mail.gmx.net (mp029) with SMTP; 08 Feb 2005 23:51:35 +0100
X-Authenticated: #19855039
Received: from pc8.trash.bin (pc8.trash.bin [192.168.4.8])
	by pc1.trash.bin (Postfix) with ESMTP id 4F84D4B99
	for <grub-devel@gnu.org>; Tue,  8 Feb 2005 23:51:33 +0100 (CET)
Received: by pc8.trash.bin (Postfix, from userid 500)
	id 09962465911; Tue,  8 Feb 2005 23:51:32 +0100 (CET)
Date: Tue, 8 Feb 2005 23:51:32 +0100
From: Marc-Jano Knopp <pub_ml_grub-devel@marc-jano.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20050208225132.GK5907@mjk.myfqdn.de>
References: <20050207121011.GC1380@mjk.myfqdn.de> <42077EA1.5090403@list.ru>
	<87is54tgum.fsf@marco.marco-g.com>
	<20050207232414.GG1380@mjk.myfqdn.de>
	<87zmyek9j8.fsf@marco.marco-g.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87zmyek9j8.fsf@marco.marco-g.com>
User-Agent: Mutt/1.5.1i
X-Y-GMX-Trusted: 0
Subject: Re: [Suggestion] LILO-like direct menu item access && scripting
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 08 Feb 2005 23:11:36 -0000

On Tue, 08 Feb 2005 at 21:48 (+0000), Marco Gerards wrote:
> Marc-Jano Knopp <pub_ml_grub-devel@marc-jano.de> writes:
> > On Mon, 07 Feb 2005 at 17:33 (+0000), Marco Gerards wrote:
[...]

I see that the whole problem is a misunderstanding about what we
mean by LILO menu mode - I'm sorry if I explained it too ambiguously
and I will hereby not just clarify, but simplify this issue *a lot*:


In GRUB, one should be able to move the selection bar absolutely
to a specific menu item by means of hotkeys (or "hotstrings").

I propose to have the single-letter command 's' (I hope it's not
bound yet) for choosing a specific menu item by hotkey.

Usage:

  1. Hit 's'
  2. Hit hotkey of wanted menu item (e.g. 'l' for Linux)

  The wanted menu item is now selected (not executed).

If one wants to use "hotstrings" to select a specific menu item,
step 2 needs pressing [Return] after entering the string.

That's all!

Now *that* should be easy to code (for a GRUB developer :-).


[...]
> >> But it would be nice, IMHO, if it was clear which entry has which
> >> hotkey.  Perhaps the title can be followed by the key in some
> >> different color or so?
> >
> > Hmm... I think the other way round would be nicer, as that's the
> > usual way to do it (and everything is naturally aligned nicely then).
> > (I think in LILO menus the order is the same, i.e. first letters, then
> > name of the menu item).
> 
> The other way around?  Can you describe that please?

Suggested way:

  menuitemtitle1 hotkey1
  menuitemtitle2 hotkey2
  menuitemtitle3 hotkey3

My (and LILO's (and Carlito's)) way:

  hotkey1 menuitemtitle1
  hotkey2 menuitemtitle2
  hotkey3 menuitemtitle3

I guess a run-time-interpreted format string for menu item formatting
would be best.


[...]
> It seems you really are looking for reasons to install windows, no?

Definitely not! :-)


Best regards

  Marc-Jano


