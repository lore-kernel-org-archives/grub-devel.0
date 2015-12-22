Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aBeeS-0003e7-M4
	for mharc-grub-devel@gnu.org; Wed, 23 Dec 2015 03:20:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38422)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1aBUW9-0002Qc-Of
	for grub-devel@gnu.org; Tue, 22 Dec 2015 16:30:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>) id 1aBUW4-00060Z-NE
	for grub-devel@gnu.org; Tue, 22 Dec 2015 16:30:49 -0500
Received: from mout.gmx.net ([212.227.15.15]:61612)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <scdbackup@gmx.net>)
	id 1aBUW4-00060N-D3; Tue, 22 Dec 2015 16:30:44 -0500
Received: from scdbackup.webframe.org ([91.63.109.29]) by mail.gmx.com
	(mrgmx001) with ESMTPSA (Nemesis) id 0MU0pN-1ZkmbC1mAz-00Ql2E;
	Tue, 22 Dec 2015 22:30:43 +0100
Date: Tue, 22 Dec 2015 22:32:35 +0100
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: bug-xorriso@gnu.org
Subject: Re: grub-mkrescue hfsplus GPT partition is not mountable on Linux
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
References: <5679A1C0.5020702@gmail.com>
In-Reply-To: <5679A1C0.5020702@gmail.com>
Message-Id: <13087584903247931228@scdbackup.webframe.org>
X-Provags-ID: V03:K0:4EKFE3VIkx5PZfcltfdM51O/DIDZqJmds8siiB9dC+Qo6C5vKwj
	eWniw+LQQmxwFqb36sbJ9nVbZeHBgmE2pEQNJrg2GM+53LAmqpcXkdBmzATsO/DmfAcbIhj
	vwHNlDRDwySK03ocI7fWHO6wyVnw7FT8p2/Cg6f5JsmnMDNXxxiD4CAoZylvA4iQOpwHVZ9
	Z4BplZjVTyibYV8SoWGNg==
X-UI-Out-Filterresults: notjunk:1;V01:K0:4XhCizW/Lj8=:gsw/BoMOPqy3tCjG6V2lFA
	w2dvoi5/7Bb1P/+UYq5b88nKHHum75qizyQrC9GTZJnBBtLr/AO6vUgNy9lgfLgol+vCwRaBg
	zC3YD1NQn2eXv0Ht0dMmaU3J/BSG1q6+zp3B/R9vieGscXWRWbFVEjz4HZSKM24d31PXEBVOY
	DboHnum8r1RB7SJUlT7Na07kwGDdjAozhR5u837c1rSEPI447mS+tdOHZYG8t5utaxKNXtMU3
	QKXVj4X65EZvS/hS0+ATezyECOj7l2hnN6OPB0qKVik+jONI3AR75DoiktULWbUH+JOO8T4xc
	EOvDVunMJF5KNCHvcEcLzJS6yHQoU5ILNBIkm/5DqNVQWsudYI9wweO+R6CdD3xfq9SP7xSet
	2kTviRUSDB9/Ypag4LaY+8NJYu/17rG11lAg3lCogvA0kx9IMBkfVtOuaSQSJ/gC0oDzr+3mw
	DVSyNeUHyn9IcwT3BMH05XxVmJUfc9OsK/7DDpIyxAZSfcnSCD8sRZj8ZIARw9s0OEJS72Bl6
	alsoeQvNQTBfkQC/46K5dilI1K6E0IwMqzdFpMOkaNOZFGHeUj4jkjjyDwATYPmtXrky3YKB3
	M4Nzb6mnga6XpBeKCOFUXQpw3ebReMkKU9Bs3L3jDiss3CqCyHrL5TCUFxAM90l10GIHSbugY
	1+Ez2rCHpRvET6W9CI8UWJMtni6JNt8QgrbapE7nVJJ5e6Kpn2EtgZsBKawcE2FrKrDYefwoI
	cuf7u6HmQskaPgULFHsqGKXvktYD1pc4cCULXgJA3BGf9a5eZ0nT5Pk4OrQYvDRrqRz28sRJf
	MzoDerD
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.15.15
X-Mailman-Approved-At: Wed, 23 Dec 2015 03:20:02 -0500
Cc: bug-grub@gnu.org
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
X-List-Received-Date: Tue, 22 Dec 2015 21:30:51 -0000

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


