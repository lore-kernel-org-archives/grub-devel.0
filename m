Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ez0u3-0008H6-Jn
	for mharc-grub-devel@gnu.org; Thu, 22 Mar 2018 10:09:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57162)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1ez0u0-0008Em-Eo
	for grub-devel@gnu.org; Thu, 22 Mar 2018 10:09:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1ez0tw-00084Y-B4
	for grub-devel@gnu.org; Thu, 22 Mar 2018 10:09:12 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:56205)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1ez0tv-00083k-Vj
	for grub-devel@gnu.org; Thu, 22 Mar 2018 10:09:08 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1833283AbeCVOJF (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 22 Mar 2018 15:09:05 +0100
Date: Thu, 22 Mar 2018 15:09:05 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: paulepanter@users.sourceforge.net, mchang@suse.com
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Fix packed-not-aligned error on GCC 8
Message-ID: <20180322140905.GF7226@router-fw-old.local.net-space.pl>
References: <1521617508.7171.729.camel@users.sourceforge.net>
	<20180321094447.5tvd3b2rhhaujuza@mazu>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180321094447.5tvd3b2rhhaujuza@mazu>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Thu, 22 Mar 2018 14:09:13 -0000

Hi,

Paul, does this patch work for you?

Michael, if it does please repost with your SOB and Tested-by: lines.

Daniel

On Wed, Mar 21, 2018 at 05:44:47PM +0800, Michael Chang wrote:
> Here just came up with a patch that fixed the GCC 8 error for me. :) Would you
> test it work for you as well ?
>
> Thanks,
> Michael
>
> --
>
> When building with GCC 8, there are several errors regarding packed-not-aligned.
>
> ./include/grub/gpt_partition.h:79:1: error: alignment 1 of ???struct grub_gpt_partentry??? is less than 8 [-Werror=packed-not-aligned]
>
> This patch tries to fix the build error by cleaning up the ambiguity of placing
> aligned structure in a packed one. In "struct grub_btrfs_time" and "struct
> grub_gpt_part_type", the aligned attribute seems to be superfluous, and also
> has to be packed, to ensure the structure is bit-to-bit mapped to the format
> laid on disk. I think we could blame to copy and paste error here for the
> mistake. In "struct efi_variable", we have to use grub_efi_packed_guid_t, as
> the name suggests. :)
>
> ---
>  grub-core/fs/btrfs.c          | 2 +-
>  include/grub/efiemu/runtime.h | 2 +-
>  include/grub/gpt_partition.h  | 2 +-
>  3 files changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
> index 4849c1ceb..be195448d 100644
> --- a/grub-core/fs/btrfs.c
> +++ b/grub-core/fs/btrfs.c
> @@ -175,7 +175,7 @@ struct grub_btrfs_time
>  {
>    grub_int64_t sec;
>    grub_uint32_t nanosec;
> -} __attribute__ ((aligned (4)));
> +} GRUB_PACKED;
>
>  struct grub_btrfs_inode
>  {
> diff --git a/include/grub/efiemu/runtime.h b/include/grub/efiemu/runtime.h
> index 9b6b729f4..36d2dedf4 100644
> --- a/include/grub/efiemu/runtime.h
> +++ b/include/grub/efiemu/runtime.h
> @@ -29,7 +29,7 @@ struct grub_efiemu_ptv_rel
>
>  struct efi_variable
>  {
> -  grub_efi_guid_t guid;
> +  grub_efi_packed_guid_t guid;
>    grub_uint32_t namelen;
>    grub_uint32_t size;
>    grub_efi_uint32_t attributes;
> diff --git a/include/grub/gpt_partition.h b/include/grub/gpt_partition.h
> index 1b32f6725..9668a68c3 100644
> --- a/include/grub/gpt_partition.h
> +++ b/include/grub/gpt_partition.h
> @@ -28,7 +28,7 @@ struct grub_gpt_part_type
>    grub_uint16_t data2;
>    grub_uint16_t data3;
>    grub_uint8_t data4[8];
> -} __attribute__ ((aligned(8)));
> +} GRUB_PACKED;
>  typedef struct grub_gpt_part_type grub_gpt_part_type_t;
>
>  #define GRUB_GPT_PARTITION_TYPE_EMPTY \
> --
> 2.13.6
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

