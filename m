Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xl9BJ-0001DU-MW
	for mharc-grub-devel@gnu.org; Sun, 02 Nov 2014 23:23:53 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33390)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Xl9BE-0001DO-8u
	for grub-devel@gnu.org; Sun, 02 Nov 2014 23:23:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Xl9B9-00032E-UX
	for grub-devel@gnu.org; Sun, 02 Nov 2014 23:23:48 -0500
Received: from mail-pa0-x229.google.com ([2607:f8b0:400e:c03::229]:60992)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Xl9B9-00032A-Lx
	for grub-devel@gnu.org; Sun, 02 Nov 2014 23:23:43 -0500
Received: by mail-pa0-f41.google.com with SMTP id rd3so11397384pab.14
	for <grub-devel@gnu.org>; Sun, 02 Nov 2014 20:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:subject:message-id:references:mime-version
	:content-type:content-disposition:in-reply-to:user-agent;
	bh=8ZaMuYvD8LRogbFzxAt5HRGczAZZuwuEb+eohgDMhcg=;
	b=d76wcwto6u/iSS/27l0wjaA6m0gH/cYu2fxK9AnWn+iWXfTyWSgF8NFiJCvTovi9+Y
	WW9jNtxuQU0gbUBcpEiI3oVmmji6AEG/QnCvN4u4warugluhBHL0uWPmAPRxWamVpfhj
	OcHqX2k25rR4I5UyX7gfeONsD3fLRGJW7s70qhrhA+mDmP4nEHRMIb38dZn5xjud/ogw
	cUxrc6zKNrUuFlSeLpqFH56bH2HhHJ9AgoVz9Kcd6DcrQohFYE8H/4Qs5elYRDyCBEK9
	32kAZZR8mJ5woyV/9dUwyKG37i0TOgZj3jUCTfxz+wVvaX5EX8gX3rrRqkM9le3O1ywh
	+CJA==
X-Received: by 10.70.96.36 with SMTP id dp4mr1075206pdb.116.1414988622032;
	Sun, 02 Nov 2014 20:23:42 -0800 (PST)
Received: from linux-dsax.tai.apac.novell.com ([130.57.30.250])
	by mx.google.com with ESMTPSA id
	pe6sm10935041pac.21.2014.11.02.20.23.39 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 02 Nov 2014 20:23:41 -0800 (PST)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Mon, 3 Nov 2014 12:17:13 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: workaround install boot on btrfs with windows partition scheme
Message-ID: <20141103041713.GB7083@linux-dsax.tai.apac.novell.com>
References: <20141030083243.GA7083@linux-dsax.tai.apac.novell.com>
	<CAA91j0UzByopA2oimUwba=bcuOcU47XHq1Leb8+CvbYTvWK5Fg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAA91j0UzByopA2oimUwba=bcuOcU47XHq1Leb8+CvbYTvWK5Fg@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c03::229
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 03 Nov 2014 04:23:52 -0000

On Thu, Oct 30, 2014 at 03:42:29PM +0300, Andrei Borzenkov wrote:
> On Thu, Oct 30, 2014 at 11:32 AM, Michael Chang <mchang@suse.com> wrote:
> > Many shipped Windows created it's first partition aligned in 63
> > (cylinder) and therefore can't offer enough room for core.img. Even
> > worse the partitions has been created as logical.
> >
> >  > sudo /sbin/fdisk -l
> > Disk /dev/sda: 64.4 GB, 64424509440 bytes, 125829120 sectors
> > Units = sectors of 1 * 512 = 512 bytes
> > Sector size (logical/physical): 512 bytes / 512 bytes
> > I/O size (minimum/optimal): 512 bytes / 512 bytes
> > Disk label type: dos
> > Disk identifier: 0x0001c622
> >
> >    Device Boot      Start         End      Blocks   Id  System
> >    /dev/sda1              63     2056319     1028128+   b  W95 FAT32
> >    /dev/sda2   *     2058240   125829119    61885440    f  W95 Ext'd
> >    (LBA)
> >    /dev/sda5         2060288     5302271     1620992   82  Linux swap /
> >    Solaris
> >    /dev/sda6         5304320    47247359    20971520   83  Linux
> >    /dev/sda7        47249408   125804543    39277568   83  Linux
> >
> > This leaves us currently no option to succeed in installation if boot is
> > on btrfs, or any other filesystems that block lists can't be used and
> > core.img must be embedded in order to be reliably addressed.
> >
> > The attached patch try to workaround this scenario by placing the core.img
> > in filesystem's (btrfs) bootloader embedding area if available to overcome
> > the too small MBR gap which gets loaded by boot.img placed in MBR.
> >
> > Please kindly review the patch or suggests for how to fix this scenario
> > sanely.
> >
> 
> Well, I suggested something similar a way back
> 
> http://marc.info/?t=139175229300004&r=1&w=2

Thanks.

> 
> I still believe this is more flexible; in particular, /boot/grub on
> btrfs has problems with unwritable grubenv (quite a few people are hit
> by this now, when openSUSE defaults to single btrfs partition) so
> having separate /boot as ext2 makes sense.

But we can't constrain people from creating this setup if it makes sense
to them. For example they want to manage important kernel updates via
btrfs snapshots, etc.

> 
> Your approach looks too special cased for default (open)SUSE configuration.

The idea is basically treating the filesystem bootloader location as a
fallback install to the (preferred) mbr gaps, just like the blocklist
install will be used when embedding is not possible and core.img is
placed on filesystem.

The users of grub-install/grub-bios-setup may get used to take only stage1
install location into account and let the tools to figure out most feasible
setups for them, they don't have to care about where core.img will be placed
as this is what grub tools would make the best decision for them.

But I'm also second to your approach as it offers more flexibilty to
default behavior and can allow custom cases. With your patch (Will it
eventually be megerd into mainline by the way ?) this patch may not be
necessary, although it helps in setting up the bootloader by
grub-install witj less hassle, as it always did imho.

regards,
Michael

> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

