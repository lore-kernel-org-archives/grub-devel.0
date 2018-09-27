Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g5Z2w-0004kC-Ey
	for mharc-grub-devel@gnu.org; Thu, 27 Sep 2018 12:21:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50177)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g5Z2u-0004ji-8a
	for grub-devel@gnu.org; Thu, 27 Sep 2018 12:21:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1g5Z2m-0007Xb-C9
	for grub-devel@gnu.org; Thu, 27 Sep 2018 12:21:44 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56607)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1g5Z2l-0007K0-RF
	for grub-devel@gnu.org; Thu, 27 Sep 2018 12:21:36 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1871593AbeI0QUi (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 27 Sep 2018 18:20:38 +0200
Date: Thu, 27 Sep 2018 18:20:38 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: kreijack@inwind.it
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org,
	linux-btrfs@vger.kernel.org
Subject: Re: [PATCH 9/9] btrfs: Add RAID 6 recovery for a btrfs filesystem.
Message-ID: <20180927162038.GD22053@router-fw-old.i.net-space.pl>
References: <20180919184040.22540-1-kreijack@libero.it>
	<20180919184040.22540-10-kreijack@libero.it>
	<20180925192046.GE30715@router-fw-old.i.net-space.pl>
	<36e9e14c-f694-1d22-34bf-4a28b6c189cd@libero.it>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <36e9e14c-f694-1d22-34bf-4a28b6c189cd@libero.it>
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
X-List-Received-Date: Thu, 27 Sep 2018 16:21:45 -0000

On Wed, Sep 26, 2018 at 09:56:07PM +0200, Goffredo Baroncelli wrote:
> On 25/09/2018 21.20, Daniel Kiper wrote:
> > On Wed, Sep 19, 2018 at 08:40:40PM +0200, Goffredo Baroncelli wrote:
> >> From: Goffredo Baroncelli <kreijack@inwind.it>
> >>
> [....]
> >>  	       *  - stripe_offset is the disk offset,
> >>  	       *  - csize is the "potential" data to read. It will be reduced to
> >>  	       *    size if the latter is smaller.
> >> +	       *  - parities_pos is the position of the parity inside a row (
> >
> > s/inside/in/>
> >> +	       *    2 for P1, 3 for P2...)
>
> +              *  - nparities is the number of parities (1 for RAID5, 2 for RAID6);
> +              *    used only in RAID5/6 code.
>
> >>  	       */
> >>  	      block_nr = grub_divmod64 (off, chunk_stripe_length, &low);
> >>
> >> @@ -1030,6 +1069,9 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
> >>  	       */
> >>  	      grub_divmod64 (high + stripen, nstripes, &stripen);
> >>
> >> +	      grub_divmod64 (high + nstripes - nparities, nstripes,
> >> +			     &parities_pos);
> >
> > I think that this math requires a bit of explanation in the comment
> > before grub_divmod64(). Especially I am interested in why high +
> > nstripes - nparities works as expected.
>
>
> What about
>
> /*
>  * parities_pos is equal to "(high - nparities) % nstripes" (see the diagram above).
>  * However "high - nparities" might be negative (eg when high == 0) leading to an
>  * incorrect computation.
>  * Instead "high + nstripes - nparities" is always positive and in modulo nstripes is
>  * equal to "(high - nparities) % nstripes
>  */

LGTM.

Daniel

