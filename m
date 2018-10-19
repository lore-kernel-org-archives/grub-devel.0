Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gDU51-0001Cp-4V
	for mharc-grub-devel@gnu.org; Fri, 19 Oct 2018 08:40:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45255)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gDU4y-0001AU-8N
	for grub-devel@gnu.org; Fri, 19 Oct 2018 08:40:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gDU4v-00014j-1F
	for grub-devel@gnu.org; Fri, 19 Oct 2018 08:40:36 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:58198)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gDU4u-0000zV-LP
	for grub-devel@gnu.org; Fri, 19 Oct 2018 08:40:32 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w9JCd0m2143229; Fri, 19 Oct 2018 12:40:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=3QdWMDeECudSmwqWX/5UTETdMiTNy0UrwH2XWxkkvy8=;
	b=XYmmNq7wZllFve8vmlMMFREJTCrFs6VKih9Vj5Oa97y+p3K6Cl9R30Gf/zwlVcMwu1n8
	LmJVIv0XW620WAocxZLHbnwYzBTpuRTHL9h9uEPuRRROpaULdMud2NSSK5IO9FmlTx3D
	oT5gNA4gVaZTnylR7xqjWdJb1KfsCJSLaYTq18dPQvT1U4h8FLWa64Ea/awPDTdDZPND
	KKjfTsd+Rn2NOgf85fIV1xPolB4CAx72yjR9iWbEABJ6fJbaNjoOQ86/5+oAKeWKCrEH
	93Ozz+P7GFuFfdP/WuNxXBiUJEiBu6RLliN3ML4FWNRq8aMJqR9qh07fxDPV8nHwaw9z
	Kg== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp2120.oracle.com with ESMTP id 2n38nqkrsx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 19 Oct 2018 12:40:29 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w9JCeSR6020431
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 19 Oct 2018 12:40:28 GMT
Received: from abhmp0003.oracle.com (abhmp0003.oracle.com [141.146.116.9])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w9JCeRBx024070;
	Fri, 19 Oct 2018 12:40:27 GMT
Received: from olila.i.net-space.pl (/10.175.180.66)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 19 Oct 2018 05:40:27 -0700
Date: Fri, 19 Oct 2018 14:40:21 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	hans@knorrie.org
Subject: Re: [PATCH v2 11/18] xen: get memory map from hypervisor for PVH
Message-ID: <20181019124021.GH4422@olila.i.net-space.pl>
References: <20181009110317.6022-1-jgross@suse.com>
	<20181009110317.6022-12-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181009110317.6022-12-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9050
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810190114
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
X-List-Received-Date: Fri, 19 Oct 2018 12:40:37 -0000

On Tue, Oct 09, 2018 at 01:03:10PM +0200, Juergen Gross wrote:
> Retrieve the memory map from the hypervisor and normalize it to contain
> no overlapping entries and to be sorted by address.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>
> ---
>  grub-core/kern/i386/xen/pvh.c | 98 +++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 98 insertions(+)
>
> diff --git a/grub-core/kern/i386/xen/pvh.c b/grub-core/kern/i386/xen/pvh.c
> index c1b1cf8db..b4933b454 100644
> --- a/grub-core/kern/i386/xen/pvh.c
> +++ b/grub-core/kern/i386/xen/pvh.c
> @@ -22,7 +22,16 @@
>  #include <grub/mm.h>
>  #include <grub/i386/cpuid.h>
>  #include <grub/xen.h>
> +#include <grub/i386/linux.h>
>  #include <grub/machine/kernel.h>
> +#include <xen/memory.h>
> +
> +struct xen_machine_mmap_entry
> +{
> +  grub_uint64_t addr;
> +  grub_uint64_t len;
> +  grub_uint32_t type;
> +} GRUB_PACKED;

Could not we reuse grub_e820_mmap_entry here?

>  grub_uint64_t grub_rsdp_addr;
>
> @@ -30,6 +39,8 @@ static struct { char _entry[32]; } hypercall_page[128]
>    __attribute__ ((aligned (GRUB_XEN_PAGE_SIZE)));
>
>  static grub_uint32_t xen_cpuid_base;
> +static struct xen_machine_mmap_entry map[128];

A constant instead of 128? If no why 128?

> +static unsigned int nr_map_entries;
>
>  static void
>  grub_xen_early_halt (void)
> @@ -93,11 +104,98 @@ grub_xen_hypercall (grub_uint32_t callno, grub_uint32_t a0,
>    return __res;
>  }
>
> +static void
> +grub_xen_sort_mmap (void)
> +{
> +  grub_uint64_t from, to;
> +  unsigned int i;
> +  struct xen_machine_mmap_entry tmp;
> +
> +  /* Align map entries to page boundaries. */
> +  for (i = 0; i < nr_map_entries; i++)
> +    {
> +      from = map[i].addr;
> +      to = from + map[i].len;
> +      if (map[i].type == GRUB_MEMORY_AVAILABLE)
> +	{
> +	  from = ALIGN_UP(from, GRUB_XEN_PAGE_SIZE);

Lack of space between macro name and "(".
Here and below...

> +	  to = ALIGN_DOWN(to, GRUB_XEN_PAGE_SIZE);
> +	}
> +      else
> +	{
> +	  from = ALIGN_DOWN(from, GRUB_XEN_PAGE_SIZE);
> +	  to = ALIGN_UP(to, GRUB_XEN_PAGE_SIZE);
> +	}
> +      map[i].addr = from;
> +      map[i].len = to - from;
> +    }

[...]

Daniel

