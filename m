Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fbSg1-0005kY-SM
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2018 11:29:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57755)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fbSfy-0005h1-Ul
	for grub-devel@gnu.org; Fri, 06 Jul 2018 11:29:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fbSfv-0001ab-Ou
	for grub-devel@gnu.org; Fri, 06 Jul 2018 11:29:38 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:32952)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1fbSfv-0001Zz-Gl
	for grub-devel@gnu.org; Fri, 06 Jul 2018 11:29:35 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w66FSZ01115025; Fri, 6 Jul 2018 15:29:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=wqj41Z/i8UIGToPOf7WMiDx8R30nlHrkID3pyu+awoU=;
	b=Hceublc3EJx/1WKEcZOe9EKz+9BF58yUg+7MObF3EELbpGkeMZmkEeSBp2KJ/Yix9Vie
	xjuIZyawVEeYNb/PDIiiN/qiTnvO9bA+o7LwaJk3RNb/lavjVyNkCCoXe+4ODxxFgmko
	HbpnaVGlZ72LnqUXylyC5Mtlf7aHBr6CMs1aqKnAWk1lWcUb/UG6zBJ8rIqkwug5APr1
	GMmNG/mASdnja/Yd4hJike5iSSNxXMwDAsuLw5jy22YB//QDdDw5qYddUNJFRJdqi8mj
	9sn3xQTCQHtMNIS8c4fH7FNb5O4rV45dlzp5wLaUDZUy1DxLkR8FtYB5M1hoamBo67oL
	rw== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp2130.oracle.com with ESMTP id 2k0dnjj5ma-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 06 Jul 2018 15:29:34 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w66FTW40005825
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 6 Jul 2018 15:29:33 GMT
Received: from abhmp0009.oracle.com (abhmp0009.oracle.com [141.146.116.15])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w66FTWj7023630;
	Fri, 6 Jul 2018 15:29:32 GMT
Received: from olila.local.net-space.pl (/10.175.201.76)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 06 Jul 2018 08:29:31 -0700
Date: Fri, 6 Jul 2018 17:28:17 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 3/6] arm64 linux loader: rename functions and macros
	and move to common headers
Message-ID: <20180706152817.GO26572@olila.local.net-space.pl>
References: <20180627171720.27028-1-leif.lindholm@linaro.org>
	<20180627171720.27028-4-leif.lindholm@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180627171720.27028-4-leif.lindholm@linaro.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8945
	signatures=668704
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1806210000 definitions=main-1807060171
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
X-List-Received-Date: Fri, 06 Jul 2018 15:29:40 -0000

On Wed, Jun 27, 2018 at 06:17:17PM +0100, Leif Lindholm wrote:
> In preparation for using the linux loader for 32-bit and 64-bit platforms,
> rename grub_arm64*/GRUB_ARM64* to grub_efi*/GRUB_EFI*.
>
> Move prototypes for now-common functions to efi/efi.h.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> ---
>  grub-core/loader/arm64/linux.c    | 14 +++++++-------
>  grub-core/loader/arm64/xen_boot.c | 10 +++++-----
>  include/grub/arm64/linux.h        |  9 ++++-----
>  include/grub/efi/efi.h            |  4 ++++
>  4 files changed, 20 insertions(+), 17 deletions(-)
>
> diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.c
> index ebe1e730d..577fbda54 100644
> --- a/grub-core/loader/arm64/linux.c
> +++ b/grub-core/loader/arm64/linux.c
> @@ -48,9 +48,9 @@ static grub_addr_t initrd_start;
>  static grub_addr_t initrd_end;
>
>  grub_err_t
> -grub_arm64_uefi_check_image (struct linux_arm64_kernel_header * lh)
> +grub_efi_linux_check_image (struct linux_armxx_kernel_header * lh)

s/grub_efi_linux_check_image/grub_armxx_efi_linux_check_image/

This and functions below seems to be ARM specific, so, I would
add "_armxx_" to the name as above. Same below please.

>  {
> -  if (lh->magic != GRUB_LINUX_ARM64_MAGIC_SIGNATURE)
> +  if (lh->magic != LINUX_ARMXX_MAGIC_SIGNATURE)

s/LINUX_ARMXX_MAGIC_SIGNATURE/GRUB_LINUX_ARMXX_MAGIC_SIGNATURE/g

Hmmm... Why do you drop "GRUB_" prefix?

>      return grub_error(GRUB_ERR_BAD_OS, "invalid magic number");
>
>    if ((lh->code0 & 0xffff) != GRUB_PE32_MAGIC)
> @@ -109,7 +109,7 @@ failure:
>  }
>
>  grub_err_t
> -grub_arm64_uefi_boot_image (grub_addr_t addr, grub_size_t size, char *args)
> +grub_efi_linux_boot_image (grub_addr_t addr, grub_size_t size, char *args)

s/grub_efi_linux_boot_image/grub_armxx_efi_linux_boot_image/g

...and below please...

Daniel

