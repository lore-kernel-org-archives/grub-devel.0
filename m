Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c6kMx-0006uv-DK
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2016 15:30:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42138)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c6kMv-0006td-0Z
	for grub-devel@gnu.org; Tue, 15 Nov 2016 15:30:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c6kMr-0002s7-2D
	for grub-devel@gnu.org; Tue, 15 Nov 2016 15:30:13 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:52738)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1c6kMq-0002p7-DB
	for grub-devel@gnu.org; Tue, 15 Nov 2016 15:30:09 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1666768AbcKOUaF (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 15 Nov 2016 21:30:05 +0100
Date: Tue, 15 Nov 2016 21:30:05 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: arvidjaar@gmail.com, grub-devel@gnu.org
Subject: Re: [RFD] Support for installing on XFS partition?
Message-ID: <20161115203005.GE16470@router-fw-old.local.net-space.pl>
References: <da85ac05-a404-bb23-5bdf-4fa81f78b556@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <da85ac05-a404-bb23-5bdf-4fa81f78b556@gmail.com>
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
X-List-Received-Date: Tue, 15 Nov 2016 20:30:14 -0000

On Sun, Nov 13, 2016 at 12:16:20PM +0300, Andrei Borzenkov wrote:
> Syslinux MBR supports booting off XFS partition by adjusting PBR offset
> (see
> http://repo.or.cz/syslinux.git/commit/4298786ca19e9121568ecd4cc8b79d276ccfd24a).
> Is it worth to support? This can only work if Syslinux MBR is actually
> installed, so it would give false sense success in all other cases. OTOH
> this could enable chainloading off XFS by explicitly loading PBR from
> this offset using - probably, any - bootloader.

Make sense for me. However, I was not able to find anything/doc/spec which
says that 4th sector is used for PBR in XFS. Could you point such thing?
I would like to have some more details about that.

Daniel

