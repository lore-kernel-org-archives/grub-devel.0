Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C2Xh2-00073R-67
	for mharc-grub-devel@gnu.org; Wed, 01 Sep 2004 12:10:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C2Xh0-000738-2I
	for grub-devel@gnu.org; Wed, 01 Sep 2004 12:10:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C2Xgz-00072m-82
	for grub-devel@gnu.org; Wed, 01 Sep 2004 12:10:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C2Xgz-00072B-1W
	for grub-devel@gnu.org; Wed, 01 Sep 2004 12:10:37 -0400
Received: from [207.217.120.253] (helo=audiogram.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C2Xb1-0001Qn-8H
	for grub-devel@gnu.org; Wed, 01 Sep 2004 12:04:27 -0400
Received: from bi01p1.co.us.ibm.com ([32.97.110.142] helo=[192.168.0.6])
	by audiogram.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1C2Xb0-00039P-KC
	for grub-devel@gnu.org; Wed, 01 Sep 2004 09:04:26 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <200409011027.04994.okuji@enbug.org>
References: <842B9E25-FA16-11D8-A0F6-000A95A0560C@penguinppc.org>
	<87llfwwqgc.fsf@marco.marco-g.com>
	<2B66FF58-FAF3-11D8-89E9-000A95A0560C@penguinppc.org>
	<200409011027.04994.okuji@enbug.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <981D02A4-FC30-11D8-806D-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 1 Sep 2004 11:04:24 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7951bd76dc79891761044997f558e72f5a350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 32.97.110.142
Subject: Re: patch for PPC Old World Macintosh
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
X-List-Received-Date: Wed, 01 Sep 2004 16:10:38 -0000

On Sep 1, 2004, at 3:27 AM, Yoshinori K. Okuji wrote:

> On Tuesday 31 August 2004 04:12, Hollis Blanchard wrote:
>> Hmm. I think the i386 loader doesn't worry about such things, but
>> rather loads the kernel in a fixed region?
>
> Here is a short description about how GRUB/i386-pc works:
>
> 1. At the initialization stage, GRUB reserves about 2/3 of the whole
> memory for OS images. This starts from 1MB. GRUB never use this region
> for its own use.

Ah thanks for the explanation! I think I'm getting it. You just avoid 
calling grub_mm_init_region() on the memory from 1MB up to 3/4 of the 
total memory.

So in a system with 64M of RAM, from 1MB to ~49M is avoided and never 
used for the grub heap (or anything else for that matter). 49M to 64M 
would be allocated to the grub heap.

> 2. When GRUB boots an OS image actually, GRUB releases all memory
> regions which have been allocated for its own use.
>
> 3. GRUB copies OS images to appropriate locations, according to
> Multiboot Header or other information. This stage is performed by the
> kernel (more precisely, the assembly code located at the region
> starting from 0x8000).

Ok, the bulk of Linux is loaded at GRUB_LINUX_BZIMAGE_ADDR (1MB) so 
that's fine...

I see when you load multiboot ELF segments you require that they live 
in the 1M+ unreserved region described above. What OSs use multiboot, 
and are they all linked at 1MB or above?

I think this could indeed work on PPC. Right now the entry point and 
thus load base is hardcoded to 20M. I think we can claim all free 
memory below 20M for the grub heap and leave the rest for OSs.

Of course that would mean that all OSs on PPC must also be linked above 
20M, but I think that is safest. Open Firmware can live at various 
spots across different machines, including 4-5M and 12-20M. Right now 
grub links and loads at 2M (but could load as low as 16K if we wanted 
to). That leaves the most viable hole between 5M and 12M, or above 20M. 
Linux kernels with attached ramdisks can be quite large...

-Hollis



