Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gLBHa-0003sl-Ka
	for mharc-grub-devel@gnu.org; Fri, 09 Nov 2018 13:13:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46007)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gLBHV-0003ot-Cw
	for grub-devel@gnu.org; Fri, 09 Nov 2018 13:13:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gLBHI-0008Ua-K7
	for grub-devel@gnu.org; Fri, 09 Nov 2018 13:13:14 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:42250)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gLBHF-0008Jc-V5
	for grub-devel@gnu.org; Fri, 09 Nov 2018 13:13:07 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wA9I8tZA137319; Fri, 9 Nov 2018 18:12:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	content-transfer-encoding : in-reply-to; s=corp-2018-07-02;
	bh=2BAiYUQJP2EZfaCO53fD4TRgGD+sPLBbczZd2qnx4mY=;
	b=zg5sbxQ76wisTCS3DKSmDwTaBwXWx11Bd7uv6Ox5EtBO1yZE0c1fveJB8u94rJxm/5bO
	4hH6a4LU0oxuWxYd2/HlU8i3bbrrIer+/86UmaQ6DIoTReswnUVZLpDy99/e1LCl4HVg
	1rvzzN8IDOBkppd8LkZ89jAcRcXWdRprIBd1YyAvO+RJRXwnxZvMPdef0Uv6Ney/awo1
	IcLQ8m/T9EM4DGqQa+oIfluUbB1Vienue+e6W3K2E9CZYAByBJqdjIMw5Gjk03Nzm8ML
	OERonTO04dyCNyHmJgbMmoqsCNPLSswknyXz6kYk9b4rBOu7q4PsRtL8qBqFSdRtgsJR
	Lg== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2120.oracle.com with ESMTP id 2nh4ar8ent-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 09 Nov 2018 18:12:55 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id wA9ICtk6022466
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 9 Nov 2018 18:12:55 GMT
Received: from abhmp0018.oracle.com (abhmp0018.oracle.com [141.146.116.24])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id wA9ICskX027478;
	Fri, 9 Nov 2018 18:12:54 GMT
Received: from olila.i.net-space.pl (/10.175.209.204)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 09 Nov 2018 10:12:54 -0800
Date: Fri, 9 Nov 2018 19:12:49 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	hans@knorrie.org
Subject: Re: [PATCH v4 10/19] xen: setup hypercall page for PVH
Message-ID: <20181109181249.GD4363@olila.i.net-space.pl>
References: <20181102123738.16395-1-jgross@suse.com>
	<20181102123738.16395-11-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20181102123738.16395-11-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9072
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1811090165
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by userp2120.oracle.com id
	wA9I8tZA137319
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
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
X-List-Received-Date: Fri, 09 Nov 2018 18:13:24 -0000

On Fri, Nov 02, 2018 at 01:37:29PM +0100, Juergen Gross wrote:
> Add the needed code to setup the hypercall page for calling into the
> Xen hypervisor.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>
> ---
> V3: grub_xen_early_halt->grub_xen_panic (Roger Pau Monn=E9)
>     issue panic message (Roger Pau Monn=E9)
>     rewrite grub_xen_hypercall to avoid register variables (Daniel Kipe=
r)
> ---
>  grub-core/kern/i386/xen/pvh.c | 69 +++++++++++++++++++++++++++++++++++=
++++++++
>  1 file changed, 69 insertions(+)
>
> diff --git a/grub-core/kern/i386/xen/pvh.c b/grub-core/kern/i386/xen/pv=
h.c
> index ac6181f4e..7e90a4538 100644
> --- a/grub-core/kern/i386/xen/pvh.c
> +++ b/grub-core/kern/i386/xen/pvh.c
> @@ -20,14 +20,83 @@
>  #include <grub/misc.h>
>  #include <grub/memory.h>
>  #include <grub/mm.h>
> +#include <grub/i386/cpuid.h>
> +#include <grub/i386/io.h>
>  #include <grub/xen.h>
>  #include <grub/machine/kernel.h>
>
> +#define XEN_CONSOLE_PORT   0xe9

I think that this is not PVH specific thing. Could you move this to
more generic Xen header?

>  grub_uint64_t grub_rsdp_addr;

Hmmm... It seems to me that immediately after patch #8 GRUB2 build is
broken. Is not it?

> +static char hypercall_page[GRUB_XEN_PAGE_SIZE]
> +  __attribute__ ((aligned (GRUB_XEN_PAGE_SIZE)));
> +
> +static grub_uint32_t xen_cpuid_base;
> +
> +static void
> +grub_xen_panic (const char *msg)
> +{
> +  const char *c;
> +
> +  for (c =3D msg; *c; c++)
> +    grub_outb (*c, XEN_CONSOLE_PORT);
> +
> +  asm volatile ("hlt");

Should not you do something similar to grub-core/lib/i386/halt.c:stop() h=
ere?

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
> +  grub_xen_panic ("Found no Xen signature.\n");

"Found no Xen signature!\nSystem halted!\n"

Or maybe grub_xen_panic() should always add "System halted!\n".

> +}
> +
> +static void
> +grub_xen_setup_hypercall_page (void)
> +{
> +  grub_uint32_t msr, pfn, eax, ebx, ecx, edx;
> +
> +  grub_cpuid (xen_cpuid_base + 2, eax, ebx, ecx, edx);
> +  msr =3D ebx;
> +  pfn =3D (grub_uint32_t) (&hypercall_page[0]);

Could not you use hypercall_page alone here?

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
> +  grub_uint32_t __res, __ign0, __ign1, __ign2, __ign3, __ign4;
> +
> +  asm volatile ("call *%[callno]"
> +		: "=3Da" (__res), "=3Db" (__ign0), "=3Dc" (__ign1), "=3Dd" (__ign2),
> +		  "=3DS" (__ign3), "=3DD" (__ign4)
> +		: "1" (a0), "2" (a1), "3" (a2), "4" (a3), "5" (a4),

I think that you can drop all __ign* variables if you specify proper
registers in input argument. If this does not work you can use "+"
modifier instead of "=3D" in the output argument.

> +		  [callno] "a" (&hypercall_page[callno * 32])
> +		: "memory");
> +  return __res;
> +}

Daniel

