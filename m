Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lFibF-0002en-Ml
	for mharc-grub-devel@gnu.org; Fri, 26 Feb 2021 14:16:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:36514)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lFibC-0002eb-Tk
 for grub-devel@gnu.org; Fri, 26 Feb 2021 14:16:26 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:43049)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lFibA-0005HK-Hp
 for grub-devel@gnu.org; Fri, 26 Feb 2021 14:16:26 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58926 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2090323AbhBZTQS (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 26 Feb 2021 20:16:18 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 26 Feb 2021 20:16:14 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 Leif Lindholm <leif@nuviainc.com>
Subject: Re: [PATCH 1/1] lsefisystab: short text for
 EFI_RT_PROPERTIES_TABLE_GUID
Message-ID: <20210226191614.r2hcmtlxhboz7szf@tomti.i.net-space.pl>
References: <20210129165551.759-1-xypron.glpk@gmx.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210129165551.759-1-xypron.glpk@gmx.de>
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
X-List-Received-Date: Fri, 26 Feb 2021 19:16:27 -0000

On Fri, Jan 29, 2021 at 05:55:51PM +0100, Heinrich Schuchardt wrote:
> UEFI specification 2.8 errata B introduced the EFI_RT_PROPERTIES_TABLE
> describing the services available at runtime.
>
> The lsefisystab command is used to display installed EFI configuration
> tables. Currently it only shows the GUID but not a short text for the new
> table.
>
> Provide a short text for the  EFI_RT_PROPERTIES_TABLE_GUID.
>
> Signed-off-by: Heinrich Schuchardt <xypron.glpk@gmx.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

> ---
>  grub-core/commands/efi/lsefisystab.c | 1 +
>  include/grub/efi/api.h               | 5 +++++
>  2 files changed, 6 insertions(+)
>
> diff --git a/grub-core/commands/efi/lsefisystab.c b/grub-core/commands/efi/lsefisystab.c
> index d29188efa..456198e5f 100644
> --- a/grub-core/commands/efi/lsefisystab.c
> +++ b/grub-core/commands/efi/lsefisystab.c
> @@ -47,6 +47,7 @@ static const struct guid_mapping guid_mappings[] =
>      { GRUB_EFI_LZMA_CUSTOM_DECOMPRESS_GUID, "LZMA CUSTOM DECOMPRESS"},
>      { GRUB_EFI_MEMORY_TYPE_INFORMATION_GUID, "MEMORY TYPE INFO"},
>      { GRUB_EFI_MPS_TABLE_GUID, "MPS"},
> +    { GRUB_EFI_RT_PROPERTIES_TABLE_GUID, "RT PROPERTIES"},
>      { GRUB_EFI_SAL_TABLE_GUID, "SAL"},
>      { GRUB_EFI_SMBIOS_TABLE_GUID, "SMBIOS"},
>      { GRUB_EFI_SMBIOS3_TABLE_GUID, "SMBIOS3"},
> diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
> index 39733585b..34109861a 100644
> --- a/include/grub/efi/api.h
> +++ b/include/grub/efi/api.h
> @@ -344,6 +344,11 @@
>      { 0xab, 0xb6, 0x3d, 0xd8, 0x10, 0xdd, 0x8b, 0x23 } \
>    }
>
> +#define GRUB_EFI_RT_PROPERTIES_TABLE_GUID \
> +  { 0xeb66918a, 0x7eef, 0x402a, \
> +    { 0x84, 0x2e, 0x93, 0x1d, 0x21, 0xc3, 0x8a, 0xe9 } \
> +  }
> +
>  struct grub_efi_sal_system_table
>  {
>    grub_uint32_t signature;
> --
> 2.29.2

