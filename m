Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q2rhl-0000sJ-0D
	for mharc-grub-devel@gnu.org; Thu, 24 Mar 2011 17:04:29 -0400
Received: from [140.186.70.92] (port=42517 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q2rhi-0000sD-TQ
	for grub-devel@gnu.org; Thu, 24 Mar 2011 17:04:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q2rhh-0000NK-Um
	for grub-devel@gnu.org; Thu, 24 Mar 2011 17:04:26 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:47453)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q2rhh-0000N2-MX
	for grub-devel@gnu.org; Thu, 24 Mar 2011 17:04:25 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtps
	(TLS-1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q2rhg-00060V-7w
	for grub-devel@gnu.org; Thu, 24 Mar 2011 21:04:24 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q2rhe-0006i0-8L
	for grub-devel@gnu.org; Thu, 24 Mar 2011 21:04:22 +0000
Date: Thu, 24 Mar 2011 21:04:22 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20110324210421.GS9163@riva.ucam.org>
References: <AANLkTinz2g5qq9uhDNDyK3_gR5hRrWWt3-+12FemiZsg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTinz2g5qq9uhDNDyK3_gR5hRrWWt3-+12FemiZsg@mail.gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 212.23.3.140
Subject: Re: Query about changes to GRUB 2 for booting a physical machine
 using a virtual image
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
X-List-Received-Date: Thu, 24 Mar 2011 21:04:27 -0000

On Thu, Mar 24, 2011 at 03:58:08PM -0400, Swapnesh Chaubal wrote:
> The following entry needs to be added in GRUB2 (according to their website).
> 
> menuentry "VHD Mint 9, Linux 2.6.32-21-generic" {
> 	linux (hd0,1)/mint-9/vmlinuz-2.6.32-21-generic root=/dev/sda1
> vloop=/mint-9/mint-9-gnome-i386.vhd vlooppart=p1 quiet splash
> 	initrd (hd0,1)/mint-9/initrd.img-2.6.32-21-generic
> }
> 
> The thing which has got me perplexed is, how do they manage to make GRUB2
> understand the 'vloop' and 'vlooppart' command?

Those are not GRUB commands; they're parameters to the Linux kernel,
which GRUB just passes through as a string.  (The line-wrapping above
makes me wonder whether you made sure to put "vloop=..." on the same
line as "linux".)

> Is there a way that this can be achieved? (They do have a GRUB module
> called vboot.mod in thier grub folder).

It would be interesting to know what that does; I imagine that it's a
disk driver that causes the virtual disk image to be visible as a disk
in GRUB.  You probably need to invoke it somehow before the menuentry is
executed.

Unfortunately, as far as I can tell from
http://www.vmlite.com/index.php?option=com_content&view=article&id=51&Itemid=148,
they do not provide source code for their modifications to GRUB; all I
can find is
http://www.vmlite.com/index.php?option=com_content&view=article&id=65&Itemid=175,
which says "Coming soon, you can download our modified open source GRUB2
and VirtualBox source code that VBoot have used."  I don't think that's
good enough since they're distributing the binaries now, and are
therefore bound by the terms of the GNU General Public License.

I will contact them and ask that they remedy this situation.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

