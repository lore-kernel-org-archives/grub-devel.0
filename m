Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iWfqY-0004gG-IO
	for mharc-grub-devel@gnu.org; Mon, 18 Nov 2019 07:09:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:55904)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iWfqW-0004ek-F5
 for grub-devel@gnu.org; Mon, 18 Nov 2019 07:09:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iWfqV-0002sy-2e
 for grub-devel@gnu.org; Mon, 18 Nov 2019 07:09:32 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:53415)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iWfqU-0002ov-K1
 for grub-devel@gnu.org; Mon, 18 Nov 2019 07:09:31 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49258 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1932388AbfKRMJ0 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 18 Nov 2019 13:09:26 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 18 Nov 2019 13:09:23 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <MChang@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] lvm: add lvm cache logical volume handling
Message-ID: <20191118120923.7x4yr2hdt4jpgpoa@tomti.i.net-space.pl>
References: <20191016061516.32129-1-mchang@suse.com>
 <20191023104823.uxaqf5uxkr6jr3lx@tomti.i.net-space.pl>
 <20191024044351.GA8270@mazu>
 <20191024152104.u3uywhpknw2sjwmi@tomti.i.net-space.pl>
 <20191118080515.GA22406@mazu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191118080515.GA22406@mazu>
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
X-List-Received-Date: Mon, 18 Nov 2019 12:09:33 -0000

On Mon, Nov 18, 2019 at 08:05:22AM +0000, Michael Chang wrote:
> On Thu, Oct 24, 2019 at 05:21:04PM +0200, Daniel Kiper wrote:
> > On Thu, Oct 24, 2019 at 04:43:58AM +0000, Michael Chang wrote:
> > > On Wed, Oct 23, 2019 at 12:48:23PM +0200, Daniel Kiper wrote:
> > > > On Wed, Oct 16, 2019 at 06:15:30AM +0000, Michael Chang wrote:
> > > > > The lvm cache logical volume is the logical volume consisting of the
> > > > > original and the cache pool logical volume. The original is usually on a
> > > > > larger and slower storage device while the cache pool is on a smaller
> > > > > and faster one. The performance of the original volume can be improved
> > > > > by storing the frequently used data on the cache pool to utilize the
> > > > > greater performance of faster device.
> > > > >
> > > > > The default cache mode "writethrough" ensures that any data written will
> > > > > be stored both in the cache and on the origin LV, therefore grub can go
> > > > > straight to read the original lv as no data loss is guarenteed.
> > > > >
> > > > > The second cache mode is "writeback", which delays writing from the
> > > > > cache pool back to the origin LV to have increased performance. The
> > > > > drawback is potential data loss if losing the associated cache device.
> > > > >
> > > > > During the boot time grub reads the LVM offline i.e. LVM volumes are not
> > > > > activated and mounted, IMHO it should be fine to read directly from
> > > > > original lv since all cached data should have been flushed back in the
> > > > > process of taking it offline.
> > > >
> > > > Is it possible to enforce all GRUB writes to the original device instead
> > > > of cache during installation process?
> > >
> > > I couldn't give concrete answer whether it is possible, but it sounds to
> > > me not good idea because in general bypassing the cache could
> > > potentially break the consistency of data and the data being cached.
> > >
> > > Perhaps some system calls could help to sync the data out of the lvm
> > > cache to the original LV during installation process. It seems fsync
> > > does it for us, but I didn't have good idea either if it is enough.
> >
> > May I ask you to investigate that and if it is needed add required
> > install code. I mean fsync(), etc.
>
> As far as what I learned, the fsync did not write back dirty cache to
> the orginal device, instead it would update associated cache metadata to
> complete the write transaction with the cache device and then having the
> write cache up to date. Without the operation, metadata is commited
> every second and data would be completely lost/evaporated if power
> failure happened in between.
>
> To write back dirty cache, as lvm cache did not support dirty cache
> flush per block range, there'no way to do it for file. Instead the
> "cleaner" policy is implemented and can be used to write back "all"
> dirty blocks in a cache, which effectively drain all dirty cache
> gradually to attain and last in the "clean" state, which can be useful
> for shrinking or decommissioning a cache. The result and effect is not
> what we are looking for here.
>
> In conclusion, it seems no way to enforce all grub writes to the
> original device. That means grub may suffer from power failure that
> leads to dirty cache not being flushed and is inept reading data flagged
> as dirty in cache. But even though, as long as such case is only
> subjected to writeback mode that is generally difficult to deal with
> data lost whenever accident comes up, I'd still like to propose my
> (relatively simple) patch and treat reading dirty data in cache as an
> enhancement to be more resilience to potential data loss.

I would like to see more or less this description in the commit message.
And I think that you should add similar paragraph to the GRUB manual too.

Daniel

