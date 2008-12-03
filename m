Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L7vsR-0007Fu-Il
	for mharc-grub-devel@gnu.org; Wed, 03 Dec 2008 12:51:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L7vsQ-0007FU-1N
	for grub-devel@gnu.org; Wed, 03 Dec 2008 12:51:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L7vsN-0007ER-70
	for grub-devel@gnu.org; Wed, 03 Dec 2008 12:51:04 -0500
Received: from [199.232.76.173] (port=48700 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L7vsN-0007EO-2I
	for grub-devel@gnu.org; Wed, 03 Dec 2008 12:51:03 -0500
Received: from igw2.br.ibm.com ([32.104.18.25]:40114)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <mrabran@linux.vnet.ibm.com>) id 1L7vsM-0001Vt-DN
	for grub-devel@gnu.org; Wed, 03 Dec 2008 12:51:02 -0500
Received: from d24relay01.br.ibm.com (unknown [9.8.31.16])
	by igw2.br.ibm.com (Postfix) with ESMTP id CDCF717F713
	for <grub-devel@gnu.org>; Wed,  3 Dec 2008 14:34:26 -0200 (BRDT)
Received: from d24av02.br.ibm.com (d24av02.br.ibm.com [9.18.232.47])
	by d24relay01.br.ibm.com (8.13.8/8.13.8/NCO v9.1) with ESMTP id
	mB3IoXhR3145860
	for <grub-devel@gnu.org>; Wed, 3 Dec 2008 15:50:33 -0300
Received: from d24av02.br.ibm.com (loopback [127.0.0.1])
	by d24av02.br.ibm.com (8.12.11.20060308/8.13.3) with ESMTP id
	mB3HowO4023635
	for <grub-devel@gnu.org>; Wed, 3 Dec 2008 15:50:58 -0200
Received: from [9.18.253.135] (Senigalia-009018253135.br.ibm.com
	[9.18.253.135])
	by d24av02.br.ibm.com (8.12.11.20060308/8.12.11) with ESMTP id
	mB3How2a023603
	for <grub-devel@gnu.org>; Wed, 3 Dec 2008 15:50:58 -0200
From: Manoel Rebelo Abranches <mrabran@linux.vnet.ibm.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1228325384.4049.22.camel@dv>
References: <1227556704.7585.2.camel@manoel-laptop>
	<1227562245.28878.12.camel@dv>  <20081128194041.GC7980@thorin>
	<1228321247.4049.0.camel@dv>  <1228325384.4049.22.camel@dv>
Content-Type: text/plain
Date: Wed, 03 Dec 2008 15:50:06 -0200
Message-Id: <1228326606.7038.20.camel@manoel-laptop>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.1 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Compilation PowerPC64
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 03 Dec 2008 17:51:06 -0000

Hi Pavel. The patch which changes the link address from 0x10000 to
0x200000 was sent by me.
there was a overlapping of the load-base used in CHRP/PAPR machines
0x4000 and the link address of the ELF segments. The address used is the
same that Yaboot uses but theoretically any address that don't causes
overlap should work (provide that it also doesn't overlap real-base and
that there is space to load the kernel).

On Wed, 2008-12-03 at 12:29 -0500, Pavel Roskin wrote:
> On Wed, 2008-12-03 at 11:20 -0500, Pavel Roskin wrote:
> 
> > r1923 has no "out of memory" problem.  r1924 doesn't compile.
> 
> I think I understand something now.  "out of memory" is caused by
> heap_init() inside grub_claim_heap() failing due to memory overlap (by
> the way, I hate functions inside functions).
> 
> In r1923:
> 
> _start=0x10000
> _end=0x23640
> addr=0x200000
> (addr + len)=0x3fffff
> 
> In r1933:
> 
> _start=0x200000
> _end=0x213658
> addr=0x200000
> (addr + len)=0x3fffff
> 
> Thus, we have an overlap.  This is caused by r1928.  Changing the link
> address in conf/powerpc-ieee1275.rmk from 0x200000 to 0x100000 makes
> _start equal 0x100000 and resolves the "out of memory" problem.
> 
> The "addr" variable comes from HEAP_MIN_SIZE, and it's also 0x200000.
> 
> I'm testing PowerPC code in qemu, which doesn't provide the memory
> information, so the problem may not exist on real machines.
> 
> If linking at 0x200000 is important, we could allocate heap after _end.
> 
-- 
Best Regards,

Manoel Abranches <mrabran@linux.vnet.ibm.com>
IBM Linux Technology Center Brazil



