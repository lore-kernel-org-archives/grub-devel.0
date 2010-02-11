Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NfYHL-0005wQ-NC
	for mharc-grub-devel@gnu.org; Thu, 11 Feb 2010 07:36:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NfYHK-0005vw-6u
	for grub-devel@gnu.org; Thu, 11 Feb 2010 07:36:18 -0500
Received: from [199.232.76.173] (port=36897 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NfYHJ-0005vm-4l
	for grub-devel@gnu.org; Thu, 11 Feb 2010 07:36:17 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <cjwatson@ubuntu.com>) id 1NfYHH-0008AX-L1
	for grub-devel@gnu.org; Thu, 11 Feb 2010 07:36:16 -0500
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:39881)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NfYHH-0008AR-8w
	for grub-devel@gnu.org; Thu, 11 Feb 2010 07:36:15 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NfYHF-0006aA-S9
	for grub-devel@gnu.org; Thu, 11 Feb 2010 12:36:13 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NfYHF-0001Aj-00; Thu, 11 Feb 2010 12:36:13 +0000
Date: Thu, 11 Feb 2010 12:36:13 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100211123612.GA4409@riva.ucam.org>
References: <a5d587fb1002110136l420b5745l655ab8bac8d5026e@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a5d587fb1002110136l420b5745l655ab8bac8d5026e@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Grub2 usability [Was: Simplified Chinese screenshots]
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
X-List-Received-Date: Thu, 11 Feb 2010 12:36:18 -0000

On Thu, Feb 11, 2010 at 10:36:04AM +0100, Michal Suchanek wrote:
> I haven't read those FUDs but it's completely true that it's much more
> likely to get your box hosed if you install grub2 than any other boot
> loader I tried so far.
> 
> There has been no issue with grub legacy for ages (probably due to
> lack of any development whatsoever) but there were at least two
> different bugs in Debian grub2 packages which would render a box
> unbootable by just upgrading grub2.
> 
> The fact is that grub2 is usable for may things but is still under
> development and so far is not stable, at least not at the level of
> stability users expect from stable or even testing Debian packages.
> 
> I would gladly recommend grub2 rescue disk as a backup solution or
> feature preview but grub2 as the primary bootloader is a pain in the
> backside.

It is, of course, hardly surprising that we need experience of people
running GRUB 2 as their primary boot loader in order to shake this sort
of thing out, so I'm comfortable with the fact that we are actually
doing this now.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


