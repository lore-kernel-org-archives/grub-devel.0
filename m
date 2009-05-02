Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0NKM-0000Gr-9s
	for mharc-grub-devel@gnu.org; Sat, 02 May 2009 18:04:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0NKL-0000FU-3I
	for grub-devel@gnu.org; Sat, 02 May 2009 18:04:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0NKG-0000BT-Ix
	for grub-devel@gnu.org; Sat, 02 May 2009 18:04:56 -0400
Received: from [199.232.76.173] (port=35791 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0NKG-0000BM-Cr
	for grub-devel@gnu.org; Sat, 02 May 2009 18:04:52 -0400
Received: from fed1rmmtao102.cox.net ([68.230.241.44]:50477)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <joey+lists@kidfixit.com>) id 1M0NKF-0007lD-Qx
	for grub-devel@gnu.org; Sat, 02 May 2009 18:04:52 -0400
Received: from fed1rmimpo02.cox.net ([70.169.32.72]) by fed1rmmtao102.cox.net
	(InterMail vM.7.08.02.01 201-2186-121-102-20070209) with ESMTP id
	<20090502220448.OKFV20976.fed1rmmtao102.cox.net@fed1rmimpo02.cox.net>
	for <grub-devel@gnu.org>; Sat, 2 May 2009 18:04:48 -0400
Received: from mail.phx1.kidfixit.com ([70.176.72.70])
	by fed1rmimpo02.cox.net with bizsmtp
	id mm4p1b0041Wz6ty04m4pxc; Sat, 02 May 2009 18:04:49 -0400
X-Authority-Analysis: v=1.0 c=1 a=7IWYJo9MUKSg1D74O6AA:9
	a=wBdHXdpa_p4tSQfJ62jk1SffzW8A:4 a=sbYl8IS1ED2V2bCk:21
	a=ZXDIuVeg83IOnse4:21
X-CM-Score: 0.00
Received: from toolshiner.phx1.kidfixit.com (unknown [10.1.0.2])
	(using TLSv1 with cipher ADH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.phx1.kidfixit.com (Postfix) with ESMTP id BA746806DE79
	for <grub-devel@gnu.org>; Sat,  2 May 2009 22:04:48 +0000 (UTC)
References: <49E4C9EE.1030507@gmail.com>
	<cone.1239744501.891500.3361.1000@toolshiner.phx1.kidfixit.com>
	<20090502114515.GF28362@thorin>
Message-ID: <cone.1241301887.843802.17161.1000@toolshiner.phx1.kidfixit.com>
X-Mailer: http://www.courier-mta.org/cone/
From: Joey Korkames <joey+lists@kidfixit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 02 May 2009 15:04:47 -0700
Mime-Version: 1.0
Content-Type: text/plain; format=flowed; charset="US-ASCII"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Kexec loading grub2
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
X-List-Received-Date: Sat, 02 May 2009 22:04:57 -0000

> Please use Multiboot.  It's about time we start standarising on boot
> protocols...
> 
>>  # kexec --type multiboot-x86 --load grub2.elf
>>   issues this error:
>>  > Base address: 8200 is not page aligned
> 
> Multiboot doesn't require that load addresses are page aligned, but I think you
> can change the link address without much trouble.
> 

I'll try changing the load address in the .rmk and 
see where that goes with --type multiboot-x86.

> If you use 0x100000, though, the Linux loader will probably stop working.

I'm not too worried about breaking the linux loader since kexec can load linux 
directly...as long as it can load some other OS's (multiboot - kexec can only multiboot Xen, *BSD)
or chainloader, I'll be happy.

Thanks for the response!

-joey




