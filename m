Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pPpM4-0004oJ-68
	for mharc-grub-devel@gnu.org; Wed, 08 Feb 2023 13:39:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pPpLy-0004nH-75
 for grub-devel@gnu.org; Wed, 08 Feb 2023 13:39:37 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pPpLu-0004Py-M3
 for grub-devel@gnu.org; Wed, 08 Feb 2023 13:39:31 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33916 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2171829AbjBHSjV (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 8 Feb 2023 19:39:21 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 8 Feb 2023 19:39:19 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH] luks2: Add support for LUKS2 in (proc)/luks_script
Message-ID: <20230208183919.j35aeujejlcurnhp@tomti.i.net-space.pl>
References: <20230205070531.1951868-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230205070531.1951868-1-development@efficientek.com>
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
X-List-Received-Date: Wed, 08 Feb 2023 18:39:37 -0000

On Sun, Feb 05, 2023 at 01:05:31AM -0600, Glenn Washburn wrote:
> The sector size in bytes is added to each line and it is allowed to be 5
> decimal digits long, which covers the most common cases of 512 and 4096
> byte sectors with space for an additional digit as future-proofing. The
> size allocation is updated to reflect this additional field, allow up to
> 5 characters and 1 space added.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  grub-core/disk/cryptodisk.c | 28 ++++++++++++++++++++--------
>  1 file changed, 20 insertions(+), 8 deletions(-)
>
> diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> index 34b67a705f..f2c8c8d3fe 100644
> --- a/grub-core/disk/cryptodisk.c
> +++ b/grub-core/disk/cryptodisk.c
> @@ -1478,12 +1478,22 @@ luks_script_get (grub_size_t *sz)
>    *sz = 0;
>
>    for (i = cryptodisk_list; i != NULL; i = i->next)
> -    if (grub_strcmp (i->modname, "luks") == 0)
> +    if (grub_strcmp (i->modname, "luks") == 0 ||
> +	grub_strcmp (i->modname, "luks2") == 0)
>        {
> -	size += sizeof ("luks_mount ");
> +	size += grub_strlen (i->modname);
> +	size += sizeof ("_mount");
>  	size += grub_strlen (i->uuid);
>  	size += grub_strlen (i->cipher->cipher->name);
> -	size += 54;
> +	/*
> +	 * Add space in the line for (in order) spaces, cipher mode, cipher IV
> +	 * mode, sector offset, sector size and the trailing newline. This is
> +	 * an upper bound on the size of this data. There are 16 extra bytes
> +	 * in an earlier version of this code that are unaccounted for. It is
> +	 * left in the calculations in case it is needed. At worst, its short-
> +	 * lived wasted space.
> +	 */
> +	size += 5 + 5 + 8 + 20 + 5 + 1 + 16;
>  	if (i->essiv_hash)
>  	  size += grub_strlen (i->essiv_hash->name);
>  	size += i->keysize * 2;
> @@ -1496,16 +1506,18 @@ luks_script_get (grub_size_t *sz)
>    ptr = ret;
>
>    for (i = cryptodisk_list; i != NULL; i = i->next)
> -    if (grub_strcmp (i->modname, "luks") == 0)
> +    if (grub_strcmp (i->modname, "luks") == 0 ||
> +	grub_strcmp (i->modname, "luks2") == 0)
>        {
>  	unsigned j;
>  	const char *iptr;
> -	ptr = grub_stpcpy (ptr, "luks_mount ");
> +	ptr = grub_stpcpy (ptr, i->modname);
> +	ptr = grub_stpcpy (ptr, "_mount ");
>  	ptr = grub_stpcpy (ptr, i->uuid);
>  	*ptr++ = ' ';
> -	grub_snprintf (ptr, 21, "%" PRIuGRUB_UINT64_T " ", i->offset_sectors);
> -	while (*ptr)
> -	  ptr++;
> +	ptr += grub_snprintf (ptr, 21, "%" PRIuGRUB_UINT64_T " ",
> +			      i->offset_sectors);

You, OK not you :-), blindly assume offset_sectors is 64-bit long. Today
it is but in the future it may not. May I ask you to define PRIuGRUB_DISK_ADDR,
etc. properly and fix the problem here and in the other places if needed?

> +	ptr += grub_snprintf (ptr, 7, "%d ", 1 << i->log_sector_size);

Ugh... Simple "grep -Ir log_sector_size include" revealed we use
different types in different places for log_sector_size. The most
worrying for me are include/grub/disk.h and include/grub/cryptodisk.h.
OK, probably it is not big problem here but I would prefer if we
are consistent all over the place. I think it would be good to do
"typedef grub_uint32_t grub_disk_secs_t" and use grub_disk_secs_t
consistently everywhere. Could you do that? Of course it can be
a separate patch set...

Daniel

