Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aBVnW-0005cO-Sj
	for mharc-grub-devel@gnu.org; Tue, 22 Dec 2015 17:52:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56802)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1aBVnT-0005bC-Vj
	for grub-devel@gnu.org; Tue, 22 Dec 2015 17:52:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1aBVnQ-00016D-Pm
	for grub-devel@gnu.org; Tue, 22 Dec 2015 17:52:47 -0500
Received: from mout.gmx.net ([212.227.17.22]:56184)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1aBVnQ-00015j-FC
	for grub-devel@gnu.org; Tue, 22 Dec 2015 17:52:44 -0500
Received: from scdbackup.webframe.org ([91.63.109.29]) by mail.gmx.com
	(mrgmx101) with ESMTPSA (Nemesis) id 0MSZ6u-1ZmAuM49ky-00RcUa for
	<grub-devel@gnu.org>; Tue, 22 Dec 2015 23:52:43 +0100
Date: Tue, 22 Dec 2015 23:54:35 +0100
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: grub-mkrescue hfsplus GPT partition is not mountable on Linux
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
References: <5679A1C0.5020702@gmail.com>
In-Reply-To: <5679A1C0.5020702@gmail.com>
Message-Id: <8610584908695216656@scdbackup.webframe.org>
X-Provags-ID: V03:K0:h5zBVhWUsd++ko2x/yHrOHstrAajgbs3tY70yDqXDWCSTz1tNva
	/5Z3vZLzpYleD2ASDb83NtaRsAX6ajpkuw6GNoDv3cd4tvy7LY+Vz+doz5NxA2YFsiRAhxN
	b4j+xFAfcNUjRNp1zGcQUv5HvLFgLykzfKqapY6WvIY8ZkST5ZCHF8ewk+bpd+8pCFUgmuQ
	oArEh5YhNqdNY8nM0lOvg==
X-UI-Out-Filterresults: notjunk:1;V01:K0:y3jyKliR1G4=:2X3cKFY44oA+K/Rz2H+8Wc
	qBmZ2nEHn/I2AnDvRqzB4uolqIQ3yHC4gG5NKJRwV7oWMwQsrsCOuQg+kbbj6CsMYQ5Wv0ckE
	D/b7+R2w5jAEx/awLJHIaxIIfSWqEncanjZfm1Wrdes4Z+HZUqKogGHR8FzXgG6n3oZ0AylQD
	44fcBvn+v7otErzAaDvkELioXAdHqMrM4rVESVafJVvMqBPegOEp2UztF8ajA4iPecao2FgxY
	ulqvNILCBHj9PwuRlYREg/MIbnWNuLRdYCc4HnyqloXujrh7HHGqppD6x2yCJpMWeCkLn+beV
	PYscISTzZd+o4vQhiJpjzwq8og/dluxpT6LlM4fJ5bgYw/ctRUiXcE/LRSJgr0/5DPufArvnE
	UYOhoGJkIeL9GLvX9jHLJu+5U1sRviP8rPHunGvJg3fcfus+oJ0jYTK1loX9yPOQIppnVbuKw
	BXKEW/pHaPzcQrz2NH1HBABpqnaND8Cauljn4u6NEIyw3084rVZht5qZ6fM8GyAtLAZ+5Zkpy
	Han0XVech2lQrGuNaerFQ2H/h9JFfxxiW416k+SUmOSzIkmc1gwHw5WhlgYTTMAn1dVC6YeHQ
	1+v2dxhdMOEBDyaZv25AFunxIt+6rNZvrWfP8d/KBiZzPQtYJbWdNInqZgG7Rj02hoYq1rBjU
	JGSK4lfwSBnBswoSg1OsJtgViR06XhgULmgSBIYyqwULnwxF4Hw5pPbYuU7Kt2RHJ0bYjoh5v
	o+SNcvvnaChlRsI8r9gSoc0ByiD8dKqbpzbTEgwpoZOQ1WKhAR06eMnM5xLBRrWns63g3uEvp
	Qjd7x3N
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.17.22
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
X-List-Received-Date: Tue, 22 Dec 2015 22:52:49 -0000

Hi,

sorry, i misposted this answer to bug-grub, rather than grub-devel.
With the wrong subject, too. Internal thread error.

-----------------------------------------------------------------

Andrei Borzenkov wrote:
> Attempt to mount third GPR partition as HFS+ results in failure.
> Additionally it tries to interpret the first (dummy) partition, which is
> not fatal but annoying.
> [24623.487605] hfsplus: invalid secondary volume header
> [24623.487608] hfsplus: unable to find HFS+ superblock

