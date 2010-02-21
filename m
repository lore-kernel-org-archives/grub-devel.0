Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NjIJK-0000L6-B0
	for mharc-grub-devel@gnu.org; Sun, 21 Feb 2010 15:21:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NjIJJ-0000KS-2c
	for grub-devel@gnu.org; Sun, 21 Feb 2010 15:21:49 -0500
Received: from [140.186.70.92] (port=43179 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NjIJI-0000Jz-B6
	for grub-devel@gnu.org; Sun, 21 Feb 2010 15:21:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NjIJH-0006AK-IQ
	for grub-devel@gnu.org; Sun, 21 Feb 2010 15:21:48 -0500
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:42958)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NjIJH-0006AE-CQ
	for grub-devel@gnu.org; Sun, 21 Feb 2010 15:21:47 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NjIJG-0003k8-AA
	for grub-devel@gnu.org; Sun, 21 Feb 2010 20:21:46 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NjIJF-0001Xv-00; Sun, 21 Feb 2010 20:21:45 +0000
Date: Sun, 21 Feb 2010 20:21:45 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100221202145.GS4409@riva.ucam.org>
References: <fecbf8581002210200pe0a4d81n4751042bfc1cf90d@mail.gmail.com>
	<fecbf8581002211156q18e706b0u89edaab760ccb4f4@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fecbf8581002211156q18e706b0u89edaab760ccb4f4@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Lead-up message 'Welcome to GRUB!' inverted text printed
	lowlevel via BIOS ?!?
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
X-List-Received-Date: Sun, 21 Feb 2010 20:21:49 -0000

On Sun, Feb 21, 2010 at 08:56:15PM +0100, Robo L wrote:
> I found this function and make comment long ago
> After compilations welcome text not exist in binaries and GRUB still printed
> Welcome.
> Must be other function. I search in asm code, but still unsuccessfully.

No, that's the only place it comes from.  If you're still seeing it,
then you haven't properly reinstalled the rebuilt version, somehow.
Perhaps you didn't run grub-install, or perhaps you ran it with the
wrong destination.

> btw: This function do not print Inverted.

It's called as follows:

  grub_setcolorstate (GRUB_TERM_COLOR_HIGHLIGHT);
  grub_printf ("Welcome to GRUB!\n\n");
  grub_setcolorstate (GRUB_TERM_COLOR_STANDARD);

The grub_setcolorstate calls are what causes the message to be printed
in inverse video.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


