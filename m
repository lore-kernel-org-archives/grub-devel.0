Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NIVaZ-00088H-NG
	for mharc-grub-devel@gnu.org; Wed, 09 Dec 2009 18:04:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NIVaX-00087L-8j
	for grub-devel@gnu.org; Wed, 09 Dec 2009 18:04:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NIVaR-00086h-IA
	for grub-devel@gnu.org; Wed, 09 Dec 2009 18:04:52 -0500
Received: from [199.232.76.173] (port=38269 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NIVaQ-00086Y-H9
	for grub-devel@gnu.org; Wed, 09 Dec 2009 18:04:46 -0500
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:55574)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NIVaP-0001Cq-Uh
	for grub-devel@gnu.org; Wed, 09 Dec 2009 18:04:46 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NIVaO-000225-Gu
	for grub-devel@gnu.org; Wed, 09 Dec 2009 23:04:44 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NIVaO-0002MI-00; Wed, 09 Dec 2009 23:04:44 +0000
Date: Wed, 9 Dec 2009 23:04:43 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091209230443.GH6439@riva.ucam.org>
References: <20091207142806.GB6439@riva.ucam.org>
	<20091207172522.GA31361@riva.ucam.org>
	<20091209214915.GF7093@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091209214915.GF7093@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [RFC] Dynamic device.map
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
X-List-Received-Date: Wed, 09 Dec 2009 23:04:54 -0000

On Wed, Dec 09, 2009 at 10:49:15PM +0100, Robert Millan wrote:
> On Mon, Dec 07, 2009 at 05:25:22PM +0000, Colin Watson wrote:
> > Ah, I hadn't noticed r1870, sorry. Am I right in believing that my patch
> > is obsolete, then?
> 
> I'm not completely sure, but it seems so.  Sorry about that :-(

Don't apologise for doing something before I got round to it! :-)

> Anyhow, if you find more issues with systems that have no device.map, help
> is welcome fixing those of course.

I'm trying to figure out how to make Debian's grub-installer operate
without a device.map; it has various legacy bits and pieces that need
conversion, and I'm working on these.

Along the way, though, I noticed that grub-install still unconditionally
creates a device.map. This seems likely to become confusing if devices
are changing around a lot, since it's never updated. I'd like to get to
the point where it doesn't do this by default. How about we add support
for an option to disable this, and make grub-installer and the Debian
maintainer scripts pass it once they're ready? Some time later, we can
flip the default value.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


