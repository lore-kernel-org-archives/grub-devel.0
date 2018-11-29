Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gSLAW-0005EP-7q
	for mharc-grub-devel@gnu.org; Thu, 29 Nov 2018 07:11:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58880)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gSLAT-0005Dn-HO
	for grub-devel@gnu.org; Thu, 29 Nov 2018 07:11:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gSLAO-0000TY-1J
	for grub-devel@gnu.org; Thu, 29 Nov 2018 07:11:41 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:37006)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gSLAN-0000Sn-Nd
	for grub-devel@gnu.org; Thu, 29 Nov 2018 07:11:35 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wATC01Tt106681; Thu, 29 Nov 2018 12:11:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	content-transfer-encoding : in-reply-to; s=corp-2018-07-02;
	bh=J5qlDbw4OnCpSBoCUvBMiQKM2+jhZJdx/VsUc2Puv3c=;
	b=hxLqEDosouMAetTQWPnuUJIc1/VpAwAViNk7HlKKzy1w7UjVNSpRTRgUrYPT4F0kvaS8
	TT75q2H7Z16+g16yJphcgmGAPQbf5pMHaJWNikP3ke4LgnLh9kIsjKGn6EH4gXWjhVcf
	CRstik1IwojRCc9znTasniUuJCm1UJGJlJDFPBBv3rySecUTfBkQkAJosN+iBoUs3xzk
	ZzjPz/a4dnP3hrWA2Sxhc/PUwIXKNu5X/6JNAGCOqi+Rjk74ua+lb+vxZWl1HVjb5gd9
	su5e54NZ/YacAALQiad0UErB5gmKV51tU+ipUpFzyidYzLVuVXVQSPQ+o8guXSxAjhzJ
	vg== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp2120.oracle.com with ESMTP id 2nxy9rfsj1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 29 Nov 2018 12:11:30 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id wATCBTVV030418
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 29 Nov 2018 12:11:29 GMT
Received: from abhmp0017.oracle.com (abhmp0017.oracle.com [141.146.116.23])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id wATCBSxe025791;
	Thu, 29 Nov 2018 12:11:28 GMT
Received: from tomti.i.net-space.pl (/10.175.193.102)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 29 Nov 2018 04:11:27 -0800
Date: Thu, 29 Nov 2018 13:11:23 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	roger.pau@citrix.com, hans@knorrie.org
Subject: Re: [PATCH v6 11/20] xen: setup hypercall page for PVH
Message-ID: <20181129121123.zkjxgdo3nsb4u2gg@tomti.i.net-space.pl>
References: <20181128135530.32545-1-jgross@suse.com>
	<20181128135530.32545-12-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20181128135530.32545-12-jgross@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9091
	signatures=668686
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1811290105
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by userp2120.oracle.com id
	wATC01Tt106681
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
X-List-Received-Date: Thu, 29 Nov 2018 12:11:42 -0000

