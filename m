Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L63qg-0006DS-IU
	for mharc-grub-devel@gnu.org; Fri, 28 Nov 2008 08:57:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L63qd-00067d-NJ
	for grub-devel@gnu.org; Fri, 28 Nov 2008 08:57:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L63qa-0005yU-8G
	for grub-devel@gnu.org; Fri, 28 Nov 2008 08:57:29 -0500
Received: from [199.232.76.173] (port=33298 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L63qZ-0005xt-VJ
	for grub-devel@gnu.org; Fri, 28 Nov 2008 08:57:28 -0500
Received: from igw3.br.ibm.com ([32.104.18.26]:60289)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <mrabran@linux.vnet.ibm.com>) id 1L63qY-00014i-B1
	for grub-devel@gnu.org; Fri, 28 Nov 2008 08:57:26 -0500
Received: from d24relay01.br.ibm.com (unknown [9.8.31.16])
	by igw3.br.ibm.com (Postfix) with ESMTP id 9DB2A390305
	for <grub-devel@gnu.org>; Fri, 28 Nov 2008 11:54:35 -0200 (BRDT)
Received: from d24av01.br.ibm.com (d24av01.br.ibm.com [9.18.232.46])
	by d24relay01.br.ibm.com (8.13.8/8.13.8/NCO v9.1) with ESMTP id
	mASEuxSq3788836
	for <grub-devel@gnu.org>; Fri, 28 Nov 2008 11:56:59 -0300
Received: from d24av01.br.ibm.com (loopback [127.0.0.1])
	by d24av01.br.ibm.com (8.12.11.20060308/8.13.3) with ESMTP id
	mASDvONE031249
	for <grub-devel@gnu.org>; Fri, 28 Nov 2008 11:57:24 -0200
Received: from [9.8.14.46] ([9.8.14.46])
	by d24av01.br.ibm.com (8.12.11.20060308/8.12.11) with ESMTP id
	mASDvNGA031222
	for <grub-devel@gnu.org>; Fri, 28 Nov 2008 11:57:23 -0200
From: Manoel Rebelo Abranches <mrabran@linux.vnet.ibm.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <48f46e890811280512h1dd25b0cicbc08bcacc549bd0@mail.gmail.com>
References: <48f46e890811280512h1dd25b0cicbc08bcacc549bd0@mail.gmail.com>
Content-Type: text/plain
Date: Fri, 28 Nov 2008 11:57:20 -0200
Message-Id: <1227880641.7095.8.camel@manoel-laptop>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.1 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (tstamp-)
Subject: Re: G5 powerpc64 undefined reference to `grub_machine_mmap_iterate'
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
X-List-Received-Date: Fri, 28 Nov 2008 13:57:32 -0000

I have already sent a patch to correct this.
look at the email with subject [PATCH] Compilation PowerPC64.
It should work for you.
On Sat, 2008-11-29 at 00:12 +1100, peter cros wrote:
> After Revision 1924
>         Harmonize ieee1275's grub_available_iterate() with the generic
>         grub_machine_mmap_iterate()
> 
> Attempting to make Rev 1928, configuration ieee1275 on G5 powerpc64 I
> am stuck with this error:
> 
> kernel_elf-kern_ieee1275_init.o: In function `grub_claim_heap':
> /home/pxw/src/grub2/build/../kern/ieee1275/init.c:182: undefined
> reference to `grub_machine_mmap_iterate'
> kernel_elf-symlist.o:(.data+0x38c): undefined reference to
> `grub_machine_mmap_iterate'
> collect2: ld returned 1 exit status
> make: *** [kernel.elf] Error 1
> 
> I cant find it, would appreciate help.
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
-- 
Best Regards,

Manoel Abranches <mrabran@linux.vnet.ibm.com>
IBM Linux Technology Center Brazil