The HFS+ failure is due to APM block size 2048.
Linux has 512 hardcoded.

We need to record APM in 2048 blocks in order to have room for the
GPT header block at byte 512. The first APM entry is at byte 2048.
The GPT entry array is after the last APM entry.

I discussed this with Vladimir Serbinenko and George Danchev (my DD)
in June 2012 when we introduced HFS+. George had the same complaint
as you.
Vladimir checked mountability with his Mac reference machine.

My assessment back then with a Linux kernel 2.6i.32 was that the
APM Block0 is not interpreted at all. Its bytes 2 and 3 tell the
block size.
The problem was with the partition map only. As soon as the filesystem
is found, the block size was no issue. (Maybe it's 512 in the filesystem.
I'd have to dig in Vladimir's contributed code.)

I even patched fs/hfsplus/part_tbl.c to make it mount on my test
machine. The patch does not match what i see in linux-4.1.6, i fear.

In linux-4.1.6/fs/hfsplus/part_tbl.c i see an iteration over
the list of partition table entries:

        do {
                ...
                pm = (struct new_pmap *)((u8 *)pm + HFSPLUS_SECTOR_SIZE);
                ...
        } while (pm->pmSig == cpu_to_be16(HFS_NEW_PMAP_MAGIC));

In fs/hfsplus/hfsplus_raw.h i see:

  #define HFSPLUS_SECTOR_SIZE        512
  #define HFSPLUS_SECTOR_SHIFT         9

The magic number of Block0 is defined in fs/hfsplus/part_tbl.c
and in fs/hfs/hfs.h
  #define HFS_DRVR_DESC_MAGIC       0x4552 /* "ER": driver descriptor map */
but not used anywhere underneath linux-4.1.6/fd.
So still not interpreted.

(The GRUB2 MBR starts by "ER\200\000". x86 CPUs take no offense.)


> apple2 is actually smaller than gpt3, and Linux kernel checks secondary
> header which is expected to be at the end of partition.

gpt3 + gpt-backup should cover the same range as apple2 + apple3.

The layout as decided by Vladimir is documented in sectiom
  GRUB2 grub-mkrescue MBR
of
  xorriso-*/doc/boot_sectors.txt
  http://bazaar.launchpad.net/~libburnia-team/libisofs/scdbackup/view/head:/doc/boot_sectors.txt

Currently around line 1540.
Ignore any mentioning of FAT. This is not implemented.
We obviously had no compelling use case.


> I am not sure what is intended here, but apparently Linux does not
> support APM

It supports APM with block size 512. If you avoid any GPT production
and use xorriso -as mkisofs option
  -apm-block-size 512 -hfsplus ...blessings.or.not...
then the result should be mountable (read-only iirc).


> so being able to access HFS+ partition via GPT is a bonus.
> In which case name "Gap1" is misleading :)

GPT "Gap1" is only the final filler up to the backup GPT.
This mountability is a quite inadverted but reliable consequence of
the layout which Vladimir and i negociated in 2012.
In absence of PreP, the HFS+ partition directly follows after
the EFI boot partition.

Actually the layout plan says that there should be a GPT partition
dedicated to HFS+.

GPT Partitions:
   The primary GPT itself covers the System Area.
   Basic Data  from   16 to  EFI-1, protects first part of ISO image
   EFI System  from  EFI to PREP-1, offers EFI image for booting
   Basic Data  from PREP to HFAT-1, protects PreP partition
   HFS+        from HFAT to TAIL-1, offers HFS+ for mounting
   Basic Data  from TAIL to GPTB-1, protects rest of ISO image (if there is)

The middle "Basic Data" would be missing because empty.
But there should be 4 GPT partitions, not 3 as in your ISO.

Might be that this was never correctly implemented.
At least libisofs/hfsplus.c only registers an APM slot named
"HFSPLUS_Hybrid" but no GPT slot.

Hrmpf. This might be the reason why HFS+ was supposed to imply
the production of GPT.
I will investigate where and how i can add a GPT partition for
HFS+ if GPT gets produced.


> And is the very first partition really needed? It is not used by GRUB
> anyway, and there is no requirement that each bit of media is covered.

Vladimir wanted it. It protects against inadverted partition editing.


Thanks for testing, guys !
It is always astounding how many roaches hide under the carpet.


Have a nice day :)

Thomas


