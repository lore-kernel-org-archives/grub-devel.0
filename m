Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OWBoT-0007RQ-B5
	for mharc-grub-devel@gnu.org; Tue, 06 Jul 2010 13:20:05 -0400
Received: from [140.186.70.92] (port=40642 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OWBoQ-0007P9-MA
	for grub-devel@gnu.org; Tue, 06 Jul 2010 13:20:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OWBoP-0000xY-GU
	for grub-devel@gnu.org; Tue, 06 Jul 2010 13:20:02 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:39638)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OWBoP-0000xS-CD
	for grub-devel@gnu.org; Tue, 06 Jul 2010 13:20:01 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1OWBoN-0006rn-Si; Tue, 06 Jul 2010 17:20:00 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) id 1OWBoN-0000N8-00; Tue, 06 Jul 2010 18:19:59 +0100
Date: Tue, 6 Jul 2010 18:19:59 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100706171959.GA1165@riva.ucam.org>
References: <20100324142320.4804.63311.reportbug@localhost>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100324142320.4804.63311.reportbug@localhost>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Francesco Muzio <muziofg@email.it>, 575252-forwarded@bugs.debian.org
Subject: Re: Bug#575252: grub-pc: black frame around the background image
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
X-List-Received-Date: Tue, 06 Jul 2010 17:20:03 -0000

On Wed, Mar 24, 2010 at 03:23:20PM +0100, Francesco Muzio wrote:
> The last uploaded version of grub2 behaves bad with any resolution allowed by vbeinfo
> 
> The default background image /usr/share/images/desktop-base/moreblue-orbit-grub.png
> isn't showed in fullscreen but there is a black frame around the grub menu

(grub-devel: This was originally filed at
http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=575252.)

Yes, I see the same thing.  This is because grub_gfxterm_fullscreen
hardcodes a 10-pixel border around the edge of the screen.  If the
background is just plain black, then this is fine, but it's not very
helpful with a background image which tends to be designed for the full
screen size.

Of course designers *could* design for the full screen size minus 10
pixels all round, but it seems a rather odd requirement to place on
them; the 10-pixel border should essentially be so that text isn't drawn
too close to the edge of the screen, not so much to restrict the
background image.  And, if you're arranging for the background image to
stay on the screen and transition relatively smoothly into an OS splash
screen, then the border looks actively weird: see
http://people.canonical.com/~cjwatson/tmp/fbcon-handoff.ogv around 0:13
for an example, as Plymouth repaints the whole background image without
the black border.

What's the best way to fix this?  Perhaps the background_image command
should disregard the border?

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

