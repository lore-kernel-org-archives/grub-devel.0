Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hQqTi-0000n5-M8
	for mharc-grub-devel@gnu.org; Wed, 15 May 2019 05:45:38 -0400
Received: from eggs.gnu.org ([209.51.188.92]:57730)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hQqTf-0000kx-Ip
	for grub-devel@gnu.org; Wed, 15 May 2019 05:45:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hQqTe-0000wU-5V
	for grub-devel@gnu.org; Wed, 15 May 2019 05:45:35 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:48827)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hQqTd-0000p8-RV
	for grub-devel@gnu.org; Wed, 15 May 2019 05:45:34 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42318 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1900661AbfEOJpZ (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 15 May 2019 11:45:25 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 15 May 2019 11:45:23 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Thomas Schmitt <scdbackup@gmx.net>
Cc: grub-devel@gnu.org, schierlm@gmx.de
Subject: Re: grub-mkrescue: Problem with MBR partition table at start of EFI
	partition
Message-ID: <20190515094523.tsuvvfl6zig7tgru@tomti.i.net-space.pl>
References: <20190513210436.wdtmjtrertczuwf7@tomti.i.net-space.pl>
	<281286794407496054@scdbackup.webframe.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <281286794407496054@scdbackup.webframe.org>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Wed, 15 May 2019 09:45:36 -0000

On Tue, May 14, 2019 at 08:04:01AM +0200, Thomas Schmitt wrote:
> Hi,
>
> Daniel Kiper wrote:
> > may I ask you to write a summary of your findings,
>
> A Macbook took offense from the MBR partition table entry in the EFI FAT
> image which grub-mkrescue produces by help of mformat(1).
> Vladimir stated that this partition table entry is not intentional and
> that the information in block 0, which would be missing after using mformat
> option -k, is probably not needed.

Again, this is an FDD 2880K image and there is no MBR there. Your
interpretation is wrong. I think that simply some Macbooks have issues
with such FDD images.

> Vladimir's proposal to look into the EFI partitions of MS-Windows ISOs
> led to the insight that their MBR partition table space is filled with
> cleartext. I.e. not-zero is usual. Credibly looking partition table entry
> starting at LBA 0 is not usual.
>
> (Further we learned that Microsoft has its own protocol implemented in EFIs
>  by which they boot USB sticks with MBR partitioning and no partition of
>  type 0xEF.)

What kind of image is used on MS ISO Win image? FDD or HDD one? If FDD
then you cannot interpret boot sector as MBR. This is wrong.

> > what works and what does not
>
> The only thing that was found to not work is a MBR partition entry 1 which
> starts at LBA 0. Probably it needs to have non-zero block count and non-zero
> type.

Again, on what type of image? FDD or HDD?

> > how the issue should be fixed
>
> Safest seems to be not to change the mformat run in grub-mkrescue but
> rather to postprocess its result, e.g. before the run of mcopy which
> populates the image.
> Postprocessing would mean to zeroize the whole range of MBR partition
> table entries. That's bytes 446 to 509 of the FAT image.

I would not do that blindly. First of all look at mformat code and check
why above mentioned data is not zeroed. If this is not obvious ask
authors about that. Please CC grub-devel then too.

> > why this fix should land in the upcoming release.
>
> It may well wait until the start of the next release cycle, although i deem
> it easy to test and of low risk. Most Linux distros have zeros where i
> propose to put them. They make their EFI images by mkfs.fat(8).

If mkfs.fat images work on Macbooks then I would leave mformat as
default and add an option to switch between mformat and mkfs.fat.
Or we can try to create HDD image using mformat. Or both.

Daniel

