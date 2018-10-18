Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gD93T-0007CF-3F
	for mharc-grub-devel@gnu.org; Thu, 18 Oct 2018 10:13:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58706)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gD93Q-0007C6-Bw
	for grub-devel@gnu.org; Thu, 18 Oct 2018 10:13:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gD93M-0001KV-BM
	for grub-devel@gnu.org; Thu, 18 Oct 2018 10:13:36 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:53276)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gD93M-0001FO-0y
	for grub-devel@gnu.org; Thu, 18 Oct 2018 10:13:32 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w9IECb4I098173; Thu, 18 Oct 2018 14:13:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=hF/tSBqNAUhB8o+AqND7aXbexYhICm9jDEu7dWv85v4=;
	b=rKfOfby2JFbjE2t95djE4+03Q05v30thobd5vS23ZNh4HrFwn0tw/RnWY1p5zZ2fP6iv
	9BParGnAZe+Uy9zmOSWHC6xOQyfNH1hia6euNkV1sVFcc3RsnZ+Faq+YgYV+Q4TO21Ew
	vVJsa9LqaY3IIvNOUhEeS8f89TsrKM3dfnZG69zD/3KhJDEMCGJCP/t6B2Yfv6Ln3jiI
	llaUU8KDxPPDUBFQBTH8ORmRN0k4UfIKQZAdIJJh0F39oYB9g56+OiFxASxeUAoR0/bm
	BxmJhtGxA3nwEwIDO/M2fkvOZEJHEVBbNZE88dj7Wau8ex8e34Mn1RG5uDY7p/GmBF33
	0Q== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp2120.oracle.com with ESMTP id 2n38nqeqxh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 18 Oct 2018 14:13:29 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w9IEDSdN001212
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 18 Oct 2018 14:13:28 GMT
Received: from abhmp0001.oracle.com (abhmp0001.oracle.com [141.146.116.7])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w9IEDRf3032436;
	Thu, 18 Oct 2018 14:13:27 GMT
Received: from olila.i.net-space.pl (/10.175.199.59)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 18 Oct 2018 07:13:27 -0700
Date: Thu, 18 Oct 2018 16:13:23 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	hans@knorrie.org
Subject: Re: [PATCH v2 02/18] loader/linux: support passing rsdp address via
	boot params
Message-ID: <20181018141323.GB4549@olila.i.net-space.pl>
References: <20181009110317.6022-1-jgross@suse.com>
	<20181009110317.6022-3-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181009110317.6022-3-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9049
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810180123
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 141.146.126.78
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
X-List-Received-Date: Thu, 18 Oct 2018 14:13:37 -0000

On Tue, Oct 09, 2018 at 01:03:01PM +0200, Juergen Gross wrote:
> Xen PVH guests will have the RSDP at an arbitrary address. Support that
> by passing the RSDP address via the boot parameters to Linux.
>
> The new protocol version 2.14 requires to set version to 0x8000 ored
> with the actually use protocol version (the minimum of the kernel
> supplied protocol version and the grub2 supported protocol version)
> if 2.14 or higher are in effect.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>
> ---
> V2: add oring 0x8000 to version field
> ---
>  grub-core/loader/i386/linux.c | 9 +++++++++
>  include/grub/i386/linux.h     | 5 ++++-
>  2 files changed, 13 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linux.c
> index 4eab55a2d..f96309476 100644
> --- a/grub-core/loader/i386/linux.c
> +++ b/grub-core/loader/i386/linux.c
> @@ -35,6 +35,7 @@
>  #include <grub/i18n.h>
>  #include <grub/lib/cmdline.h>
>  #include <grub/linux.h>
> +#include <grub/machine/kernel.h>

Probably this change belongs to another patch.

>  GRUB_MOD_LICENSE ("GPLv3+");
>
> @@ -750,6 +751,14 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
>        prot_init_space = page_align (prot_size) * 3;
>      }
>
> +#ifdef GRUB_KERNEL_USE_RSDP_ADDR
> +  if (grub_le_to_cpu16 (lh.version) >= 0x020e)
> +    lh.acpi_rsdp_addr = grub_le_to_cpu64 (grub_rsdp_addr);
> +#endif

It seems to me that this belongs to patch #8. Does not it?

Daniel

