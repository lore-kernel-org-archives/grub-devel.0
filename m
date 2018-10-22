Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gEYEM-0005Zl-SI
	for mharc-grub-devel@gnu.org; Mon, 22 Oct 2018 07:18:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46052)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gEYEK-0005Yh-8h
	for grub-devel@gnu.org; Mon, 22 Oct 2018 07:18:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gEYEG-0007Yz-72
	for grub-devel@gnu.org; Mon, 22 Oct 2018 07:18:40 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:51172)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gEYEF-0007Yb-Lm
	for grub-devel@gnu.org; Mon, 22 Oct 2018 07:18:36 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w9MBDaIu090511; Mon, 22 Oct 2018 11:18:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=nMxeq/a5Ftu2TlX77z4b2s5h9vMYVfTCjxrFIyNuqww=;
	b=T5lSxflg5QEQ2+exfMd9DRIJGxuGdT0z9OSoCusfy9lB+pp6Gij7XHJ/LQWNyGdJT5Xz
	GhYCwMRjfa0cccpY2o9/y4Y7Oqeckdsyu9cTikDiMriu4ZEAe6poDVohPrgq7qariaGf
	n5hRzL1Mk0Lbt9ZSuWvcJUf3ISK005umiSAXTdjsnseBQ0jPGsYlg9Y3P9qxk14SuwJk
	lJNVRbyIm+720k4YzdjYJ04qb4xj/lOfj+5fw8jgIkp418teq0WKMLbKoCG/U1E+8ZaW
	x5YvKaq+J2mXJbAuFSVlJ5Qn9LBbsdR0N1PzTEvjLysXkJfqYwzn/OGyoWBb6e8SnaGq
	QA== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp2120.oracle.com with ESMTP id 2n7w0qdqy6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 22 Oct 2018 11:18:33 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w9MBIX8w014559
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Mon, 22 Oct 2018 11:18:33 GMT
Received: from abhmp0009.oracle.com (abhmp0009.oracle.com [141.146.116.15])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w9MBIXVB031712;
	Mon, 22 Oct 2018 11:18:33 GMT
Received: from olila.i.net-space.pl (/10.175.186.189)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 22 Oct 2018 04:18:32 -0700
Date: Mon, 22 Oct 2018 13:18:28 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: hans@knorrie.org, grub-devel@gnu.org, phcoder@gmail.com,
	xen-devel@lists.xen.org
Subject: Re: [Xen-devel] [PATCH v2 09/18] xen: add PVH boot entry code
Message-ID: <20181022111828.GB4548@olila.i.net-space.pl>
References: <20181009110317.6022-1-jgross@suse.com>
	<20181009110317.6022-10-jgross@suse.com>
	<20181019121706.GF4422@olila.i.net-space.pl>
	<c50d63d2-7039-b5be-8395-34e374ff5a23@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c50d63d2-7039-b5be-8395-34e374ff5a23@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9053
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810220100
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
X-List-Received-Date: Mon, 22 Oct 2018 11:18:41 -0000

On Fri, Oct 19, 2018 at 04:50:25PM +0200, Juergen Gross wrote:
> On 19/10/2018 14:17, Daniel Kiper wrote:
> > On Tue, Oct 09, 2018 at 01:03:08PM +0200, Juergen Gross wrote:
> >> Add the code for the Xen PVH mode boot entry.
> >>
> >> Signed-off-by: Juergen Gross <jgross@suse.com>
> >> ---
> >>  grub-core/kern/i386/xen/startup_pvh.S | 50 +++++++++++++++++++++++++++++++++++
> >>  1 file changed, 50 insertions(+)
> >>
> >> diff --git a/grub-core/kern/i386/xen/startup_pvh.S b/grub-core/kern/i386/xen/startup_pvh.S
> >> index e18ee5b31..0ddb63b31 100644
> >> --- a/grub-core/kern/i386/xen/startup_pvh.S
> >> +++ b/grub-core/kern/i386/xen/startup_pvh.S
> >> @@ -19,11 +19,61 @@
> >>
> >>  #include <config.h>
> >>  #include <grub/symbol.h>
> >> +#include <grub/machine/memory.h>
> >>
> >>  	.file	"startup_pvh.S"
> >>  	.text
> >> +	.globl	start, _start
> >> +	.code32
> >>
> >> +start:
> >> +_start:
> >> +	cld
> >> +	lgdt	gdtdesc
> >> +	ljmp	$GRUB_MEMORY_MACHINE_PROT_MODE_CSEG, $1f
> >> +1:
> >> +	movl	$GRUB_MEMORY_MACHINE_PROT_MODE_DSEG, %eax
> >> +	mov	%eax, %ds
> >> +	mov	%eax, %es
> >> +	mov	%eax, %ss
> >
> > Should not you load null descriptor into %fs and %gs?
> > Just in case...
>
> Hmm, if you want I can do that, sure.

Please do.

> >> +	leal	LOCAL(stack_end), %esp
> >> +
> >> +	/* Save address of start info structure. */
> >> +	mov	%ebx, pvh_start_info
> >> +	call	EXT_C(grub_main)
> >> +	/* Doesn't return. */
> >> +
> >> +	.p2align	3
> >> +gdt:
> >> +	.word	0, 0
> >> +	.byte	0, 0, 0, 0
> >> +
> >> +	/* -- code segment --
> >> +	 * base = 0x00000000, limit = 0xFFFFF (4 KiB Granularity), present
> >> +	 * type = 32bit code execute/read, DPL = 0
> >> +	 */
> >> +	.word	0xFFFF, 0
> >> +	.byte	0, 0x9A, 0xCF, 0
> >> +
> >> +	/* -- data segment --
> >> +	 * base = 0x00000000, limit 0xFFFFF (4 KiB Granularity), present
> >> +	 * type = 32 bit data read/write, DPL = 0
> >> +	 */
> >> +	.word	0xFFFF, 0
> >> +	.byte	0, 0x92, 0xCF, 0
> >> +
> >> +	.p2align	3
> >> +/* this is the GDT descriptor */
> >> +gdtdesc:
> >> +	.word	0x17		/* limit */
> >> +	.long	gdt		/* addr */
> >> +
> >> +	.p2align	2
> >>  /* Saved pointer to start info structure. */
> >>  	.globl	pvh_start_info
> >>  pvh_start_info:
> >>  	.long	0
> >> +
> >> +	.bss
> >> +	.space	(1 << 22)
> >
> > Hmmm... Why do we need 4 MiB here? If this is really needed then it begs for
> > a comment. And I would like to see a constant instead of plain number here.
>
> This is just copied from xen/startup.S
>
> I can reduce it to something near GRUB_MEMORY_MACHINE_PROT_STACK_SIZE
> (about 64kB).

GRUB_MEMORY_MACHINE_PROT_STACK_SIZE works for me.

Daniel

