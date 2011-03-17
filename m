Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q0Im6-0006cK-0C
	for mharc-grub-devel@gnu.org; Thu, 17 Mar 2011 15:22:22 -0400
Received: from [140.186.70.92] (port=48588 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q0Im3-0006cC-En
	for grub-devel@gnu.org; Thu, 17 Mar 2011 15:22:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Q0Im2-0006ql-Bn
	for grub-devel@gnu.org; Thu, 17 Mar 2011 15:22:19 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:39218)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Q0Im2-0006qR-5l
	for grub-devel@gnu.org; Thu, 17 Mar 2011 15:22:18 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 5423CCB8; Thu, 17 Mar 2011 15:22:17 -0400 (EDT)
Date: Thu, 17 Mar 2011 15:22:17 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20110317192217.GN343@caffeine.csclub.uwaterloo.ca>
References: <4D810D54.1020008@cfl.rr.com>
	<20110316192358.GG343@caffeine.csclub.uwaterloo.ca>
	<20110316200908.GH343@caffeine.csclub.uwaterloo.ca>
	<4D811B40.5090302@gmail.com>
	<20110316220021.GI343@caffeine.csclub.uwaterloo.ca>
	<4D8136A5.10502@gmail.com>
	<20110317160924.GL343@caffeine.csclub.uwaterloo.ca>
	<4D8236FF.1060001@gmail.com>
	<20110317184014.GM343@caffeine.csclub.uwaterloo.ca>
	<4D825A75.1000507@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4D825A75.1000507@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Subject: Re: How to debug 'out of disk' error.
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
X-List-Received-Date: Thu, 17 Mar 2011 19:22:20 -0000

On Thu, Mar 17, 2011 at 08:01:09PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> Can you dump complete drp before and after every call?

I can try.  Of course transscribing them by hand is a pain.  I wonder
if the serial port works on this thing, so I can make grub use that
(assuming I can get grub to load itself first, before hitting the
BIOS bug.  I might be able to.)

> (19:52:44) phcoder: cjwatson: may the Lennart's last message be caused
> by 4K sectors?(idk if he has 512B or 4K sectors)
> (19:56:14) cjwatson: possible; he can find out by printing
> drp->bytes_per_sector after the call to
> grub_biosdisk_get_diskinfo_int13_extensions in
> grub-core/disk/i386/pc/biosdisk.c
> (19:56:25) cjwatson: at least find out what the BIOS thinks

It's a VERY old 80G WD SATA drive.  No 4k sectors here.

By the way, making the partition smaller than 8G made it boot just
fine, so it seems the BIOS is failing with higher sector numbers only.
That's simply pathetic.

--=20
Len Sorensen

