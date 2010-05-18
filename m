Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OEKio-0007YS-At
	for mharc-grub-devel@gnu.org; Tue, 18 May 2010 07:12:26 -0400
Received: from [140.186.70.92] (port=50846 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OEKil-0007Ws-2S
	for grub-devel@gnu.org; Tue, 18 May 2010 07:12:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OEKih-0003la-RJ
	for grub-devel@gnu.org; Tue, 18 May 2010 07:12:22 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:52894)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OEKih-0003lM-MJ
	for grub-devel@gnu.org; Tue, 18 May 2010 07:12:19 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1OEKig-0002XS-C8; Tue, 18 May 2010 11:12:18 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) id 1OEKif-0004cR-00; Tue, 18 May 2010 12:12:17 +0100
Date: Tue, 18 May 2010 12:12:17 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100518111217.GK21862@riva.ucam.org>
References: <4BF1B99C.5050807@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4BF1B99C.5050807@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Thomas Schmitt <scdbackup@gmx.net>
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
X-List-Received-Date: Tue, 18 May 2010 11:12:25 -0000

On Mon, May 17, 2010 at 11:48:12PM +0200, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Thanks to Seth Goldberg's and Jordan Uggla's testing it was discovered
> how to make same iso bootable on EFI as both cdrom and usb stick. For
> this it's needed in addition to el-torito to add a partition table with
> a partition type 0xef pointing to the EFI image.

I ran across http://fedoraproject.org/wiki/Anaconda/Features/UEFI the
other day, which says that a number of BIOSes fail to handle multiple El
Torito boot images correctly.  You seem to be taking a somewhat
different approach; does it avoid this problem?  I don't know how well
BIOSes handle MBR partition tables on CD-ROMs.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

