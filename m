Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gD9mo-00064e-S4
	for mharc-grub-devel@gnu.org; Thu, 18 Oct 2018 11:00:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46795)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gD9mi-0005uf-CT
	for grub-devel@gnu.org; Thu, 18 Oct 2018 11:00:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gD9mR-0000i6-BY
	for grub-devel@gnu.org; Thu, 18 Oct 2018 11:00:14 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:47250)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gD9mQ-0000fT-7L
	for grub-devel@gnu.org; Thu, 18 Oct 2018 11:00:06 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w9IExixl138556; Thu, 18 Oct 2018 15:00:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=OxnV+cbX22QKevSdX3+PdQzkqRZFBIrcG5XqKBlRPkM=;
	b=NSMEXzYSc5WCmImfNDbHR1RO2ce3rphcW83QA2aNbEQIRIGeeHKGqhvPL/+5Ds+8qQsT
	B17b8PCXU/scHsJfkvHrtRU681R0g8+IAyAF7ShHR9ETxnzjm/yquSkYZPnA4i0o+War
	q/kZGveW7785ykmIELIiPZMu+mEHIIACiIcNpnvJcJV5CTKT9YARDa9qV1w6qj/kAxss
	qdBdfIWm/tna7nZOAeJc/BM6m3s89fT4sC0lntRMk2TAhCHc4Z4lqK2sFVac1oGa4kVH
	7howWYx1bGvS3O0stZ2l0cV4p6HkSmo/5x5RKeXp/2L8YEaSagKeWtYXD+N3oy4fsjjd
	zw== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp2130.oracle.com with ESMTP id 2n384uf92q-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 18 Oct 2018 15:00:03 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w9IF02IS026365
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 18 Oct 2018 15:00:02 GMT
Received: from abhmp0007.oracle.com (abhmp0007.oracle.com [141.146.116.13])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w9IF00WL028143;
	Thu, 18 Oct 2018 15:00:00 GMT
Received: from olila.i.net-space.pl (/10.175.199.59)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 18 Oct 2018 07:59:59 -0700
Date: Thu, 18 Oct 2018 16:59:55 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	hans@knorrie.org
Subject: Re: [PATCH v2 04/18] xen: prepare common code for Xen PVH support
Message-ID: <20181018145955.GC5225@olila.i.net-space.pl>
References: <20181009110317.6022-1-jgross@suse.com>
	<20181009110317.6022-5-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181009110317.6022-5-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9049
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=982
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810180130
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.86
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
X-List-Received-Date: Thu, 18 Oct 2018 15:00:29 -0000

On Tue, Oct 09, 2018 at 01:03:03PM +0200, Juergen Gross wrote:
> Some common code needs to be special cased for Xen PVH mode. This hits
> mostly Xen PV mode specific areas.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>
> ---
>  grub-core/kern/i386/tsc.c         | 2 +-
>  include/grub/i386/pc/int.h        | 3 +++
>  include/grub/i386/tsc.h           | 2 +-
>  include/grub/i386/xen/hypercall.h | 5 ++++-
>  include/grub/kernel.h             | 4 +++-
>  5 files changed, 12 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/kern/i386/tsc.c b/grub-core/kern/i386/tsc.c
> index f266eb131..43fee3a13 100644
> --- a/grub-core/kern/i386/tsc.c
> +++ b/grub-core/kern/i386/tsc.c
> @@ -65,7 +65,7 @@ grub_tsc_init (void)
>
>    tsc_boot_time = grub_get_tsc ();
>
> -#ifdef GRUB_MACHINE_XEN
> +#if defined (GRUB_MACHINE_XEN) || defined (GRUB_MACHINE_XENPVH)

s/GRUB_MACHINE_XENPVH/GRUB_MACHINE_XEN_PVH/

>    (void) (grub_tsc_calibrate_from_xen () || calibrate_tsc_hardcode());
>  #elif defined (GRUB_MACHINE_EFI)
>    (void) (grub_tsc_calibrate_from_pmtimer () || grub_tsc_calibrate_from_pit () || grub_tsc_calibrate_from_efi() || calibrate_tsc_hardcode());
> diff --git a/include/grub/i386/pc/int.h b/include/grub/i386/pc/int.h
> index 16a53e4fe..46fb1e397 100644
> --- a/include/grub/i386/pc/int.h
> +++ b/include/grub/i386/pc/int.h
> @@ -51,9 +51,12 @@ struct grub_bios_int_registers
>  #define  GRUB_CPU_INT_FLAGS_DEFAULT   0
>  #endif
>
> +#ifndef GRUB_MACHINE_XENPVH
>  void EXPORT_FUNC (grub_bios_interrupt) (grub_uint8_t intno,
>  					struct grub_bios_int_registers *regs)
>       __attribute__ ((regparm(3)));
> +#endif

Is it an issue with this declaration? I think that you should take care
about grub-core/kern/i386/int.S. So, relevant Makefile should be
updated instead of this declaration.

Daniel

