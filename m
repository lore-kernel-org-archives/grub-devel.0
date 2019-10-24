Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iNevL-0004Aa-7f
	for mharc-grub-devel@gnu.org; Thu, 24 Oct 2019 11:21:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46839)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iNevG-00043k-Tm
 for grub-devel@gnu.org; Thu, 24 Oct 2019 11:21:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iNevF-0003I3-N9
 for grub-devel@gnu.org; Thu, 24 Oct 2019 11:21:10 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:59471)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iNevF-0003Hr-Bo
 for grub-devel@gnu.org; Thu, 24 Oct 2019 11:21:09 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35634 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1927604AbfJXPVG (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 24 Oct 2019 17:21:06 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 24 Oct 2019 17:21:04 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <MChang@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] lvm: add lvm cache logical volume handling
Message-ID: <20191024152104.u3uywhpknw2sjwmi@tomti.i.net-space.pl>
References: <20191016061516.32129-1-mchang@suse.com>
 <20191023104823.uxaqf5uxkr6jr3lx@tomti.i.net-space.pl>
 <20191024044351.GA8270@mazu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191024044351.GA8270@mazu>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 24 Oct 2019 15:21:12 -0000

On Thu, Oct 24, 2019 at 04:43:58AM +0000, Michael Chang wrote:
> On Wed, Oct 23, 2019 at 12:48:23PM +0200, Daniel Kiper wrote:
> > On Wed, Oct 16, 2019 at 06:15:30AM +0000, Michael Chang wrote:
> > > The lvm cache logical volume is the logical volume consisting of the
> > > original and the cache pool logical volume. The original is usually on a
> > > larger and slower storage device while the cache pool is on a smaller
> > > and faster one. The performance of the original volume can be improved
> > > by storing the frequently used data on the cache pool to utilize the
> > > greater performance of faster device.
> > >
> > > The default cache mode "writethrough" ensures that any data written will
> > > be stored both in the cache and on the origin LV, therefore grub can go
> > > straight to read the original lv as no data loss is guarenteed.
> > >
> > > The second cache mode is "writeback", which delays writing from the
> > > cache pool back to the origin LV to have increased performance. The
> > > drawback is potential data loss if losing the associated cache device.
> > >
> > > During the boot time grub reads the LVM offline i.e. LVM volumes are not
> > > activated and mounted, IMHO it should be fine to read directly from
> > > original lv since all cached data should have been flushed back in the
> > > process of taking it offline.
> >
> > Is it possible to enforce all GRUB writes to the original device instead
> > of cache during installation process?
>
> I couldn't give concrete answer whether it is possible, but it sounds to
> me not good idea because in general bypassing the cache could
> potentially break the consistency of data and the data being cached.
>
> Perhaps some system calls could help to sync the data out of the lvm
> cache to the original LV during installation process. It seems fsync
> does it for us, but I didn't have good idea either if it is enough.

May I ask you to investigate that and if it is needed add required
install code. I mean fsync(), etc.

Daniel

