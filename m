Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g5YlV-0004qA-M5
	for mharc-grub-devel@gnu.org; Thu, 27 Sep 2018 12:03:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38963)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g5YlT-0004kd-FI
	for grub-devel@gnu.org; Thu, 27 Sep 2018 12:03:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g5YlO-0007w7-BM
	for grub-devel@gnu.org; Thu, 27 Sep 2018 12:03:43 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56563)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1g5YlN-0007m4-HN
	for grub-devel@gnu.org; Thu, 27 Sep 2018 12:03:38 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1871587AbeI0QD0 (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 27 Sep 2018 18:03:26 +0200
Date: Thu, 27 Sep 2018 18:03:26 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: kreijack@inwind.it
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org,
	linux-btrfs@vger.kernel.org
Subject: Re: [PATCH 4/9] btrfs: Avoid a rescan for a device which was already
	not found.
Message-ID: <20180927160326.GB22053@router-fw-old.i.net-space.pl>
References: <20180919184040.22540-1-kreijack@libero.it>
	<20180919184040.22540-5-kreijack@libero.it>
	<20180925172931.GC30715@router-fw-old.i.net-space.pl>
	<1a37b16b-0693-05fd-3a67-6b0242608a26@libero.it>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1a37b16b-0693-05fd-3a67-6b0242608a26@libero.it>
User-Agent: Mutt/1.3.28i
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
X-List-Received-Date: Thu, 27 Sep 2018 16:03:44 -0000

On Wed, Sep 26, 2018 at 09:55:54PM +0200, Goffredo Baroncelli wrote:
> On 25/09/2018 19.29, Daniel Kiper wrote:
> > On Wed, Sep 19, 2018 at 08:40:35PM +0200, Goffredo Baroncelli wrote:
> >> From: Goffredo Baroncelli <kreijack@inwind.it>
> >>
> >> If a device is not found, do not return immediately but
> >> record this failure by storing NULL in data->devices_attached[].
> >
> > Still the same question: Where the store happens in the code?
> > I cannot find it in the patch below. This have to be clarified.
> >
> > Daniel
>
>
> What about the following commit description
> ---------------------------------------------
> Change the behavior of find_device(): before the patch, a read of a
> missed device might trigger a rescan. However, it is never recorded

s/might/may/

> that a device is missed, so each single read of a missed device might
> triggers a rescan.  It is the caller who decides if a rescan is
> performed in case of a missed device. And it does quite often, without
> considering if in the past a devices was already found as "missed"
> This behavior causes a lot of unneeded rescan, causing a huge slowdown
> in case of a missed device.
>
> After the patch, the "missed device" information is stored in the
> cache (as a NULL value). A rescan is triggered only if no information

What do you mean by "cache"? ctx.dev_found? If yes please use latter
instead of former. Or both together if it makes sense.

> at all is found in the cache. This means that only the first time a
> read of a missed device triggers a rescan.
>
> The change in the code is done removing "return NULL" when the disk is
> not found. So it is always executed the code which stores in the cache

cache?

> the value returned by grub_device_iterate(): NULL if the device is
> missed, or a valid data otherwise.
> ---------------------------------------------

Otherwise it is much better than earlier one.

Daniel

