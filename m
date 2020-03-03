Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j97qV-0001YZ-B9
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2020 08:44:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:57273)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1j97qS-0001YG-EW
 for grub-devel@gnu.org; Tue, 03 Mar 2020 08:44:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1j97qR-0005HZ-CQ
 for grub-devel@gnu.org; Tue, 03 Mar 2020 08:44:24 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:44535)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1j97qR-0005F1-1g
 for grub-devel@gnu.org; Tue, 03 Mar 2020 08:44:23 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52830 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S338993AbgCCNoT (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 3 Mar 2020 14:44:19 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 3 Mar 2020 14:44:16 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: David Michael <fedora.dm0@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] fat: Support file modification times
Message-ID: <20200303134416.jajswzlsh4wr66fh@tomti.i.net-space.pl>
References: <877e06yq7s.fsf@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <877e06yq7s.fsf@gmail.com>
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
X-List-Received-Date: Tue, 03 Mar 2020 13:44:25 -0000

On Fri, Feb 28, 2020 at 11:25:43PM -0500, David Michael wrote:
> E.g. this allows comparing file ages on EFI system partitions.
>
> Signed-off-by: David Michael <fedora.dm0@gmail.com>
> ---
>
> Hi,
>
> I tried to make a quick patch for #57621 based on the FAT timestamp
> format as described on Wikipedia.  Is there still a chance to fix this
> issue for 2.06?

Sure thing!

> Thanks.
>
> David
>
> P.S.  I also made a timestamp conversion for exfat as well, but I didn't

Please fix exFAT too...

> test it and it's outside the scope of my ESP issue, so I didn't include
> it.  I'll paste it here in case someone wants it in the future.
>
> static int
> grub_fat_timestamp (grub_uint32_t field, grub_uint8_t usec, grub_int32_t *nix) {
>   struct grub_datetime structured = {
>     .year   = (field >> 25) + 1980,
>     .month  = (field & 0x01E00000) >> 21,
>     .day    = (field & 0x001F0000) >> 16,
>     .hour   = (field & 0x0000F800) >> 11,
>     .minute = (field & 0x000007E0) >>  5,
>     .second = (field & 0x0000001F) * 2 + (usec >= 100 ? 1 : 0),
>   };
>
>   /* The conversion below allows seconds=60, so don't trust its validation.  */
>   if ((field & 0x1F) > 29)
>     return 0;
>
>   /* Validate the 10-msec field even though it is rounded down to seconds.  */
>   if (usec > 199)
>     return 0;
>
>   return grub_datetime2unixtime (&structured, nix);
> }

...and add your SOB.

>  grub-core/fs/fat.c | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)
>
> diff --git a/grub-core/fs/fat.c b/grub-core/fs/fat.c
> index d544e0af1..b0efb6cbf 100644
> --- a/grub-core/fs/fat.c
> +++ b/grub-core/fs/fat.c
> @@ -26,6 +26,7 @@
>  #include <grub/err.h>
>  #include <grub/dl.h>
>  #include <grub/charset.h>
> +#include <grub/datetime.h>
>  #ifndef MODE_EXFAT
>  #include <grub/fat.h>
>  #else
> @@ -856,6 +857,24 @@ grub_fat_iterate_dir_next (grub_fshelp_node_t node,
>    return grub_errno ? : GRUB_ERR_EOF;
>  }
>
> +static int
> +grub_fat_timestamp (grub_uint16_t time, grub_uint16_t date, grub_int32_t *nix) {
> +  struct grub_datetime structured = {

Hmmm... What does structured means?

> +    .year   = (date >> 9) + 1980,
> +    .month  = (date & 0x01E0) >> 5,
> +    .day    = (date & 0x001F),
> +    .hour   = (time >> 11),
> +    .minute = (time & 0x07E0) >> 5,
> +    .second = (time & 0x001F) * 2,
> +  };
> +
> +  /* The conversion below allows seconds=60, so don't trust its validation.  */
> +  if ((time & 0x1F) > 29)
> +    return 0;
> +
> +  return grub_datetime2unixtime (&structured, nix);
> +}
> +
>  #endif
>
>  static grub_err_t lookup_file (grub_fshelp_node_t node,
> @@ -968,6 +987,9 @@ grub_fat_dir (grub_device_t device, const char *path, grub_fs_dir_hook_t hook,
>  #else
>        if (ctxt.dir.attr & GRUB_FAT_ATTR_VOLUME_ID)
>  	continue;
> +      info.mtimeset = grub_fat_timestamp (grub_le_to_cpu16 (ctxt.dir.w_time),
> +                                          grub_le_to_cpu16 (ctxt.dir.w_date),
> +                                          &info.mtime);
>  #endif
>
>        if (hook (ctxt.filename, &info, hook_data))

Otherwise LGTM...

Daniel

