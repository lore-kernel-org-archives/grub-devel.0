Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dv8o9-0000gY-BF
	for mharc-grub-devel@gnu.org; Thu, 21 Sep 2017 17:14:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33148)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1dv8o7-0000gE-0v
	for grub-devel@gnu.org; Thu, 21 Sep 2017 17:14:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1dv8o5-0001jp-Ry
	for grub-devel@gnu.org; Thu, 21 Sep 2017 17:14:51 -0400
Received: from caffeine.csclub.uwaterloo.ca
	([2620:101:f000:4901:c5c:0:caff:e12e]:60279)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
	id 1dv8o5-0001ja-NA
	for grub-devel@gnu.org; Thu, 21 Sep 2017 17:14:49 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id E2A12C1578; Thu, 21 Sep 2017 17:14:48 -0400 (EDT)
Date: Thu, 21 Sep 2017 17:14:48 -0400
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: Frank Scheiner <frank.scheiner@web.de>,
	Daniel Kahn Gillmor <dkg@fifthhorseman.net>,
	Mathieu Malaterre <malat@debian.org>,
	Milan Kupcevic <milan@physics.harvard.edu>,
	debian-powerpc@lists.debian.org, grub-devel@gnu.org
Subject: Re: debian-installer: please default to grub-ieee1275 on powerpc
	instead of yaboot
Message-ID: <20170921211448.e4m7txg4ye2c4g5t@csclub.uwaterloo.ca>
References: <0d352447-65f2-c54f-271d-25ed339f6011@physik.fu-berlin.de>
	<28fb6bdb-b429-3cc0-de2a-150861e43ccd@web.de>
	<20170921143237.ukfdr57u5ypxixtq@csclub.uwaterloo.ca>
	<75c02437-dba0-8a99-e1dd-d2409fea9caa@physik.fu-berlin.de>
	<20170921170224.2zzguz5o2ktcz4u5@csclub.uwaterloo.ca>
	<462ce670-a0df-279d-5db1-eee75feca2da@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <462ce670-a0df-279d-5db1-eee75feca2da@physik.fu-berlin.de>
User-Agent: NeoMutt/20170113 (1.7.2)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2620:101:f000:4901:c5c:0:caff:e12e
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 21 Sep 2017 21:14:52 -0000

On Thu, Sep 21, 2017 at 10:37:43PM +0200, John Paul Adrian Glaubitz wrote:
> I have one POWER7 machine that has been provided to me by IBM for testing
> purposes and to host one of our buildds. I have performed a test installation
> of openSUSE Tumbleweed on it.
> 
> Here's the partitioning scheme that is being used:
> 
> (parted) p
> Model: Virtio Block Device (virtblk)
> Disk /dev/vda: 42.9GB
> Sector size (logical/physical): 512B/512B
> Partition Table: msdos
> Disk Flags:
> 
> Number  Start   End     Size    Type     File system     Flags
>  1      1049kB  2097kB  1049kB  primary                  boot, prep, type=41
>  2      2097kB  2163MB  2161MB  primary  linux-swap(v1)  type=82
>  3      2163MB  18.9GB  16.7GB  primary  btrfs           type=83
>  4      18.9GB  42.9GB  24.0GB  primary  xfs             type=83
> 
> (parted)
> 
> Interestingly, /boot is part of the btrfs filesystem:
> 
> linux-mfl2:~ # mount | grep boot
> /dev/vda3 on /boot/grub2/powerpc-ieee1275 type btrfs (rw,relatime,space_cache,subvolid=261,subvol=/@/boot/grub2/powerpc-ieee1275)
> linux-mfl2:~ #

Well as long as grub can read that, then no problem.  So as long as
grub-install is including btrfs support in the grub image placed in the
prep boot partition, then /boot can be on btrfs.  That is almost certainly
the case.

> Ok, so I guess we can basically rule out GPT for the default label even
> on POWER systems. I would therefore then vote for using MS-DOS partition
> tables on POWER systems, i.e. what is already used now.

For powerpc/ppc64 I would agree.  For ppc64el GPT should be fine, and
I believe someone said that is in fact what they have done since it is
power8+ only.

> So, MS-DOS partition tables will not work at all on a Mac, correct?

Not as far as I know.  And given the apple partition table is better
anyhow, why would you want to?

-- 
Len Sorensen

