Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NjBmE-0005y1-Rr
	for mharc-grub-devel@gnu.org; Sun, 21 Feb 2010 08:23:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NjBmD-0005wv-Dy
	for grub-devel@gnu.org; Sun, 21 Feb 2010 08:23:13 -0500
Received: from [140.186.70.92] (port=37623 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NjBmC-0005wC-E5
	for grub-devel@gnu.org; Sun, 21 Feb 2010 08:23:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NjBmA-0006Hj-4m
	for grub-devel@gnu.org; Sun, 21 Feb 2010 08:23:12 -0500
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:55589)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NjBm9-0006Hb-VG
	for grub-devel@gnu.org; Sun, 21 Feb 2010 08:23:10 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NjBm8-0007gz-6x
	for grub-devel@gnu.org; Sun, 21 Feb 2010 13:23:08 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NjBm7-0006tY-00; Sun, 21 Feb 2010 13:23:07 +0000
Date: Sun, 21 Feb 2010 13:23:07 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100221132307.GQ4409@riva.ucam.org>
References: <fecbf8581002210200pe0a4d81n4751042bfc1cf90d@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fecbf8581002210200pe0a4d81n4751042bfc1cf90d@mail.gmail.com>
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
X-List-Received-Date: Sun, 21 Feb 2010 13:23:13 -0000

On Sun, Feb 21, 2010 at 11:00:57AM +0100, Robo L wrote:
> As a second I would like to understand how it works with the printing,
> because I spent much time reversed analysis and still I can not understand
> who, where and when print the first inverted message "Welcome to GRUB!".

grep should have found it ... it's in kern/main.c, in the grub_main
function.

> btw: for test I remove all Welcome message from binary (search for full
> disk, MBR too) files and message is still printing :-)

This is free software.  Rebuild the source, don't edit the binary :-)

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


