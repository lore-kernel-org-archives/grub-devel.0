Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pRtlE-0003B4-N6
	for mharc-grub-devel@gnu.org; Tue, 14 Feb 2023 06:46:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pRtlC-0003Av-SO
 for grub-devel@gnu.org; Tue, 14 Feb 2023 06:46:10 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pRtlB-0004pb-19
 for grub-devel@gnu.org; Tue, 14 Feb 2023 06:46:10 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40756 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2175850AbjBNLqC (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 14 Feb 2023 12:46:02 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 14 Feb 2023 12:45:59 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: Mukesh Kumar Chaurasiya <mchauras@linux.vnet.ibm.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 avnish.chouhan@ibm.com, mamatha4@linux.vnet.ibm.com
Subject: Re: [PATCH V2] grub-core: modify sector by sysfs as disk sector
Message-ID: <20230214114559.csmxfwzf6bg2nfjl@tomti.i.net-space.pl>
References: <0230203044043.343097-1-mchauras@linux.vnet.ibm.com>
 <20230209073914.2388627-1-mchauras@linux.vnet.ibm.com>
 <20230209165148.797edc2b@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230209165148.797edc2b@crass-HP-ZBook-15-G2>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 14 Feb 2023 11:46:11 -0000

On Thu, Feb 09, 2023 at 04:51:48PM -0600, Glenn Washburn wrote:
> On Thu,  9 Feb 2023 13:09:16 +0530
> Mukesh Kumar Chaurasiya <mchauras@linux.vnet.ibm.com> wrote:
>
> > The disk sector size provided by sysfs file system considers the
> > sector size of 512 irrespective of disk sector size, Thus
> > causing the read by grub to an incorrect offset from what was
> > originally intended.
> >
> > Considering the 512 sector size of sysfs data the actual sector
> > needs to be modified corresponding to disk sector size.
> >
> > Signed-off-by: Mukesh Kumar Chaurasiya <mchauras@linux.vnet.ibm.com>
> > ---
> >  grub-core/osdep/linux/hostdisk.c | 8 +++++---
> >  include/grub/disk.h              | 7 +++++++
> >  2 files changed, 12 insertions(+), 3 deletions(-)
> >
> > diff --git a/grub-core/osdep/linux/hostdisk.c
> > b/grub-core/osdep/linux/hostdisk.c index 07058f63a..fd0769e3b 100644
> > --- a/grub-core/osdep/linux/hostdisk.c
> > +++ b/grub-core/osdep/linux/hostdisk.c
> > @@ -198,7 +198,8 @@ have_devfs (void)
> >  #pragma GCC diagnostic ignored "-Wformat-nonliteral"
> >
> >  static int
> > -grub_hostdisk_linux_find_partition (char *dev, grub_disk_addr_t
> > sector) +grub_hostdisk_linux_find_partition (const grub_disk_t disk,
> > char *dev,
> > +                                    grub_disk_addr_t sector)
> >  {
> >    size_t len = strlen (dev);
> >    const char *format;
> > @@ -263,7 +264,8 @@ grub_hostdisk_linux_find_partition (char *dev,
> > grub_disk_addr_t sector) if (fstat (fd, &st) < 0
> >  	  || !grub_util_device_is_mapped_stat (&st)
> >  	  || !grub_util_get_dm_node_linear_info (st.st_rdev, 0, 0,
> > &start))
> > -	start = grub_util_find_partition_start_os (real_dev);
> > +        start = grub_disk_to_native_sector (disk,
> > +
> > grub_util_find_partition_start_os (real_dev)); /* We don't care about
> > errors here.  */
>
> There needs to be a space to tab conversion here on both lines. Perhaps
> Daniel you can do this when merging.

Good point! I will do it when I merge the patch.

Thanks,

Daniel

