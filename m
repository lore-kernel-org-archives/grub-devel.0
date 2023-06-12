Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q8i5V-0004wx-DA
	for mharc-grub-devel@gnu.org; Mon, 12 Jun 2023 10:00:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q8i5S-0004wa-G8
 for grub-devel@gnu.org; Mon, 12 Jun 2023 10:00:02 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q8i5Q-0000Tq-Kl
 for grub-devel@gnu.org; Mon, 12 Jun 2023 10:00:02 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56082 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2188925AbjFLN7z (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 12 Jun 2023 15:59:55 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 12 Jun 2023 15:59:53 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Qiumiao Zhang via Grub-devel <grub-devel@gnu.org>
Cc: Qiumiao Zhang <zhangqiumiao1@huawei.com>, fengtao40@huawei.com,
 yanan@huawei.com
Subject: Re: [PATCH] acpi: use xsdt_addr if present
Message-ID: <20230612135953.vq3qgsef6fqv2vos@tomti.i.net-space.pl>
References: <20230608110936.180-1-zhangqiumiao1@huawei.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230608110936.180-1-zhangqiumiao1@huawei.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 12 Jun 2023 14:00:03 -0000

On Thu, Jun 08, 2023 at 07:09:36PM +0800, Qiumiao Zhang via Grub-devel wrote:
> According to the UEFI specification, in ACPI 2.0 or later, an ACPI-compatible OS must use the XSDT if present.

Sorry, I cannot find this in the UEFI spec. Though something more
generic is in the ACPI spec. Could you update the commit message
accordingly?

> So, we should use xsdt_addr instead of rsdt_addr if xsdt_addr is valid.

Ha! We have the same problem in the grub-core/kern/acpi.c:grub_acpi_find_table().
May I ask you to fix this function too? Of course in separate patch.

> Signed-off-by: Qiumiao Zhang <zhangqiumiao1@huawei.com>
> ---
>  grub-core/commands/acpi.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/commands/acpi.c b/grub-core/commands/acpi.c
> index deec4bb43..6a7c9ad87 100644
> --- a/grub-core/commands/acpi.c
> +++ b/grub-core/commands/acpi.c
> @@ -514,7 +514,11 @@ grub_cmd_acpi (struct grub_extcmd_context *ctxt, int argc, char **args)
>        /* Set revision variables to replicate the same version as host. */
>        rev1 = ! rsdp->revision;
>        rev2 = rsdp->revision;
> -      rsdt = (struct grub_acpi_table_header *) (grub_addr_t) rsdp->rsdt_addr;
> +      if (rev2 && ((struct grub_acpi_rsdp_v20 *) rsdp)->xsdt_addr != NULL)
> +	rsdt = (struct grub_acpi_table_header *) (grub_addr_t) ((struct grub_acpi_rsdp_v20 *) rsdp)->xsdt_addr;
> +      else
> +	rsdt = (struct grub_acpi_table_header *) (grub_addr_t) rsdp->rsdt_addr;

This LGTM...

Daniel

