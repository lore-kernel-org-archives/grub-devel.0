Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pX3gN-0001uJ-Lc
	for mharc-grub-devel@gnu.org; Tue, 28 Feb 2023 12:22:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pX3gN-0001uB-0A
 for grub-devel@gnu.org; Tue, 28 Feb 2023 12:22:31 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pX3gL-0006NY-39
 for grub-devel@gnu.org; Tue, 28 Feb 2023 12:22:30 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38010 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1830793AbjB1RW0 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 28 Feb 2023 18:22:26 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 28 Feb 2023 18:22:24 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Oliver Steffen <osteffen@redhat.com>
Cc: grub-devel@gnu.org, kraxel@redhat.com
Subject: Re: [PATCH v2 6/7] commands/probe: use grub_gpt_part_guid_snprint
Message-ID: <20230228172224.mq2stkr57h32ogwg@tomti.i.net-space.pl>
References: <20230220185630.1404033-1-osteffen@redhat.com>
 <20230220185630.1404033-7-osteffen@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230220185630.1404033-7-osteffen@redhat.com>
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
X-List-Received-Date: Tue, 28 Feb 2023 17:22:31 -0000

On Mon, Feb 20, 2023 at 07:56:29PM +0100, Oliver Steffen wrote:
> Use the new function for printing the partition guid.
>
> Signed-off-by: Oliver Steffen <osteffen@redhat.com>

This and next patch LGTM...

> ---
>  grub-core/commands/probe.c | 11 ++---------
>  1 file changed, 2 insertions(+), 9 deletions(-)
>
> diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
> index 9a80ea54f..3fe50d11e 100644
> --- a/grub-core/commands/probe.c
> +++ b/grub-core/commands/probe.c
> @@ -104,7 +104,7 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc, char **args)
>    if (state[6].set)
>      {
>        /* AAAABBBB-CCCC-DDDD-EEEE-FFFFFFFFFFFF + null terminator */
> -      char val[37] = "none";
> +      char val[GRUB_GPT_GUID_STR_LEN + 1] = "none";

Good! You are doing what I asked for in the reply earlier... :-)

>        if (dev->disk && dev->disk->partition)
>  	{
>  	  struct grub_partition *p = dev->disk->partition;
> @@ -130,14 +130,7 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc, char **args)
>  		  return grub_errno;
>  		}
>  	      guid = &entry.guid;
> -	      grub_snprintf (val, sizeof(val),
> -			     "%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
> -			     grub_le_to_cpu32 (guid->data1),
> -			     grub_le_to_cpu16 (guid->data2),
> -			     grub_le_to_cpu16 (guid->data3),
> -			     guid->data4[0], guid->data4[1], guid->data4[2],
> -			     guid->data4[3], guid->data4[4], guid->data4[5],
> -			     guid->data4[6], guid->data4[7]);
> +        grub_gpt_part_guid_snprint (val, sizeof(val), guid);

Daniel

