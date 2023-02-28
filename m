Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pX3bo-00073h-5b
	for mharc-grub-devel@gnu.org; Tue, 28 Feb 2023 12:17:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pX3bm-00073F-3q
 for grub-devel@gnu.org; Tue, 28 Feb 2023 12:17:46 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pX3bk-0005CI-4v
 for grub-devel@gnu.org; Tue, 28 Feb 2023 12:17:45 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37992 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2178954AbjB1RRk (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 28 Feb 2023 18:17:40 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 28 Feb 2023 18:17:35 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Oliver Steffen <osteffen@redhat.com>
Cc: grub-devel@gnu.org, kraxel@redhat.com
Subject: Re: [PATCH v2 5/7] partmap/gpt: add print function for guids
Message-ID: <20230228171735.nkfb7kjufme2yawq@tomti.i.net-space.pl>
References: <20230220185630.1404033-1-osteffen@redhat.com>
 <20230220185630.1404033-6-osteffen@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230220185630.1404033-6-osteffen@redhat.com>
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
X-List-Received-Date: Tue, 28 Feb 2023 17:17:46 -0000

On Mon, Feb 20, 2023 at 07:56:28PM +0100, Oliver Steffen wrote:
> Code to print gpt patition guids has been duplicated in multiple places.
> Add a common function for that.
>
> Signed-off-by: Oliver Steffen <osteffen@redhat.com>
> ---
>  grub-core/partmap/gpt.c      | 13 +++++++++++++
>  include/grub/gpt_partition.h |  6 ++++++
>  2 files changed, 19 insertions(+)
>
> diff --git a/grub-core/partmap/gpt.c b/grub-core/partmap/gpt.c
> index 075cc96f1..e0da7e885 100644
> --- a/grub-core/partmap/gpt.c
> +++ b/grub-core/partmap/gpt.c
> @@ -227,6 +227,19 @@ static struct grub_partition_map grub_gpt_partition_map =
>  #endif
>    };
>
> +int
> +grub_gpt_part_guid_snprint (char *str, grub_size_t n, const grub_gpt_part_guid_t *guid)

The GUIDs are used not only for disks. They are generic thing and this
function should be put in the common __non-EFI__ GRUB code.

> +{
> +  return grub_snprintf (str, n,
> +			 GRUB_PRIxGPT_GUID,
> +			 grub_le_to_cpu32 (guid->data1),
> +			 grub_le_to_cpu16 (guid->data2),
> +			 grub_le_to_cpu16 (guid->data3),
> +			 guid->data4[0], guid->data4[1], guid->data4[2],
> +			 guid->data4[3], guid->data4[4], guid->data4[5],
> +			 guid->data4[6], guid->data4[7]);
> +}
> +
>  GRUB_MOD_INIT(part_gpt)
>  {
>    grub_partition_map_register (&grub_gpt_partition_map);
> diff --git a/include/grub/gpt_partition.h b/include/grub/gpt_partition.h
> index 7a93f4329..9b1660322 100644
> --- a/include/grub/gpt_partition.h
> +++ b/include/grub/gpt_partition.h
> @@ -50,6 +50,9 @@ typedef struct grub_gpt_part_guid grub_gpt_part_guid_t;
>  	{ 0x85, 0xD2, 0xE1, 0xE9, 0x04, 0x34, 0xCF, 0xB3 }	\
>    }
>
> +#define GRUB_PRIxGPT_GUID "%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x"

s/GRUB_PRIxGPT_GUID/PRIxGRUB_GUID/

> +#define GRUB_GPT_GUID_STR_LEN 36

#define GRUB_GUID_STRLEN (sizeof("AAAABBBB-CCCC-DDDD-EEEE-FFFFFFFFFFFF") - 1)

The result is the same but everybody knows what you are aiming for.
(stolen from grub-core/commands/probe.c; you could replace
  char val[37] = "none";
with
  char val[GRUB_GUID_STRLEN + 1] = "none";
there).

Daniel

