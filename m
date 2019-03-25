Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8P97-00046w-Bz
	for mharc-grub-devel@gnu.org; Mon, 25 Mar 2019 08:56:09 -0400
Received: from eggs.gnu.org ([209.51.188.92]:52853)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8P94-00043U-CE
	for grub-devel@gnu.org; Mon, 25 Mar 2019 08:56:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8P92-0001PA-I3
	for grub-devel@gnu.org; Mon, 25 Mar 2019 08:56:06 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56174)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h8P92-0001OA-5y
	for grub-devel@gnu.org; Mon, 25 Mar 2019 08:56:04 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59282 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1897148AbfCYMyw (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 25 Mar 2019 13:54:52 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 25 Mar 2019 13:54:50 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Colin Watson <cjwatson@ubuntu.com>, phcoder@gmail.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Rename grub_disk members
Message-ID: <20190325125450.qw3ht2nqqhzuq2si@tomti.i.net-space.pl>
References: <CAEaD8JNtU1svZ7Kfa+4X6f3hPzDb4Gq+r1kyT0pjLO7XDXPaGA@mail.gmail.com>
	<20190322235210.z2fr7e7i4bjc3yna@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190322235210.z2fr7e7i4bjc3yna@riva.ucam.org>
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
X-List-Received-Date: Mon, 25 Mar 2019 12:56:07 -0000

On Fri, Mar 22, 2019 at 11:52:10PM +0000, Colin Watson wrote:
> On Fri, Mar 22, 2019 at 05:30:56PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> > Otherwise it horribly clashes with gnulib when it's
> > replacing open/write/read/close
>
> Oh, good point, thanks.
>
> > @@ -341,7 +341,7 @@ grub_disk_read_small_real (grub_disk_t disk, grub_disk_addr_t sector,
> >        < (disk->total_sectors << (disk->log_sector_size - GRUB_DISK_SECTOR_BITS)))
> >      {
> >        grub_err_t err;
> > -      err = (disk->dev->read) (disk, transform_sector (disk, sector),
> > +      err = (disk->dev->disk_read) (disk, transform_sector (disk, sector),
> >  			       1U << (GRUB_DISK_CACHE_BITS
> >  				      + GRUB_DISK_SECTOR_BITS
> >  				      - disk->log_sector_size), tmp_buf);
> > @@ -377,7 +377,7 @@ grub_disk_read_small_real (grub_disk_t disk, grub_disk_addr_t sector,
> >      if (!tmp_buf)
> >        return grub_errno;
> >
> > -    if ((disk->dev->read) (disk, transform_sector (disk, aligned_sector),
> > +    if ((disk->dev->disk_read) (disk, transform_sector (disk, aligned_sector),
> >  			   num, tmp_buf))
> >        {
> >  	grub_error_push ();
> > @@ -483,7 +483,7 @@ grub_disk_read (grub_disk_t disk, grub_disk_addr_t sector,
> >  	{
> >  	  grub_disk_addr_t i;
> >
> > -	  err = (disk->dev->read) (disk, transform_sector (disk, sector),
> > +	  err = (disk->dev->disk_read) (disk, transform_sector (disk, sector),
> >  				   agglomerate << (GRUB_DISK_CACHE_BITS
> >  						   + GRUB_DISK_SECTOR_BITS
> >  						   - disk->log_sector_size),
>
> Could you fix up the indentation of the following lines in these three
> hunks?
>
> > diff --git a/grub-core/lib/disk.c b/grub-core/lib/disk.c
> > index 0f186883a..885d50fa9 100644
> > --- a/grub-core/lib/disk.c
> > +++ b/grub-core/lib/disk.c
> > @@ -101,7 +101,7 @@ grub_disk_write (grub_disk_t disk, grub_disk_addr_t sector,
> >
> >  	  grub_disk_cache_invalidate (disk->dev->id, disk->id, sector);
> >
> > -	  if ((disk->dev->write) (disk, transform_sector (disk, sector),
> > +	  if ((disk->dev->disk_write) (disk, transform_sector (disk, sector),
> >  				  1, tmp_buf) != GRUB_ERR_NONE)
> >  	    {
> >  	      grub_free (tmp_buf);
> > @@ -130,7 +130,7 @@ grub_disk_write (grub_disk_t disk, grub_disk_addr_t sector,
> >  		 << (GRUB_DISK_CACHE_BITS + GRUB_DISK_SECTOR_BITS
> >  		     - disk->log_sector_size));
> >
> > -	  if ((disk->dev->write) (disk, transform_sector (disk, sector),
> > +	  if ((disk->dev->disk_write) (disk, transform_sector (disk, sector),
> >  				  n, buf) != GRUB_ERR_NONE)
> >  	    goto finish;
> >
>
> Likewise here.
>
> > diff --git a/include/grub/disk.h b/include/grub/disk.h
> > index bd58b11d5..316659fee 100644
> > --- a/include/grub/disk.h
> > +++ b/include/grub/disk.h
> > @@ -77,26 +77,26 @@ struct grub_disk_dev
> >    enum grub_disk_dev_id id;
> >
> >    /* Call HOOK with each device name, until HOOK returns non-zero.  */
> > -  int (*iterate) (grub_disk_dev_iterate_hook_t hook, void *hook_data,
> > +  int (*disk_iterate) (grub_disk_dev_iterate_hook_t hook, void *hook_data,
> >  		  grub_disk_pull_t pull);
> [...]
> > /* Write SIZE sectors from BUF into the sector SECTOR of the disk DISK.  */
> > -  grub_err_t (*write) (struct grub_disk *disk, grub_disk_addr_t sector,
> > +  grub_err_t (*disk_write) (struct grub_disk *disk, grub_disk_addr_t sector,
> >  		       grub_size_t size, const char *buf);
>
> And here.
>
> Otherwise LGTM, so:
>
> Reviewed-by: Colin Watson <cjwatson@ubuntu.com>

If you take Colin's comments into account then
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

