Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OEMJR-0006iL-DL
	for mharc-grub-devel@gnu.org; Tue, 18 May 2010 08:54:21 -0400
Received: from [140.186.70.92] (port=49650 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OEMJO-0006gS-Tj
	for grub-devel@gnu.org; Tue, 18 May 2010 08:54:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OEMJN-00007f-3q
	for grub-devel@gnu.org; Tue, 18 May 2010 08:54:18 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:34947)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OEMJM-00007G-Oo
	for grub-devel@gnu.org; Tue, 18 May 2010 08:54:17 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OEMJK-00074s-RK
	for grub-devel@gnu.org; Tue, 18 May 2010 12:54:14 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OEMJK-0005M6-00; Tue, 18 May 2010 13:54:14 +0100
Date: Tue, 18 May 2010 13:54:14 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100518125414.GO21862@riva.ucam.org>
References: <20100518120311.GL21862@riva.ucam.org>
	<106270736515853@192.168.2.69>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <106270736515853@192.168.2.69>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Using efi image on USB stick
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
X-List-Received-Date: Tue, 18 May 2010 12:54:20 -0000

On Tue, May 18, 2010 at 02:44:09PM +0200, Thomas Schmitt wrote:
> Colin Watson wrote:
> > http://fedoraproject.org/wiki/Anaconda/Features/UEFI :
> "Many BIOS implementations, ... do not correctly
>  handle the multiple El-Torito boot blocks"
> 
> El Torito specs (of 1995) talk of "BIOS with
> Single Boot-Image capability" in contrast to
> "BIOS with Multiple Boot-Image capability".
> I interpret the following statement as a
> prescription that single-boot BIOSes shall ignore
> further boot images:
> "Single-Image INT 19 knows nothing about
>  multiple-images, nor does it know about their
>  possible entries listed in the Booting Catalog."

I agree with you on the theory, but as we know the world is full of
buggy BIOSes and it's often hard for users to deal with this when
they're at the level of their rescue CD not working.  I was just
wondering if you had any more practical information.

> > I guess all we can do is test ...
> 
> Maybe one should publish a little test image
> which is alread yknown to work on some systems.
> (I could test with a 64 bit AMD quadcore and an
>  old 32 bit AMD of 2004.)

Yes - I was planning to do this at some point as well.  I need to get
round to upgrading xorriso first.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

