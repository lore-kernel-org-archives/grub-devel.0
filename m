Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gDTiY-0005V1-7H
	for mharc-grub-devel@gnu.org; Fri, 19 Oct 2018 08:17:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34657)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gDTiV-0005Tz-M5
	for grub-devel@gnu.org; Fri, 19 Oct 2018 08:17:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gDTiM-0003nq-27
	for grub-devel@gnu.org; Fri, 19 Oct 2018 08:17:20 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:38912)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gDTiL-0003jz-Qk
	for grub-devel@gnu.org; Fri, 19 Oct 2018 08:17:13 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w9JC8W1a117847; Fri, 19 Oct 2018 12:17:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=GKGPI2TqZ1Q7SpFMZPCCR2dpnro9XemBz1KGJrigKCo=;
	b=4eZDQHdywOlHxmrZ6WEnMjmDe2fr0z2OqYts2i3v7qveOHGr3oQqEPSZ+aXXLvF+Un+r
	+FHrCnJ/g2oqZbGGDGN3ts/SCcCUcwVnPdQTZwmm0X+V7ImtsPFAdqvArjeO9oDd173j
	kG20Y8mNL92N3yz7N3LZFwHADZ4Dfku2NRiZ0MxoPhhLEn6SpidMsQM97EuCvvwEgx7U
	Jy9LYl+6KbLDQurZYnpmZerz+wMJF3ulBHTE1KiR4BkUoFpl2Eh1NVO6wvjjbhIYctyh
	ANyDSUe259JoFeVAngPHAaySbq+oZ3DdZuWlTtUTnhnCCVghW4xIc/IAHaNbT9CYFOp9
	NA== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp2120.oracle.com with ESMTP id 2n38nqkna6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 19 Oct 2018 12:17:11 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w9JCHBWC032227
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 19 Oct 2018 12:17:11 GMT
Received: from abhmp0010.oracle.com (abhmp0010.oracle.com [141.146.116.16])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w9JCHAVx029446;
	Fri, 19 Oct 2018 12:17:10 GMT
Received: from olila.i.net-space.pl (/10.175.180.66)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 19 Oct 2018 05:17:10 -0700
Date: Fri, 19 Oct 2018 14:17:06 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	hans@knorrie.org
Subject: Re: [PATCH v2 09/18] xen: add PVH boot entry code
Message-ID: <20181019121706.GF4422@olila.i.net-space.pl>
References: <20181009110317.6022-1-jgross@suse.com>
	<20181009110317.6022-10-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181009110317.6022-10-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9050
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810190110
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
X-List-Received-Date: Fri, 19 Oct 2018 12:17:24 -0000

On Tue, Oct 09, 2018 at 01:03:08PM +0200, Juergen Gross wrote:
> Add the code for the Xen PVH mode boot entry.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>
> ---
>  grub-core/kern/i386/xen/startup_pvh.S | 50 +++++++++++++++++++++++++++++++++++
>  1 file changed, 50 insertions(+)
>
> diff --git a/grub-core/kern/i386/xen/startup_pvh.S b/grub-core/kern/i386/xen/startup_pvh.S
> index e18ee5b31..0ddb63b31 100644
> --- a/grub-core/kern/i386/xen/startup_pvh.S
> +++ b/grub-core/kern/i386/xen/startup_pvh.S
> @@ -19,11 +19,61 @@
>
>  #include <config.h>
>  #include <grub/symbol.h>
> +#include <grub/machine/memory.h>
>
>  	.file	"startup_pvh.S"
>  	.text
> +	.globl	start, _start
> +	.code32
>
> +start:
> +_start:
> +	cld
> +	lgdt	gdtdesc
> +	ljmp	$GRUB_MEMORY_MACHINE_PROT_MODE_CSEG, $1f
> +1:
> +	movl	$GRUB_MEMORY_MACHINE_PROT_MODE_DSEG, %eax
> +	mov	%eax, %ds
> +	mov	%eax, %es
> +	mov	%eax, %ss

Should not you load null descriptor into %fs and %gs?
Just in case...

> +	leal	LOCAL(stack_end), %esp
> +
> +	/* Save address of start info structure. */
> +	mov	%ebx, pvh_start_info
> +	call	EXT_C(grub_main)
> +	/* Doesn't return. */
> +
> +	.p2align	3
> +gdt:
> +	.word	0, 0
> +	.byte	0, 0, 0, 0
> +
> +	/* -- code segment --
> +	 * base = 0x00000000, limit = 0xFFFFF (4 KiB Granularity), present
> +	 * type = 32bit code execute/read, DPL = 0
> +	 */
> +	.word	0xFFFF, 0
> +	.byte	0, 0x9A, 0xCF, 0
> +
> +	/* -- data segment --
> +	 * base = 0x00000000, limit 0xFFFFF (4 KiB Granularity), present
> +	 * type = 32 bit data read/write, DPL = 0
> +	 */
> +	.word	0xFFFF, 0
> +	.byte	0, 0x92, 0xCF, 0
> +
> +	.p2align	3
> +/* this is the GDT descriptor */
> +gdtdesc:
> +	.word	0x17		/* limit */
> +	.long	gdt		/* addr */
> +
> +	.p2align	2
>  /* Saved pointer to start info structure. */
>  	.globl	pvh_start_info
>  pvh_start_info:
>  	.long	0
> +
> +	.bss
> +	.space	(1 << 22)

Hmmm... Why do we need 4 MiB here? If this is really needed then it begs for
a comment. And I would like to see a constant instead of plain number here.

Daniel

