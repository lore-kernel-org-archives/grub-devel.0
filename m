Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NK9XU-00045R-So
	for mharc-grub-devel@gnu.org; Mon, 14 Dec 2009 06:56:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NK9XR-00041L-RF
	for grub-devel@gnu.org; Mon, 14 Dec 2009 06:56:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NK9XM-0003wc-It
	for grub-devel@gnu.org; Mon, 14 Dec 2009 06:56:29 -0500
Received: from [199.232.76.173] (port=46742 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NK9XM-0003wN-9J
	for grub-devel@gnu.org; Mon, 14 Dec 2009 06:56:24 -0500
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:58291)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NK9XL-0007dl-Om
	for grub-devel@gnu.org; Mon, 14 Dec 2009 06:56:24 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1NK9XK-0000Zf-3J; Mon, 14 Dec 2009 11:56:22 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) id 1NK9XJ-00034S-00; Mon, 14 Dec 2009 11:56:21 +0000
Date: Mon, 14 Dec 2009 11:56:21 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091214115621.GH5847@riva.ucam.org>
References: <2009-12-13T20-58-44@devnull.michael-prokop.at>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2009-12-13T20-58-44@devnull.michael-prokop.at>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Michael Prokop <mika@debian.org>
Subject: Re: execution of update-grub in chroots might fail
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 14 Dec 2009 11:56:30 -0000

On Sun, Dec 13, 2009 at 11:08:04PM +0100, Michael Prokop wrote:
> as reported in #550337 update-grub might fail inside chroots.
> I'm providing detailed information about this issue in this mail as
> discussed on IRC in #grub.

update-grub is actually a Debian-specific wrapper around grub-mkconfig.
While some of the issues you raise might be fixed in grub-mkconfig, I
think that the necessary change may well actually be in the Debian
packaging.

> Situation
> =========
> 
> For example postinst of memtest86+ uses:
> 
>   if [ "$1" = "configure" ] && [ -x "`which update-grub2 2>/dev/null`" ] ; then
>       update-grub2
>   fi
> 
> which is the recommended and suggested way to install grub menu entries.

Recommended where? (This implies the existence of documentation on the
subject, which I wasn't aware of ...)

> Problem
> =======
> 
> When executing update-grub the command might fail. For example it
> *does* fail inside chroots on openvz containers (see end of mail for
> full details regarding the setup in question):
> 
>   # update-grub2
>   grub-probe: error: cannot find a device for /.
> 
> Then the installation of for example the memtest86+ package fails.
> Recommended fixes were (binded) mounting /proc, /sys and /dev, though
> this is already present and doesn't help.
> 
> The problem is NOT the grub package itself (it installs and updates
> just fine). The problem exists in packages that call update-grub but
> don't have a clean interface *when* (and how) to execute it. See
> #481468 and #550337 for example.

The simplest fix is to add '&& [ -e /boot/grub/grub.cfg ]' to the test
in memtest86+; that is, if the configuration file hasn't been generated
already, it shouldn't be updated. (This check is in the memtest86+
postinst in Ubuntu.) This accounts for the OpenVZ problem as well as for
other reasons why GRUB might not actually be being used as a boot
loader.

You're right that it is suboptimal that every package has to implement
the check itself. My instinct is that the semantics of update-grub ought
to change slightly, so that it really is an *update* - that is, it
shouldn't by default generate a configuration file if there isn't one
already. It could have a --force option (or better name?) for
convenience, for use by the grub2 packaging itself, and for use by the
installer. Anything much more complex than that smells of
overengineering to me.

Note, though, that care would need to be taken to ensure that
grub-installer is changed in step; it's important to minimise the
chances of consequential installer brokenness. There's little urgency on
this so we could afford the time for a proper transition. For example,
update-grub could accept but ignore the new option for a while; then,
after the relevant version of grub2 has moved to testing, grub-installer
could be updated to use it; then, at some later point, the default
semantics of update-grub could change.

If that's too complicated, we could just add an --if-exists option or
something that does what memtest86+ and other similar packages need.
There are very few packages in this boat, so it may not be worth very
much effort to deal with them.

Robert, Felix, what do you think?

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


