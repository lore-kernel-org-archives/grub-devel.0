Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L63oR-0003EQ-0Q
	for mharc-grub-devel@gnu.org; Fri, 28 Nov 2008 08:55:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L63oP-0003CO-5h
	for grub-devel@gnu.org; Fri, 28 Nov 2008 08:55:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L63oN-0003A4-Hj
	for grub-devel@gnu.org; Fri, 28 Nov 2008 08:55:12 -0500
Received: from [199.232.76.173] (port=45095 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L63oM-00038l-NK
	for grub-devel@gnu.org; Fri, 28 Nov 2008 08:55:10 -0500
Received: from igw1.br.ibm.com ([32.104.18.24]:40261)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <mrabran@linux.vnet.ibm.com>) id 1L63oJ-0000ZN-VP
	for grub-devel@gnu.org; Fri, 28 Nov 2008 08:55:09 -0500
Received: from d24relay01.br.ibm.com (unknown [9.8.31.16])
	by igw1.br.ibm.com (Postfix) with ESMTP id D6BEE32C33F
	for <grub-devel@gnu.org>; Fri, 28 Nov 2008 11:51:37 -0200 (BRDT)
Received: from d24av01.br.ibm.com (d24av01.br.ibm.com [9.18.232.46])
	by d24relay01.br.ibm.com (8.13.8/8.13.8/NCO v9.1) with ESMTP id
	mASEsZZN3686484
	for <grub-devel@gnu.org>; Fri, 28 Nov 2008 11:54:35 -0300
Received: from d24av01.br.ibm.com (loopback [127.0.0.1])
	by d24av01.br.ibm.com (8.12.11.20060308/8.13.3) with ESMTP id
	mASDsxGp025038
	for <grub-devel@gnu.org>; Fri, 28 Nov 2008 11:54:59 -0200
Received: from [9.8.14.46] ([9.8.14.46])
	by d24av01.br.ibm.com (8.12.11.20060308/8.12.11) with ESMTP id
	mASDsxdK024969
	for <grub-devel@gnu.org>; Fri, 28 Nov 2008 11:54:59 -0200
From: Manoel Rebelo Abranches <mrabran@linux.vnet.ibm.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1227562245.28878.12.camel@dv>
References: <1227556704.7585.2.camel@manoel-laptop>
	<1227562245.28878.12.camel@dv>
Content-Type: text/plain
Date: Fri, 28 Nov 2008 11:54:56 -0200
Message-Id: <1227880496.7095.6.camel@manoel-laptop>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.1 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (tstamp-)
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
X-List-Received-Date: Fri, 28 Nov 2008 13:55:13 -0000

My patch only corrects the compilation error introduced by revision
1924. I have tested it in both P5 and P6 machines and all worked right.

On Mon, 2008-11-24 at 16:30 -0500, Pavel Roskin wrote:
> On Mon, 2008-11-24 at 17:58 -0200, Manoel wrote:
> > This patch corrects compilation in PowerPC64 due to some recent changes.
> 
> The compilation problems exist even when compiling for 32-bit PowerPC.
> However, I'm getting errors in qemu with your patch:
> 
> 
> stack: 5bfff80 malloc_base: 0 0x05800000 0x06000000
> ERROR: OF_property_copy cannot get property 'CodeGen-copyright' for
> openprom
> ERROR: OF_property_copy cannot get property 'architecture' for
> device-tree
> Warning: attempt to claim over our own code!
> Welcome to GRUB!
> 
> out of memory
> Aborted. Press any key to exit
> 
> 
> It used to work without "out of memory" before.  I think the breakage is
> bigger than just in compilation.
> 
-- 
Best Regards,

Manoel Abranches <mrabran@linux.vnet.ibm.com>
IBM Linux Technology Center Brazil



