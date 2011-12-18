Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RcP9y-0000Je-Mr
	for mharc-grub-devel@gnu.org; Sun, 18 Dec 2011 17:24:46 -0500
Received: from eggs.gnu.org ([140.186.70.92]:47106)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1RcP9w-0000JY-1l
	for grub-devel@gnu.org; Sun, 18 Dec 2011 17:24:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1RcP9u-0004We-Mn
	for grub-devel@gnu.org; Sun, 18 Dec 2011 17:24:44 -0500
Received: from chiark.greenend.org.uk ([212.13.197.229]:42177)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1RcP9u-0004Wa-IX
	for grub-devel@gnu.org; Sun, 18 Dec 2011 17:24:42 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtp
	(return-path cjwatson@ubuntu.com) id 1RcP9s-0007DP-Pd
	for grub-devel@gnu.org; Sun, 18 Dec 2011 22:24:41 +0000
Received: from sarantium.pelham.vpn.ucam.org
	([2001:470:95d9:0:21c:23ff:fe97:5cf2])
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1RcP9r-0003EF-0t
	for grub-devel@gnu.org; Sun, 18 Dec 2011 22:24:39 +0000
Received: from riva.dynamic.greenend.org.uk (localhost [127.0.0.1])
	by sarantium.pelham.vpn.ucam.org (Postfix) with ESMTPS id 8E0A03E40C1
	for <grub-devel@gnu.org>; Sun, 18 Dec 2011 22:24:36 +0000 (GMT)
Date: Sun, 18 Dec 2011 22:24:35 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: does the chainloader command ever return?
Message-ID: <20111218222435.GF24811@riva.dynamic.greenend.org.uk>
References: <CDEDD3F85588BD4DA6850F876161950B4C7C5FF267@XCH-NW-08V.nw.nos.boeing.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CDEDD3F85588BD4DA6850F876161950B4C7C5FF267@XCH-NW-08V.nw.nos.boeing.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 212.13.197.229
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 18 Dec 2011 22:24:45 -0000

On Tue, Dec 06, 2011 at 08:47:55AM -0800, Loving, Kent wrote:
>    In all the grub config files I=E2=80=99ve scanned, chainloader is al=
ways the last
>    command, which makes sense. But if there is an error in starting the=
 chain
>    load, does chainloader return with some error code?

The 'chainloader' command itself only loads the image into memory and
doesn't actually boot it (it will return an error if that fails).  The
thing that actually boots the image is the 'boot' command, which is
implicit at the end of a menu entry.  That will return an error if there
is some error that GRUB is capable of catching, which basically boils
down to memory handling errors.  If something goes wrong after GRUB has
handed over control, you're out of luck.

>    I want a dual-boot system (windows XP/linux) that normally boots the
>    windows XP partition, but if that partition is not yet loaded or hor=
ribly
>    corrupted, I want grub to automatically boot the other (linux) parti=
tion.

If 'chainloader' is unable to load the sector(s) you ask for from the
disk, then you can catch that in your configuration file and do
something else instead.  However, I rather suspect that this failure
mode is unlikely compared to the possibility that GRUB would be able to
load the sector but that it contains garbage, and in that case what will
probably happen is that GRUB will transfer control to garbage which will
do nothing sensible and hopefully halt the machine.  There isn't a whole
lot we can do about this; chainloading is a rather primitive boot
protocol with very little in the way of available error checking.

I suppose it might be possible to come up with some other way to check
the integrity of the Windows XP boot sector.  It might involve a custom
GRUB module.

--=20
Colin Watson                                       [cjwatson@ubuntu.com]

