Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gDTvS-0000qo-Rc
	for mharc-grub-devel@gnu.org; Fri, 19 Oct 2018 08:30:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41334)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gDTvQ-0000os-GL
	for grub-devel@gnu.org; Fri, 19 Oct 2018 08:30:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gDTvM-0002ed-Cd
	for grub-devel@gnu.org; Fri, 19 Oct 2018 08:30:44 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:49698)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gDTvL-0001vg-S5
	for grub-devel@gnu.org; Fri, 19 Oct 2018 08:30:40 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w9JCSwQ1134655; Fri, 19 Oct 2018 12:30:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=f+F+Pje0lCULRoOHN/+ldqtcvWdbRYUrdoqRWD13ZxY=;
	b=zVBUDXkJ670fsXtff2xfj9iHW+dwp3euwth/w7RvbtoY9o/4GOpVoM+8qyne4qX7UGKh
	mGeoxKxoJ/84XaKA2OfHOPswMUrj7Rbv4vY0xxaHp8y7snwOLHGpkyqBs15ewCME+sGW
	lK0F9kM/+1zaRhOH4KJGaLSLd/H/o0W+yITYr4sOLz0/5HR3yP7jb2hBqsutBmwdsP6F
	1E3wSUnvE6n2KNORoUwbFK6MEiAKtdWp2t/D8tmZMmzJNb2rU4zmCT01t4HWmKXfzceb
	t40bzOrSmWe2vr6TH2UZGPNVNcIoEOWt9jI1IYj/JzeSVGxbkJAy/tskhDI3bFAYBo1/
	5A== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp2120.oracle.com with ESMTP id 2n38nqkq8s-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 19 Oct 2018 12:30:20 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w9JCUJYb028922
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 19 Oct 2018 12:30:19 GMT
Received: from abhmp0003.oracle.com (abhmp0003.oracle.com [141.146.116.9])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w9JCUJYo021316;
	Fri, 19 Oct 2018 12:30:19 GMT
Received: from olila.i.net-space.pl (/10.175.180.66)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 19 Oct 2018 05:30:18 -0700
Date: Fri, 19 Oct 2018 14:30:14 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	hans@knorrie.org
Subject: Re: [PATCH v2 10/18] xen: setup hypercall page for PVH
Message-ID: <20181019123014.GG4422@olila.i.net-space.pl>
References: <20181009110317.6022-1-jgross@suse.com>
	<20181009110317.6022-11-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181009110317.6022-11-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9050
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810190112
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
X-List-Received-Date: Fri, 19 Oct 2018 12:30:45 -0000

On Tue, Oct 09, 2018 at 01:03:09PM +0200, Juergen Gross wrote:
> Add the needed code to setup the hypercall page for calling into the
> Xen hypervisor.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>
> ---
>  grub-core/kern/i386/xen/pvh.c | 70 +++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 70 insertions(+)
>
> diff --git a/grub-core/kern/i386/xen/pvh.c b/grub-core/kern/i386/xen/pvh.c
> index 182ef95f9..c1b1cf8db 100644
> --- a/grub-core/kern/i386/xen/pvh.c
> +++ b/grub-core/kern/i386/xen/pvh.c
> @@ -20,14 +20,84 @@
>  #include <grub/misc.h>
>  #include <grub/memory.h>
>  #include <grub/mm.h>
> +#include <grub/i386/cpuid.h>
>  #include <grub/xen.h>
>  #include <grub/machine/kernel.h>
>
>  grub_uint64_t grub_rsdp_addr;
>
> +static struct { char _entry[32]; } hypercall_page[128]
> +  __attribute__ ((aligned (GRUB_XEN_PAGE_SIZE)));
> +
> +static grub_uint32_t xen_cpuid_base;
> +
> +static void
> +grub_xen_early_halt (void)
> +{
> +  asm volatile ("hlt");
> +}
> +
> +static void
> +grub_xen_cpuid_base (void)
> +{
> +  grub_uint32_t base, eax, signature[3];
> +
> +  for (base = 0x40000000; base < 0x40010000; base += 0x100)
> +    {
> +      grub_cpuid (base, eax, signature[0], signature[1], signature[2]);
> +      if (!grub_memcmp ("XenVMMXenVMM", signature, 12) && (eax - base) >= 2)
> +	{
> +	  xen_cpuid_base = base;
> +	  return;
> +	}
> +    }
> +
> +  grub_xen_early_halt ();
> +}
> +
> +static void
> +grub_xen_setup_hypercall_page (void)
> +{
> +  grub_uint32_t msr, pfn, eax, ebx, ecx, edx;
> +
> +  grub_cpuid (xen_cpuid_base + 2, eax, ebx, ecx, edx);
> +  msr = ebx;
> +  pfn = (grub_uint32_t) (&hypercall_page[0]);
> +
> +  asm volatile ("wrmsr" : : "c" (msr), "a" (pfn), "d" (0) : "memory");
> +}
> +
> +int
> +grub_xen_hypercall (grub_uint32_t callno, grub_uint32_t a0,
> +		    grub_uint32_t a1, grub_uint32_t a2,
> +		    grub_uint32_t a3, grub_uint32_t a4,
> +		    grub_uint32_t a5 __attribute__ ((unused)))
> +{
> +  register unsigned long __res  asm("eax");
> +  register unsigned long __arg0 asm("ebx") = __arg0;
> +  register unsigned long __arg1 asm("ecx") = __arg1;
> +  register unsigned long __arg2 asm("edx") = __arg2;
> +  register unsigned long __arg3 asm("esi") = __arg3;
> +  register unsigned long __arg4 asm("edi") = __arg4;

Why do we need this play with registers. Does not asm below
work with "a", "b", ... like above?

> +
> +  __arg0 = a0;
> +  __arg1 = a1;
> +  __arg2 = a2;
> +  __arg3 = a3;
> +  __arg4 = a4;
> +  asm volatile ("call *%[callno]"
> +		: "=r" (__res), "+r" (__arg0), "+r" (__arg1), "+r" (__arg2),
> +		  "+r" (__arg3), "+r" (__arg4)
> +		: [callno] "a" (&hypercall_page[callno])
> +		: "memory");

Daniel

