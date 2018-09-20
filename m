Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g2vyb-0002OV-Gs
	for mharc-grub-devel@gnu.org; Thu, 20 Sep 2018 06:14:25 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52753)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1g2vyY-0002Lh-Ii
	for grub-devel@gnu.org; Thu, 20 Sep 2018 06:14:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1g2vyV-0004yx-FS
	for grub-devel@gnu.org; Thu, 20 Sep 2018 06:14:22 -0400
Received: from smtp2.provo.novell.com ([137.65.250.81]:43272)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <mchang@suse.com>) id 1g2vyT-0004sT-Bl
	for grub-devel@gnu.org; Thu, 20 Sep 2018 06:14:19 -0400
Received: from mazu (prv-ext-foundry1int.gns.novell.com [137.65.251.240])
	by smtp2.provo.novell.com with ESMTP (TLS encrypted);
	Thu, 20 Sep 2018 04:14:08 -0600
Date: Thu, 20 Sep 2018 18:14:05 +0800
From: Michael Chang <mchang@suse.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Martin Wilck <martin.wilck@suse.com>
Subject: Re: [PATCH V1] hostdisk: Fix linux disk cache workaround on
	multipath disks
Message-ID: <20180920101404.wtlfv653s26juk67@mazu>
Mail-Followup-To: Daniel Kiper <dkiper@net-space.pl>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	Martin Wilck <martin.wilck@suse.com>
References: <20180913072034.g7fbfnzify7zvouw@mazu>
	<20180919132834.GB7003@router-fw-old.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180919132834.GB7003@router-fw-old.i.net-space.pl>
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
X-List-Received-Date: Thu, 20 Sep 2018 10:14:23 -0000

On Wed, Sep 19, 2018 at 03:28:34PM +0200, Daniel Kiper wrote:
> On Thu, Sep 13, 2018 at 03:20:34PM +0800, Michael Chang wrote:
> > In grub-core/osdep/linux/hostdisk.c::grub_util_fd_open_device() there's comment
> > about linux disk cache issue as below:
> >
> >   /* Linux has a bug that the disk cache for a whole disk is not consistent
> >      with the one for a partition of the disk.  */
> >   {
> >     ....
> >   }
> >
> > As the input argument of grub_util_fd_open_device() is using address in unit of
> > sector size offset from the "disk", and in a bid to avoid Linux disk cache
> > inconsistency problem described by comment above, grub translates the address
> > again into the address offset from partition that has encompassed it, then use
> > that partition device in place of disk device.
> >
> > The problem we encountered was that installing grub into multipath disk's
> > partition didn't work reliably. It boiled down to the disk cache problem
> > described above as strace result shown it was still using the whole disk
> > device, not the partition device we would expect.
> >
> > This patch fixes the problem by adding the missing "/dev/dm-" name scheme
> > handling in grub_hostdisk_linux_find_partition(). After applying the patch
> > problem gets solved and we would like to have this fixing patch upstreamed as
> > it looks good material to be.
> >
> > v1: Rework commit message.
> 
> Thanks! Right now it looks much better for me.
> 
> > Signed-off-by: Michael Chang <mchang@suse.com>
> > ---
> >  grub-core/osdep/linux/hostdisk.c | 6 ++++++
> >  1 file changed, 6 insertions(+)
> >
> > diff --git a/grub-core/osdep/linux/hostdisk.c b/grub-core/osdep/linux/hostdisk.c
> > index 06179fca7..ed530bdc4 100644
> > --- a/grub-core/osdep/linux/hostdisk.c
> > +++ b/grub-core/osdep/linux/hostdisk.c
> > @@ -263,6 +263,12 @@ grub_hostdisk_linux_find_partition (char *dev, grub_disk_addr_t sector)
> >        p = real_dev + len;
> >        format = "-part%d";
> >      }
> > +  else if (strncmp (real_dev, "/dev/dm-",
> > +		    sizeof ("/dev/dm-") - 1) == 0)
> > +    {
> > +      p = real_dev + len - 1;
> > +      format = "%d";
> > +    }
> 
> What will happen if the device path is /dev/dm-10?

It depends on the number of consective failed attempt of open the device in
sequence order, starting from /dev/dm-1, before reaching /dev/dm-10. The number
is set to 10 and will be reset to 0 for any successful open .. It may or may
not give up /dev/dm-10 depending on how many consective failure encountered.

> 
> >    else if (real_dev[len - 1] >= '0' && real_dev[len - 1] <= '9')
> >      {
> >        p = real_dev + len;
> 
> ...and I am afraid that above line is buggy too...

It seems to guess the partition device name from the disk device name matching
the pattern /dev/.*[0-9] to be /dev/.*[0-9]p[0-9]+, and is wrong with dm
partition name as something like /dev/dm-0p1.

> What about the other cases?

I think the guess work is not good, but that is not the problem the patch
wanted to fix. It is aimed to fix a missing piece in current guess work.

Of course it didn't prevent us from coming up with another patch to improve the
guess work, or even get rid of it by preserving the input partition name
somewhere ...

Thanks,
Michael

> 
> Daniel

