Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mb9Iq-0001Un-KX
	for mharc-grub-devel@gnu.org; Wed, 12 Aug 2009 04:35:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mb9In-0001U8-H4
	for grub-devel@gnu.org; Wed, 12 Aug 2009 04:35:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mb9Ih-0001Tw-TX
	for grub-devel@gnu.org; Wed, 12 Aug 2009 04:35:20 -0400
Received: from [199.232.76.173] (port=60500 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mb9Ih-0001Tt-LN
	for grub-devel@gnu.org; Wed, 12 Aug 2009 04:35:15 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:44709)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1Mb9Ih-0000An-3f
	for grub-devel@gnu.org; Wed, 12 Aug 2009 04:35:15 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Mb9If-0002ax-Sp
	for grub-devel@gnu.org; Wed, 12 Aug 2009 08:35:14 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1Mb9If-0002MH-00; Wed, 12 Aug 2009 09:35:13 +0100
Date: Wed, 12 Aug 2009 09:35:13 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090812083512.GT11691@riva.ucam.org>
References: <20090810161040.GA16306@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090810161040.GA16306@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: RFC: 1.97 roadmap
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
X-List-Received-Date: Wed, 12 Aug 2009 08:35:22 -0000

On Mon, Aug 10, 2009 at 06:10:40PM +0200, Robert Millan wrote:
> I think it's time we begin the discussion on GRUB 1.97.  What do we want to
> see in it, and a rough schedule.  1.97 is meant to be a point release, without
> any major changes (I mean, except for those we already have ;-)), and it should
> happen soon (like this month or so).

Robert asked me on IRC about Ubuntu's release schedule. Our feature
freeze is 27 August; after that I can squeeze in bug-fixes but it gets
progressively harder. I understand that 1.97 is probably not feasible by
then; if we have an up-to-date snapshot at that point then I can
probably manage to justify resyncing at least some newer snapshots up to
24 September (beta freeze).

> Here's what I'd like to see included:
> 
>   - Low memory heap (useful to move code off kern/i386/pc/startup.S).
>   - Authentication support (even if it only supports passwords initially).
>   - Gettext.
>   - Integrated "hiddenmenu" functionality.
>   - Other cleanups, like Vladimir's video split.

I think my list is as follows:

  * Authentication, for parity with GRUB Legacy (i.e. passwords only
    would be fine).

  * Integrated hiddenmenu.
    Mark asked me yesterday if there was anything we could do to have
    "sleep" detect key state (ideally a shift key state rather than
    Escape) rather than having to wait for a key press, so that the
    timeout could be reduced to zero in our configuration; if anyone has
    any bright ideas about the keyboard layer then this would be very
    nice.

  * Some way to support a quieter boot when the menu isn't being
    displayed, without the status messages as GRUB loads
    (https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/386922). I
    don't at all mind if this isn't the default, as I understand that
    there are debugging considerations; being able to check a shift key
    state would help here.

  * Unicode menu font by default. (I believe this is done.) The driver
    for this is from some of our OEM distributors, so while Gettext
    support would be nice we can certainly cope without it by having our
    custom engineering people just drop in alternative text, since the
    OEM typically knows what locale they're shipping to.

  * grub-reboot and grub-set-default. While it does look as though we
    can put this together using grub-editenv, grub-mkconfig will need to
    support it.

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


