Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c6xyB-0005HV-Hc
	for mharc-grub-devel@gnu.org; Wed, 16 Nov 2016 06:01:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60798)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c6xy5-0005G9-KU
	for grub-devel@gnu.org; Wed, 16 Nov 2016 06:01:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c6xy1-0001VV-8I
	for grub-devel@gnu.org; Wed, 16 Nov 2016 06:01:29 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:54798)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1c6xy0-0001V5-V2
	for grub-devel@gnu.org; Wed, 16 Nov 2016 06:01:25 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1665978AbcKPLBU (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 16 Nov 2016 12:01:20 +0100
Date: Wed, 16 Nov 2016 12:01:20 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: arvidjaar@gmail.com, grub-devel@gnu.org
Cc: dkiper@net-space.pl
Subject: Re: [RFD] Support for installing on XFS partition?
Message-ID: <20161116110120.GK16470@router-fw-old.local.net-space.pl>
References: <da85ac05-a404-bb23-5bdf-4fa81f78b556@gmail.com>
	<20161115203005.GE16470@router-fw-old.local.net-space.pl>
	<2fcaaf35-93ce-ceb8-c714-46b52364e172@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2fcaaf35-93ce-ceb8-c714-46b52364e172@gmail.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Wed, 16 Nov 2016 11:01:33 -0000

On Wed, Nov 16, 2016 at 06:51:10AM +0300, Andrei Borzenkov wrote:
> 15.11.2016 23:30, Daniel Kiper ??????????:
> > On Sun, Nov 13, 2016 at 12:16:20PM +0300, Andrei Borzenkov wrote:
> >> Syslinux MBR supports booting off XFS partition by adjusting PBR offset
> >> (see
> >> http://repo.or.cz/syslinux.git/commit/4298786ca19e9121568ecd4cc8b79d276ccfd24a).
> >> Is it worth to support? This can only work if Syslinux MBR is actually
> >> installed, so it would give false sense success in all other cases. OTOH
> >> this could enable chainloading off XFS by explicitly loading PBR from
> >> this offset using - probably, any - bootloader.
> >
> > Make sense for me. However, I was not able to find anything/doc/spec which
> > says that 4th sector is used for PBR in XFS. Could you point such thing?
> > I would like to have some more details about that.
>
> commit a126f17f663c438ef264a459fa130951dbac780d
> Author: Paulo Alcantara <pcacjr@zytor.com>
> Date:   Fri Jun 8 16:20:15 2012 -0300
>
>     EXTLINUX: Initial XFS filesystem support
>
>     XFS filesystems are divided into a number of equally sized chunks called
>     Allocation Groups (AGs). Each AG can almost be thought of as an
>     individual filesystem that maintains its own's space usage.
>
>     Each AG has the following structure:
>          - A super block describing the overall filesystem info
>          - Free space management
>          - Inode allocation and tracking
>
>     So, due to historical reasons (SGI IRIX's design of disk layouts), the
>     first sector in the primary AG on XFS filesystems contains the
>     superblock, which is a problem with bootloaders that rely on BIOSes
> (that
>     load VBRs which are located in the first sector of the partition).
>
>     This patch adds support to the EXTLINUX installer to be able to install
>     Syslinux in an XFS partition, but with a limitation (temporarily) of

Hmmm... Do you have an idea why temporarily? Did they fix this issue
in the mean time?

>     relying on the filesystem block size being 4+ KiB, otherwise there won't
>     be enough space to store the Syslinux boot sector in the blank area
> around
>     the 2048 to 4096 bytes of the primary AG/superblock.

So, as I expected, it is not official/(properly documented?) XFS super block usage.
Does anybody discussed this with XFS maintainers? If yes then we can go SYSLINUX way.
If no then we should agree this thing with them. And at least check XFS block size
before installation.

Daniel

