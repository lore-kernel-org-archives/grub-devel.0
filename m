Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbVZq-0001p1-Sv
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2009 04:22:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbVZo-0001oC-Fr
	for grub-devel@gnu.org; Thu, 13 Aug 2009 04:22:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbVZj-0001nL-PL
	for grub-devel@gnu.org; Thu, 13 Aug 2009 04:22:24 -0400
Received: from [199.232.76.173] (port=46081 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbVZj-0001nI-Kk
	for grub-devel@gnu.org; Thu, 13 Aug 2009 04:22:19 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:60003)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1MbVZj-0005LD-6j
	for grub-devel@gnu.org; Thu, 13 Aug 2009 04:22:19 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1MbVZi-0000Pe-1c
	for grub-devel@gnu.org; Thu, 13 Aug 2009 08:22:18 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1MbVZf-0002Z9-00; Thu, 13 Aug 2009 09:22:15 +0100
Date: Thu, 13 Aug 2009 09:22:14 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090813082214.GF11691@riva.ucam.org>
References: <20090812152508.GZ11691@riva.ucam.org>
	<1250146469.2352.46.camel@ct>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1250146469.2352.46.camel@ct>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub.cfg and core.img getting out of sync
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
X-List-Received-Date: Thu, 13 Aug 2009 08:22:24 -0000

On Thu, Aug 13, 2009 at 02:54:29AM -0400, Pavel Roskin wrote:
> On Wed, 2009-08-12 at 16:25 +0100, Colin Watson wrote:
> > I'm having persistent problems with grub.cfg and core.img getting out of
> > sync. The usual pattern is:
> > 
> >   * Some shiny new feature appears in core.img
> >   * We extend grub-mkconfig to use it
> >   * User runs update-grub but not grub-install (historically a perfectly
> >     sane thing to do, and indeed basically standard practice)
> >   * grub either falls over at boot or does something odd
> 
> The assumption is that grub.cfg should be able to deal with it.  That's
> why it sets root before searching.

Hmm, it's sometimes tricky. For example:

> > This just bit me again today, and if it bites me it's going to bite the
> > users of the packages I upload too.
> 
> By our today's standards, it's a bug, so it should be reported in a
> detailed way.

Well, this was in code I was writing. See the hiddenmenu and keystatus
patches I posted recently; with those, it is reasonable to do:

  if sleep --interruptible 0 ; then
    set timeout=0
  fi

(In other words, unless the Shift key is pressed when GRUB starts, boot
the default OS immediately.)

However, the effect of this if the keystatus patch is not applied (or
indeed if you're on a target with no support for keystatus) will be to
boot the default OS with no way to get at the menu. I'm open to ideas on
how to do this better; does it need something more complex than 'sleep
--interruptible 0'?

> > Is there any way we can do better? One thing I was thinking of is that
> > Ubuntu's carried a patch to GRUB Legacy for some time that stores the
> > package version at the point when grub-install was last run in
> > /boot/grub/installed-version. If we did something like that, then
> > grub-mkconfig could carry a bit of conditional code that says "only use
> > this feature if the installed version of GRUB is at least <foo>".
> > grub-mkconfig would end up carrying a bit of bloat, but at least the
> > bloat is in /usr, and I'm assuming that at this point things are stable
> > enough that we won't be talking about *too* many changes.
> > 
> > What do people think about this general approach?
> 
> There is already a version hardcoded into the uncompressed part of
> core.img.  See kern/i386/pc/startup.S.  Unfortunately, there is no
> policy when the version should be updated.
> 
> But I'm fine with a separate file in /boot/grub if we decide that the
> existing version in core.img cannot be used for that and we cannot keep
> grub.cfg backward compatible.

The version in core.img would be fine if there were a way to extract it
from userspace. It seems rather ugly to me to extract this using dd or
od directly - also, presumably grub-mkconfig ought to be at least
somewhat architecture-independent. Does this need a new tool?

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


