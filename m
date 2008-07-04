Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KEqTv-0007SG-Hz
	for mharc-grub-devel@gnu.org; Fri, 04 Jul 2008 14:58:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KEqTt-0007R2-Ew
	for grub-devel@gnu.org; Fri, 04 Jul 2008 14:58:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KEqTs-0007Qq-1l
	for grub-devel@gnu.org; Fri, 04 Jul 2008 14:58:04 -0400
Received: from [199.232.76.173] (port=45587 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KEqTr-0007Qn-SO
	for grub-devel@gnu.org; Fri, 04 Jul 2008 14:58:03 -0400
Received: from aybabtu.com ([69.60.117.155]:60878)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KEqTr-00024D-I2
	for grub-devel@gnu.org; Fri, 04 Jul 2008 14:58:03 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KEqPo-0002Pn-MY
	for grub-devel@gnu.org; Fri, 04 Jul 2008 20:53:53 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KEqTD-0000Gc-48
	for grub-devel@gnu.org; Fri, 04 Jul 2008 20:57:23 +0200
Date: Fri, 4 Jul 2008 20:57:23 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080704185723.GB32625@thorin>
References: <20080701204816.GA31206@thorin>
	<1214954927.9353.91.camel@localhost>
	<20080702142245.GA21064@thorin>
	<1215027160.9353.125.camel@localhost>
	<20080703140211.GA19341@thorin>
	<1215104875.8123.23.camel@localhost> <20080704000829.GE4074@thorin>
	<1215135163.26019.44.camel@localhost>
	<20080704142125.GC2663@thorin>
	<1215182702.26019.130.camel@localhost>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1215182702.26019.130.camel@localhost>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-probe detects ext4 wronly as ext2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 04 Jul 2008 18:58:06 -0000

On Fri, Jul 04, 2008 at 04:45:02PM +0200, Javier Martín wrote:
> 
> By the way, I'm already using SVN (and thus svn diff) for this patch. Is
> that right? Was the migration completed already?

Yep.

> +/* Superblock filesystem feature flags (RW compatible) */
> +#define EXT2_FEATURE_COMPAT_DIR_PREALLOC	0x0001
> +#define EXT2_FEATURE_COMPAT_IMAGIC_INODES	0x0002
> +#define EXT3_FEATURE_COMPAT_HAS_JOURNAL		0x0004
> +#define EXT2_FEATURE_COMPAT_EXT_ATTR		0x0008
> +#define EXT2_FEATURE_COMPAT_RESIZE_INODE	0x0010
> +#define EXT2_FEATURE_COMPAT_DIR_INDEX		0x0020
> +/* Superblock filesystem feature flags (RO compatible) */
> +#define EXT2_FEATURE_RO_COMPAT_SPARSE_SUPER	0x0001
> +#define EXT2_FEATURE_RO_COMPAT_LARGE_FILE	0x0002
> +#define EXT2_FEATURE_RO_COMPAT_BTREE_DIR	0x0004
> +#define EXT4_FEATURE_RO_COMPAT_GDT_CSUM		0x0010
> +#define EXT4_FEATURE_RO_COMPAT_DIR_NLINK	0x0020
> +#define EXT4_FEATURE_RO_COMPAT_EXTRA_ISIZE	0x0040
> +/* Superblock filesystem feature flags (back-incompatible) */
> +#define EXT2_FEATURE_INCOMPAT_COMPRESSION	0x0001
> +#define EXT2_FEATURE_INCOMPAT_FILETYPE		0x0002
> +#define EXT3_FEATURE_INCOMPAT_RECOVER		0x0004 /* Needs recovery */
> +#define EXT3_FEATURE_INCOMPAT_JOURNAL_DEV	0x0008 /* Journal device */
> +#define EXT2_FEATURE_INCOMPAT_META_BG		0x0010
> +#define EXT4_FEATURE_INCOMPAT_EXTENTS		0x0040 /* extents support */
> +#define EXT4_FEATURE_INCOMPAT_64BIT		0x0080
> +#define EXT4_FEATURE_INCOMPAT_FLEX_BG		0x0200

I'd suggest making the "RW compatible" etc notes a bit more ellaborate to make
it clear what they mean (I'm confused myself).
 
> +/* The set of back-incompatible features this driver DOES support. Add (OR)
> + * flags here as the related features are implemented into the driver */
> +#define EXT2_DRIVER_SUPPORTED_INCOMPAT ( EXT2_FEATURE_INCOMPAT_FILETYPE )

I suppose we'll want to have EXT4_FEATURE_INCOMPAT_EXTENTS here, now that it's
been implemented (Bean just sent a patch, which will probably be merged first).

> +/* The set of back-incompatible features this driver DOES NOT support but are
> + * ignored for some hackish reason. Flags here should be here _temporarily_!
> + * Remember that INCOMPAT_* features are so for a reason! */
> +#define EXT2_DRIVER_IGNORED_INCOMPAT ( EXT3_FEATURE_INCOMPAT_RECOVER )

Instead of this can we have an explanation of what EXT3_FEATURE_INCOMPAT_RECOVER
is doing here?  I think the reason was that our code for this feature wasn't
as mature as it should be, and it appears that not handling it brings better
results in the short term.

Maybe Pavel can ellaborate more, I think it was him who brought up this point.

> +  /* Check the FS doesn't have feature bits enabled that we don't support. */
> +  if (grub_le_to_cpu32 (data->sblock.feature_incompat)
> +        & ~(EXT2_DRIVER_SUPPORTED_INCOMPAT | EXT2_DRIVER_IGNORED_INCOMPAT))
> +    goto fail;
> [...]
>   fail:
> -  grub_error (GRUB_ERR_BAD_FS, "not an ext2 filesystem");
> +  grub_error (GRUB_ERR_BAD_FS, "not an ext2 filesystem, or incompatible"
> +                               "features enabled");

Since we know which one applies, why not tell grub_error about it?  We could
leave the "not an ext2 filesystem" call unmodified and add another one for
this particular error.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


