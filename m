Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Odm34-0003U8-U1
	for mharc-grub-devel@gnu.org; Tue, 27 Jul 2010 11:26:31 -0400
Received: from [140.186.70.92] (port=53260 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Odm31-0003Rw-0o
	for grub-devel@gnu.org; Tue, 27 Jul 2010 11:26:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Odm2z-0004gs-TH
	for grub-devel@gnu.org; Tue, 27 Jul 2010 11:26:26 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:34133)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Odm2z-0004gg-R7
	for grub-devel@gnu.org; Tue, 27 Jul 2010 11:26:25 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 15607B421;
	Tue, 27 Jul 2010 11:26:25 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 08E6AB4D2; Tue, 27 Jul 2010 11:26:25 -0400 (EDT)
Date: Tue, 27 Jul 2010 11:26:25 -0400
To: Doug Nazar <nazard.michi@gmail.com>
Message-ID: <20100727152625.GX2632@caffeine.csclub.uwaterloo.ca>
References: <4C4E2FC5.10607@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4C4E2FC5.10607@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: grub-devel@gnu.org, lsorense@csclub.uwaterloo.ca
Subject: Re: Big Endian fix patch (was: Re: Couple more fixes for Linux
	raid metadata 1.x support)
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
X-List-Received-Date: Tue, 27 Jul 2010 15:26:28 -0000

On Mon, Jul 26, 2010 at 09:00:53PM -0400, Doug Nazar wrote:
> I'd worried about endianess while testing. I've been spending the last 2  
> days trying to setup a QEMU powerpc64 image to run some regression  
> testing but it's taking forever (combination of old P4 computer and QEMU  
> giving me random errors from the cdrom drive).

It is faster and simpler to use an iso image with qemu rather than the
real cdrom drive.  Seems much more reliable that way.

> I'll run it through the grinder in a bit.

I have an IBM p520 here (dual core power6+ 4.2GHz).  Nothing takes long
here. :)

So with my patch I am booting of the md raid1 very successfully (other
than manually having to fix grub-mkimage run since grub-install doesn't
understand the machine yet.  I am working on fixing that now.)

Quite simply, _everything_ that accesses the superblock structure
numbers has to use endianess conversion since 1.x md superblocks are
always little endian.  0.9 is host endian all the time and hence simpler
(but also not portable).

And the checksum needs folding according to the kernel before comparing
(which I added).  Otherwise different architectures may have different
results.

-- 
Len Sorensen

