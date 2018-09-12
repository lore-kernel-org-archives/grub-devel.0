Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g00Uu-00083R-H5
	for mharc-grub-devel@gnu.org; Wed, 12 Sep 2018 04:27:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51821)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1g00Us-0007zw-4R
	for grub-devel@gnu.org; Wed, 12 Sep 2018 04:27:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1g00Uo-0004ed-Vf
	for grub-devel@gnu.org; Wed, 12 Sep 2018 04:27:38 -0400
Received: from smtp2.provo.novell.com ([137.65.250.81]:50300)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <mchang@suse.com>) id 1g00Uo-0004dU-KR
	for grub-devel@gnu.org; Wed, 12 Sep 2018 04:27:34 -0400
Received: from mazu (prv-ext-foundry1int.gns.novell.com [137.65.251.240])
	by smtp2.provo.novell.com with ESMTP (TLS encrypted);
	Wed, 12 Sep 2018 02:27:27 -0600
Date: Wed, 12 Sep 2018 16:27:23 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Martin Wilck <martin.wilck@suse.com>
Subject: Re: [PATCH] hostdisk: Fix linux disk cache workaround on multipath
	disks
Message-ID: <20180912082723.serr4ugxvxglojrf@mazu>
Mail-Followup-To: The development of GNU GRUB <grub-devel@gnu.org>,
	Martin Wilck <martin.wilck@suse.com>
References: <20180725084915.6wtzgvtdx2kdkddw@mazu>
	<20180904144631.GE3761@router-fw-old.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180904144631.GE3761@router-fw-old.i.net-space.pl>
User-Agent: NeoMutt/20170421 (1.8.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 137.65.250.81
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
X-List-Received-Date: Wed, 12 Sep 2018 08:27:39 -0000

On Tue, Sep 04, 2018 at 04:46:31PM +0200, Daniel Kiper wrote:
> On Wed, Jul 25, 2018 at 04:49:15PM +0800, Michael Chang wrote:
> > In hostdisk.c::grub_util_fd_open_device, there's a workaround to linux disk
> 
> s#hostdisk.c::grub_util_fd_open_device#grub-core/osdep/linux/hostdisk.c:grub_util_fd_open_device()#

OK.

> 
> > cache described below.
> >
> > "Linux has a bug that the disk cache for a whole disk is not consistent with
> > the one for a partition of the disk."
> >
> > The workaround will result in using the partition device for writing the image
> 
> Which workaround are you referring to?

There's a comment in
grub-core/osdep/linux/hostdisk.c::grub_util_fd_open_device() that stats "Linux
has a bug ..." that we cannot use whole disk offset writing into a partition
device since it does not reliably work that the data may be lost.

  /* Linux has a bug that the disk cache for a whole disk is not consistent
     with the one for a partition of the disk.  */
  {
    ....
  } 

And as the input argument of grub_util_fd_open_device() is using address in
unit of sector size offset from the "disk", and in a bid to avoid Linux disk
cache inconsistency problem here grub translates the address again into the
address offset from partition that have enclosed it and then use that partition
device instead of disk device. 

> 
> > of which the address offset is calculated to be within it's range, to avoid the
> > cache problem of the whole disk device.
> 
> This sentence is convoluted. Please fix this.



> 
> > This patch fixed the linux disk cache workaround not being effective for
> 
> s/fixed/fixes/

OK.

> 
> > multipath/dm device because its partition device cannot be correctly determined
> > by grub_hostdisk_linux_find_partition function.

The grub_hostdisk_linux_find_partition() does the trick for finding the
partition device for a given partition start address and will be used in place
of whole disk device.

> 
> In general I am not happy with the commit message. It is difficult to
> understand where the problem is and why and how it is fixed.

The problem we encountered was that installing grub into multipath disk
partition didn't work reliably. And after debugging it boiled down to the disk
cache problem described above as strace result shown it was using whole disk
device. We then took another step forward in finding out the cause was missing
"/dev/dm-" name scheme handling in grub_hostdisk_linux_find_partition(). After
applying the fix the problem got fixed and we would like to have this fixing
patch upstreamed as it looks good material to be.

> 
> And lack of SOB...

Sorry. I will add SOB in later version.

Thanks,
Michael

> 
> Daniel
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

