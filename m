Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gD5SA-0006qw-K4
	for mharc-grub-devel@gnu.org; Thu, 18 Oct 2018 06:22:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53140)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gD5S8-0006qJ-IW
	for grub-devel@gnu.org; Thu, 18 Oct 2018 06:22:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gD5S3-0003TZ-BT
	for grub-devel@gnu.org; Thu, 18 Oct 2018 06:22:52 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:37600)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gD5S2-0003QA-RM
	for grub-devel@gnu.org; Thu, 18 Oct 2018 06:22:47 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1874636AbeJRJ7A (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 18 Oct 2018 11:59:00 +0200
Date: Thu, 18 Oct 2018 11:59:00 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Goffredo Baroncelli <kreijack@libero.it>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 7/9] btrfs: Add support for recovery for a RAID 5 btrfs
	profiles.
Message-ID: <20181018095900.GC319@router-fw-old.i.net-space.pl>
References: <20181011185103.23146-1-kreijack@libero.it>
	<20181011185103.23146-8-kreijack@libero.it>
	<20181017141414.GC25306@router-fw-old.i.net-space.pl>
	<a2e58157-8727-75dc-7dba-f529cbdb8753@libero.it>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a2e58157-8727-75dc-7dba-f529cbdb8753@libero.it>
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
X-List-Received-Date: Thu, 18 Oct 2018 10:22:53 -0000

On Wed, Oct 17, 2018 at 09:03:58PM +0200, Goffredo Baroncelli wrote:
> On 17/10/2018 16.14, Daniel Kiper wrote:
> > On Thu, Oct 11, 2018 at 08:51:01PM +0200, Goffredo Baroncelli wrote:
> >> From: Goffredo Baroncelli <kreijack@inwind.it>
> >>
> >> Add support for recovery for a RAID 5 btrfs profile. In addition
> >> it is added some code as preparatory work for RAID 6 recovery code.
> >>
> >> Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
> >> ---
> [...]
>
> >> +
> >> +  for (failed_devices = 0, i = 0; i < nstripes; i++)
> >> +    {
> >> +      struct grub_btrfs_chunk_stripe *stripe;
> >> +      grub_disk_addr_t paddr;
> >> +      grub_device_t dev;
> >> +      grub_err_t err;
> >> +
> >> +      /* after the struct grub_btrfs_chunk_item, there is an array of
> >> +         struct grub_btrfs_chunk_stripe */
> >
> > /* Struct grub_btrfs_chunk_stripe lives behind struct grub_btrfs_chunk_item. */
>
> What about
>
> /* The struct grub_btrfs_chunk_stripe array lives behind struct grub_btrfs_chunk_item. */

Works for me.

> [...]
>
> >> @@ -921,17 +1061,29 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
> >>  	    grub_dprintf ("btrfs", "reading laddr 0x%" PRIxGRUB_UINT64_T "\n",
> >>  			  addr);
> >>
> >> -	    for (i = 0; i < redundancy; i++)
> >> +	    if (!is_raid56)
> >
> > Why not "if (is_raid56)"? I asked about that earlier. Please change
> > this if and of course code below. It will be much easier to read. And
> > you do not need curly brackets for for loop after else.
>
> Frankly speaking I don't see any problem having a if (!...). However I
> update the code as your request, hoping to speedup this patch set

OK, it works. However, if you have "else" below then I think that it is
more natural to drop "!" here. If you would not have else I would not
complain. Well, because it would not make sense to do so... :-)))

Daniel

