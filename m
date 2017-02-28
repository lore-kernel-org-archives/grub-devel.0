Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cimYu-0003xz-SQ
	for mharc-grub-devel@gnu.org; Tue, 28 Feb 2017 13:31:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36139)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1cimYs-0003xR-Jt
	for grub-devel@gnu.org; Tue, 28 Feb 2017 13:31:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1cimYp-0007q1-GO
	for grub-devel@gnu.org; Tue, 28 Feb 2017 13:31:46 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:36740)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
	id 1cimYp-0007pe-CH
	for grub-devel@gnu.org; Tue, 28 Feb 2017 13:31:43 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 93149C0086; Tue, 28 Feb 2017 13:31:41 -0500 (EST)
Date: Tue, 28 Feb 2017 13:31:41 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-probe for nested BSD partition on Linux (was: [PATCH 1/1]
	add --partuuid to probe)
Message-ID: <20170228183141.GA31496@csclub.uwaterloo.ca>
References: <CAEaD8JOz3M_6iFog5XD21xG4eaB6G8qVeUpMf_XRitWmADP+zA@mail.gmail.com>
	<fbdd45a9-e7e1-70c6-b64c-6579c0c537f1@gmail.com>
	<CAEaD8JOkEC1_Y+BBcBBUS36uJcfFVDQZPU7KYZxKvVOJd5BkxQ@mail.gmail.com>
	<b887abcb-aaa5-f524-cf9a-fb5c9fdd88b9@gmail.com>
	<CAEaD8JOC7fSLOtbKo+2LpPj_3qe0nY-MT7eZu367bh=0P=2U7w@mail.gmail.com>
	<2e48f17a-20d7-c9cb-2300-1bc5fec88f12@gmail.com>
	<CAEaD8JM0_Knt03i2E25qTs5Npc1KXDnhso_3cpPXxANKjPn0Lw@mail.gmail.com>
	<cbe1305b-c3df-e41f-1871-d912dd40f749@gmail.com>
	<CAEaD8JOqUsos7KOd6Q0-dOze0tk=AifAbVFm8XyjvNCx9mZRsA@mail.gmail.com>
	<e93cd9f3-4193-7550-ce2d-ea04d937dca2@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e93cd9f3-4193-7550-ce2d-ea04d937dca2@gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 129.97.134.17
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
X-List-Received-Date: Tue, 28 Feb 2017 18:31:47 -0000

On Tue, Feb 28, 2017 at 08:13:53PM +0300, Andrei Borzenkov wrote:
> Sorry? vda7 is 256M, how can you suddenly pretend it is 2G?
> 
> 10:~ # fdisk -l /dev/vda
> Disk /dev/vda: 5 GiB, 5368709120 bytes, 10485760 sectors
> Units: sectors of 1 * 512 = 512 bytes
> Sector size (logical/physical): 512 bytes / 512 bytes
> I/O size (minimum/optimal): 512 bytes / 512 bytes
> Disklabel type: dos
> Disk identifier: 0x882b18da
> 
> Device     Boot   Start      End Sectors  Size Id Type
> /dev/vda1          2048  2099199 2097152    1G 83 Linux
> /dev/vda2       2099200  6293503 4194304    2G a6 OpenBSD
> /dev/vda3       6293504 10485759 4192256    2G  5 Extended
> /dev/vda5       6295552  6819839  524288  256M 83 Linux
> /dev/vda6       6821888  7346175  524288  256M 83 Linux
> 10:~ # fdisk -l /dev/vda2
> Disk /dev/vda2: 2 GiB, 2147483648 bytes, 4194304 sectors
> Geometry: 16 heads, 63 sectors/track, 10402 cylinders
> Units: sectors of 1 * 512 = 512 bytes
> Sector size (logical/physical): 512 bytes / 512 bytes
> I/O size (minimum/optimal): 512 bytes / 512 bytes
> Disklabel type: bsd
> 
> Slice   Start      End  Sectors  Size Type     Fsize Bsize Cpg
> a     2099200  2623488   524289  256M boot         0     0   0
> b     2099200  2623488   524289  256M unused       0     0   0
> c     2099200  6293503  4194304    2G unused       0     0   0
> d           0 10485215 10485216    5G unused       0     0   0
> 
> Partition table entries are not in disk order.

Well that does look mostly sane for an ancient BSD version.

Slice a is the rootfs for BSD

Slice b should traditionally be swap, but appears to be unused here,
and for some reason uses the same part of the disk as slice a, which
does look odd.  Maybe since the type is unknown, it doesn't matter.

Slice c is the whole partition containing the slices (vda2)

Slice d is the whole disk (vda), which apparently hasn't been used in
BSD for a couple of decades now, if wikipedia can be trusted.

So if linux only bothers to count the partition with a type that isn't
unused, then it probably makes sense.  That appears to be what the
partition parsing code does.

The start being the same as the start of vda2 does seem odd given it
appears that you are supposed to leave space at the start (1 track
recommended, or 64 sectors), and it appears the disklabel is at sector
1 (0 being the first), so it doesn't seem like having your filesystem
start there would be safe unless the filesystem has reserved space at
the start for such things.

-- 
Len Sorensen

