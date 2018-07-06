Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fbSTm-0003Xb-1j
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2018 11:17:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55952)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fbSTj-0003XM-Fm
	for grub-devel@gnu.org; Fri, 06 Jul 2018 11:17:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fbSTf-0002jy-9K
	for grub-devel@gnu.org; Fri, 06 Jul 2018 11:16:59 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:50958)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1fbSTf-0002jR-0l
	for grub-devel@gnu.org; Fri, 06 Jul 2018 11:16:55 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w66FDuhd104095; Fri, 6 Jul 2018 15:16:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=/bzAwLfZFgosWWF503iateu/DSyyByTPZ5oaF8LHeAs=;
	b=pNGZhpkBwtudFopCkbbD6D5QoyJQUQLU+P92RZoZHrSFDTjjWy0GHaknP/VZ4nKRTUpH
	o7KihTuwNGpUpWi8LTossYBHXizdu7D7+496tgpN76hB/Uany/FsvUaVisbKs4AXUU82
	P+bzq93So8+GGLFcu9WXZtwtYV/oSaJx1mzbL1urxdR0+ZwbPcCs30s3gdq9nV1z91D7
	oV2wfEI/aQyAmuXCZE5BWhT2oV3QOY2YLReOlQ7dFMlAwctiSxDoX5yaxCjBdzxWtCIo
	pQvkPizSaRPQ9FOHhZOOGg9kwpkUNoz44dGNIrwFjXjcIrPqWxPn4NPHiSq+bZMleLmr
	XQ== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp2130.oracle.com with ESMTP id 2k0dnjj48c-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 06 Jul 2018 15:16:53 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w66FGqBM014880
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 6 Jul 2018 15:16:52 GMT
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w66FGpED031747;
	Fri, 6 Jul 2018 15:16:51 GMT
Received: from olila.local.net-space.pl (/10.175.201.76)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 06 Jul 2018 08:16:51 -0700
Date: Fri, 6 Jul 2018 17:12:27 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 2/6] efi: add grub_efi_get_ram_base() function for arm64
Message-ID: <20180706151227.GN26572@olila.local.net-space.pl>
References: <20180627171720.27028-1-leif.lindholm@linaro.org>
	<20180627171720.27028-3-leif.lindholm@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180627171720.27028-3-leif.lindholm@linaro.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8945
	signatures=668704
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=2
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=961
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1806210000 definitions=main-1807060168
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.79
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
X-List-Received-Date: Fri, 06 Jul 2018 15:17:00 -0000

On Wed, Jun 27, 2018 at 06:17:16PM +0100, Leif Lindholm wrote:
> Since ARM platforms do not have a common memory map, add a helper
> function that finds the lowest address region with the EFI_MEMORY_WB
> attribute set in the UEFI memory map.
>
> Required for the arm64 efi linux loader to restrict the initrd
> location to where it will be accessible by the kernel at runtime.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> ---
>  grub-core/kern/efi/mm.c | 36 ++++++++++++++++++++++++++++++++++++
>  include/grub/efi/efi.h  |  3 +++
>  2 files changed, 39 insertions(+)
>
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index fd39d23b4..10ffa2c9b 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -629,3 +629,39 @@ grub_efi_mm_init (void)
>    grub_efi_free_pages ((grub_addr_t) memory_map,
>  		       2 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));
>  }
> +
> +#if defined (__aarch64__)
> +grub_err_t
> +grub_efi_get_ram_base(grub_addr_t *base_addr)
> +{
> +  grub_efi_memory_descriptor_t *memory_map;
> +  grub_efi_memory_descriptor_t *desc;

     grub_efi_memory_descriptor_t *desc, *memory_map;

> +  grub_efi_uintn_t mmap_size;
> +  grub_efi_uintn_t desc_size;

     grub_efi_uintn_t desc_size, mmap_size;

> +  int ret;
> +
> +  mmap_size = grub_efi_find_mmap_size();
> +
> +  memory_map = grub_malloc (mmap_size);
> +  if (! memory_map)
> +    return GRUB_ERR_OUT_OF_MEMORY;
> +  ret = grub_efi_get_memory_map (&mmap_size, memory_map, NULL,
> +				 &desc_size, NULL);
> +
> +  if (ret < 1)
> +    return GRUB_ERR_BUG;
> +
> +  for (desc = memory_map, *base_addr = GRUB_UINT_MAX;
> +       (grub_addr_t) desc < ((grub_addr_t) memory_map + mmap_size);
> +       desc = NEXT_MEMORY_DESCRIPTOR (desc, desc_size))
> +    {
> +      if (desc->attribute & GRUB_EFI_MEMORY_WB)
           *base_addr = grub_min (*base_addr, desc->physical_start);

> +	if (desc->physical_start < *base_addr)
> +	  *base_addr = desc->physical_start;
> +    }

And then you can drop these curly brackets.

Daniel

