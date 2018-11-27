Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gRk18-0001hy-Oy
	for mharc-grub-devel@gnu.org; Tue, 27 Nov 2018 15:31:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53742)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gRk16-0001gX-7t
	for grub-devel@gnu.org; Tue, 27 Nov 2018 15:31:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gRk11-0002eQ-0z
	for grub-devel@gnu.org; Tue, 27 Nov 2018 15:31:32 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:38308)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gRk10-0002dr-No
	for grub-devel@gnu.org; Tue, 27 Nov 2018 15:31:26 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wARK9QMJ061581; Tue, 27 Nov 2018 20:31:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	content-transfer-encoding : in-reply-to; s=corp-2018-07-02;
	bh=8SwGdBX2MuNuZa5f11iHzgSqburdNtlQFJA93kChjUQ=;
	b=S6KyuuGdVzG2IPL/LU9BMHsI6oqDzizLZltU+z4xO2b9j5xeWV99cjDpBL9f+c4ub+Ba
	lmVKXDCLy35K9R+wG7g/zcLSOKEgl0cU3keOGBLAnp0VJSp6LsC4zInBHRS/2lfMsawg
	SLrelLkM463MHTlPhlcjzy9PgWAspSyad1pgzY4QKYUQQEf08SCn8nPZYracVTHfXmiv
	UpidOS2JTiECaOjI6T1bZXh1rtYbn15gKnmZYrUljzHSeaMpLUmXppGPPW0ioH+qPNPR
	hNOa0b1Ht/Dy4Vt/gLyq8xVws/cdiW1Rd/G0SK6E1Biw7pRsIxk6Bk5kTj2TfHv6CiIe
	7A== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp2120.oracle.com with ESMTP id 2nxy9r6ck8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 27 Nov 2018 20:31:15 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id wARKVFkF022125
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 27 Nov 2018 20:31:15 GMT
Received: from abhmp0020.oracle.com (abhmp0020.oracle.com [141.146.116.26])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id wARKVEmP021559;
	Tue, 27 Nov 2018 20:31:14 GMT
Received: from tomti.i.net-space.pl (/10.175.171.161)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 27 Nov 2018 12:31:14 -0800
Date: Tue, 27 Nov 2018 21:31:10 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	roger.pau@citrix.com, hans@knorrie.org
Subject: Re: [PATCH v5 11/20] xen: setup hypercall page for PVH
Message-ID: <20181127203110.bcti52xm2jnqux5k@tomti.i.net-space.pl>
References: <20181121142855.13537-1-jgross@suse.com>
	<20181121142855.13537-12-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20181121142855.13537-12-jgross@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9090
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1811270172
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by userp2120.oracle.com id
	wARK9QMJ061581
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
X-List-Received-Date: Tue, 27 Nov 2018 20:31:33 -0000

On Wed, Nov 21, 2018 at 03:28:46PM +0100, Juergen Gross wrote:
> Add the needed code to setup the hypercall page for calling into the
> Xen hypervisor.
>
> Import the XEN_HVM_DEBUGCONS_IOPORT define from Xen unstable into
> include/xen/arch-x86/xen.h
>
> Signed-off-by: Juergen Gross <jgross@suse.com>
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
> ---
>  grub-core/kern/i386/xen/pvh.c | 79 +++++++++++++++++++++++++++++++++++=
++++++++
>  include/xen/arch-x86/xen.h    |  7 ++++
>  2 files changed, 86 insertions(+)
>
> diff --git a/grub-core/kern/i386/xen/pvh.c b/grub-core/kern/i386/xen/pv=
h.c
> index 4f629b15e..478cef0d1 100644
> --- a/grub-core/kern/i386/xen/pvh.c
> +++ b/grub-core/kern/i386/xen/pvh.c
> @@ -20,15 +20,94 @@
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
> +  grub_uint32_t msr, pfn, eax, ebx, ecx, edx;
> +
> +  grub_cpuid (xen_cpuid_base + 2, eax, ebx, ecx, edx);

Could not you use a constant instead of plain 2 here? Is there anything
like that in Xen headers? If not please add a comment what grub_cpuid ()
and wrmsr do. One line is sufficient.

> +  msr =3D ebx;
> +  pfn =3D (grub_uint32_t) (&hypercall_page);

Is it PFN? Really? I do not think so.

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
> +  grub_uint32_t __res, dummy;
> +
> +  asm volatile ("call *%[callno]"
> +		: "=3Da" (__res), "=3Db" (dummy), "=3Dc" (dummy), "=3Dd" (dummy),
> +		  "=3DS" (dummy), "=3DD" (dummy)
> +		: "1" (a0), "2" (a1), "3" (a2), "4" (a3), "5" (a4),
> +		  [callno] "a" (&hypercall_page[callno * 32])
> +		: "memory");

Have you tried "+b", "+c", ... instead of "=3Db", "=3Dc", ...?

Daniel