On Wed, Nov 28, 2018 at 02:55:21PM +0100, Juergen Gross wrote:
> Add the needed code to setup the hypercall page for calling into the
> Xen hypervisor.
>
> Import the XEN_HVM_DEBUGCONS_IOPORT define from Xen unstable into
> include/xen/arch-x86/xen.h
>
> Signed-off-by: Juergen Gross <jgross@suse.com>
> Reviewed-by: Roger Pau Monn=E9 <roger.pau@citrix.com>
> ---
> V3: grub_xen_early_halt->grub_xen_panic (Roger Pau Monn=E9)
>     issue panic message (Roger Pau Monn=E9)
>     rewrite grub_xen_hypercall to avoid register variables (Daniel Kipe=
r)
> V5: Use XEN_HVM_DEBUGCONS_IOPORT from Xen unstable (Roger Pau Monn=E9)
>     Issue "System halted!" in panic (Daniel Kiper)
>     Clear interrupts and loop for halting (Roger Pau Monn=E9, Daniel Ki=
per)
>     Use only one dummy variable for hypercall asm statement
> V6: Added some comments (Daniel Kiper)
>     Use "+x" constraints instead of dummy variable (Daniel Kiper)
> ---
>  grub-core/kern/i386/xen/pvh.c | 80 +++++++++++++++++++++++++++++++++++=
++++++++
>  include/xen/arch-x86/xen.h    |  7 ++++
>  2 files changed, 87 insertions(+)
>
> diff --git a/grub-core/kern/i386/xen/pvh.c b/grub-core/kern/i386/xen/pv=
h.c
> index 4f629b15e..a2554fb1d 100644
> --- a/grub-core/kern/i386/xen/pvh.c
> +++ b/grub-core/kern/i386/xen/pvh.c
> @@ -20,15 +20,95 @@
>  #include <grub/misc.h>
>  #include <grub/memory.h>
>  #include <grub/mm.h>
> +#include <grub/i386/cpuid.h>
> +#include <grub/i386/io.h>
>  #include <grub/xen.h>
>  #include <xen/hvm/start_info.h>
>  #include <grub/machine/kernel.h>
>
>  grub_uint64_t grub_rsdp_addr;
>
> +static char hypercall_page[GRUB_XEN_PAGE_SIZE]
> +  __attribute__ ((aligned (GRUB_XEN_PAGE_SIZE)));
> +
> +static grub_uint32_t xen_cpuid_base;
> +
> +static void
> +grub_xen_cons_msg (const char *msg)
> +{
> +  const char *c;
> +
> +  for (c =3D msg; *c; c++)
> +    grub_outb (*c, XEN_HVM_DEBUGCONS_IOPORT);
> +}
> +
> +static void
> +grub_xen_panic (const char *msg)
> +{
> +  grub_xen_cons_msg (msg);
> +  grub_xen_cons_msg ("System halted!\n");
> +
> +  asm volatile ("cli");
> +
> +  while (1)
> +    {
> +      asm volatile ("hlt");
> +    }
> +}
> +
> +static void
> +grub_xen_cpuid_base (void)
> +{
> +  grub_uint32_t base, eax, signature[3];
> +
> +  for (base =3D 0x40000000; base < 0x40010000; base +=3D 0x100)
> +    {
> +      grub_cpuid (base, eax, signature[0], signature[1], signature[2])=
;
> +      if (!grub_memcmp ("XenVMMXenVMM", signature, 12) && (eax - base)=
 >=3D 2)
> +	{
> +	  xen_cpuid_base =3D base;
> +	  return;
> +	}
> +    }
> +
> +  grub_xen_panic ("Found no Xen signature!\n");
> +}
> +
> +static void
> +grub_xen_setup_hypercall_page (void)
> +{
> +  grub_uint32_t msr, addr, eax, ebx, ecx, edx;
> +
> +  /* Get base address of Xen-specific MSRs. */
> +  grub_cpuid (xen_cpuid_base + 2, eax, ebx, ecx, edx);
> +  msr =3D ebx;
> +  addr =3D (grub_uint32_t) (&hypercall_page);
> +
> +  /* Specify hypercall page address for Xen. */
> +  asm volatile ("wrmsr" : : "c" (msr), "a" (addr), "d" (0) : "memory")=
;
> +}
> +
> +int
> +grub_xen_hypercall (grub_uint32_t callno, grub_uint32_t a0,
> +		    grub_uint32_t a1, grub_uint32_t a2,
> +		    grub_uint32_t a3, grub_uint32_t a4,
> +		    grub_uint32_t a5 __attribute__ ((unused)))
> +{
> +  grub_uint32_t res;
> +
> +  asm volatile ("call *%[callno]"
> +		: "=3Da" (res), "+b" (a0), "+c" (a1), "+d" (a2),
> +		  "+S" (a3), "+D" (a4)
> +		: [callno] "a" (&hypercall_page[callno * 32])

I am not sure why you so tightly tie compiler hands using "a" constraint =
for
[callno]. IMO you can use "rm" here. However, this not change anything in
the output code, so, Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

