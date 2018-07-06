Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fbTA9-0007gV-6e
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2018 12:00:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35126)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fbTA7-0007eo-3L
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:00:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fbTA2-0004dp-8N
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:00:47 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:51204)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1fbTA1-0004dc-Vk
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:00:42 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w66FxCmc109180; Fri, 6 Jul 2018 16:00:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=tgacdqnezuaHzEbsZrW8v8dE5ylvS1JJxXCQ8VsxLCc=;
	b=ibdhTkuTRpxq54gOYtgPBlqJacWEO0bSMFlHdBzkfhEK21O7M6Ku3/M/3wB3/RZMhFSF
	9p6KNQYL/Uk/PZP0k0tEoCrNreF6G6MHjxcg1nolTXf/LcltpRAkaYUVmfjOxU7m8EMy
	bELVQ/XaLBlWjAjCRW7ijsLkqwEsuSJVu34VRayPNZnVSXMdz6Eb39SIrtE1IT21iGT3
	RPku3u5vjAeHcYrU5/xRFwc89DhszaRaBWQx2b3USKuTzfvwXGN8LBXOJBRKJg7vgId4
	k2HYfe5grvB7kukz+Hu0yDqOChehVwQmZrNBA0pIwyuDUJ/x6K+MA+VQFl7wHJu5TbbA
	8Q== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2120.oracle.com with ESMTP id 2k0dnjt8nm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 06 Jul 2018 16:00:40 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w66G0dri004152
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 6 Jul 2018 16:00:40 GMT
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w66G0dkN021399;
	Fri, 6 Jul 2018 16:00:39 GMT
Received: from olila.local.net-space.pl (/10.175.201.76)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 06 Jul 2018 09:00:39 -0700
Date: Fri, 6 Jul 2018 18:00:11 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 6/6] efi: restrict arm/arm64 linux loader initrd
	placement
Message-ID: <20180706160011.GR26572@olila.local.net-space.pl>
References: <20180627171720.27028-1-leif.lindholm@linaro.org>
	<20180627171720.27028-7-leif.lindholm@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180627171720.27028-7-leif.lindholm@linaro.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8945
	signatures=668704
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1806210000 definitions=main-1807060177
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.85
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
X-List-Received-Date: Fri, 06 Jul 2018 16:00:48 -0000

On Wed, Jun 27, 2018 at 06:17:20PM +0100, Leif Lindholm wrote:
> The 32-bit arm Linux kernel is built as a zImage, which self-decompresses
> down to near start of RAM. In order for an initrd/initramfs to be
> accessible, it needs to be placed within the first ~768MB of RAM.
> The initrd loader built into the kernel EFI stub restricts this down to
> 512MB for simplicity - so enable the same restriction in grub.
>
> For arm64, the requirement is within a 1GB aligned 32GB window also
> covering the (runtime) kernel image. Since the EFI stub loader itself
> will attempt to relocate to near start of RAM, force initrd to be loaded
> completely within the first 32GB of RAM.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> ---
>  grub-core/loader/arm64/linux.c | 39 ++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 38 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.c
> index 577fbda54..0d550182f 100644
> --- a/grub-core/loader/arm64/linux.c
> +++ b/grub-core/loader/arm64/linux.c
> @@ -193,6 +193,42 @@ grub_linux_unload (void)
>    return GRUB_ERR_NONE;
>  }
>
> +/*
> + * This function returns a pointer to a legally allocated initrd buffer,
> + * or NULL if unsuccessful
> + */
> +static void *
> +allocate_initrd_mem (int initrd_pages)
> +{
> +  grub_addr_t max_addr;
> +
> +  if (grub_efi_get_ram_base (&max_addr) != GRUB_ERR_NONE)
> +    return NULL;
> +
> +  /*
> +   * As per linux/Documentation/arm/Booting
> +   * ARM initrd needs to be covered by kernel linear mapping,
> +   * so place it in the first 512MB of DRAM.
> +   *
> +   * As per linux/Documentation/arm64/booting.txt
> +   * ARM64 initrd needs to be contained entirely within a 1GB aligned window
> +   * of up to 32GB of size that covers the kernel image as well.
> +   * Since the EFI stub loader will attempt to load the kernel near start of
> +   * RAM, place the buffer in the first 32GB of RAM.
> +   */
> +#ifdef __arm__
> +#define INITRD_MAX_ADDRESS_OFFSET (512U * 1024 * 1024)
> +#else /* __aarch64__ */
> +#define INITRD_MAX_ADDRESS_OFFSET (32ULL * 1024 * 1024 * 1024)
> +#endif

May I ask you to move these definitions together with the comment before
the allocate_initrd_mem(). Or even to the beginning of the file just
behind GRUB_MOD_LICENSE(). I prefer the latter. Though I am not
insisting on it.

Daniel

