Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtqBI-0002b5-Mg
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2009 17:28:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtqBG-0002aj-H3
	for grub-devel@gnu.org; Tue, 14 Apr 2009 17:28:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtqBB-0002aL-Bs
	for grub-devel@gnu.org; Tue, 14 Apr 2009 17:28:33 -0400
Received: from [199.232.76.173] (port=45692 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtqBB-0002aI-5j
	for grub-devel@gnu.org; Tue, 14 Apr 2009 17:28:29 -0400
Received: from fed1rmmtao104.cox.net ([68.230.241.42]:44814)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <joey+lists@kidfixit.com>) id 1LtqBA-0006Xk-LW
	for grub-devel@gnu.org; Tue, 14 Apr 2009 17:28:28 -0400
Received: from fed1rmimpo03.cox.net ([70.169.32.75]) by fed1rmmtao104.cox.net
	(InterMail vM.7.08.02.01 201-2186-121-102-20070209) with ESMTP id
	<20090414212823.NUZD16134.fed1rmmtao104.cox.net@fed1rmimpo03.cox.net>
	for <grub-devel@gnu.org>; Tue, 14 Apr 2009 17:28:23 -0400
Received: from mail.phx1.kidfixit.com ([70.176.72.70])
	by fed1rmimpo03.cox.net with bizsmtp
	id fZUN1b0041Wz6ty04ZUNpF; Tue, 14 Apr 2009 17:28:22 -0400
X-Authority-Analysis: v=1.0 c=1 a=VwQbUJbxAAAA:8 a=F8hYwJOlAAAA:8
	a=Z4Rwk6OoAAAA:8 a=Vt2AcnKqAAAA:8 a=VFWSMWWkcTG7IJDmg7kA:9
	a=QFrKiFBfZ-uu2WyA8r8A:7 a=Ca5_apHfs776Bhupfb3M8qsXKwYA:4
	a=-ZQhYGXY2L8A:10
	a=Z45Nz9a7-SRhuroD:21 a=ctli9K5T1GDj0qM5:21
X-CM-Score: 0.00
Received: from toolshiner.phx1.kidfixit.com (unknown [10.1.0.2])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.phx1.kidfixit.com (Postfix) with ESMTP id 14F4C806BA72
	for <grub-devel@gnu.org>; Tue, 14 Apr 2009 21:28:22 +0000 (UTC)
References: <49E4C9EE.1030507@gmail.com>
Message-ID: <cone.1239744501.891500.3361.1000@toolshiner.phx1.kidfixit.com>
X-Mailer: http://www.courier-mta.org/cone/
From: Joey Korkames <joey+lists@kidfixit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 14 Apr 2009 14:28:21 -0700
Mime-Version: 1.0
Content-Type: text/plain; format=flowed; charset="US-ASCII"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Kexec loading grub2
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
X-List-Received-Date: Tue, 14 Apr 2009 21:28:34 -0000

For a number of weird reasons, I would find the ability to kexec into grub2 from a running linux system useful.

In looking at the current code out there, there seems to be two ways to make 
grub2 able to support this:

1)  Add a 32-bit load segment to boot/i386/pc/lnxboot.S as described by
 http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=blob;f=Documentation/x86/boot.txt (at the bottom)

  grub4dos (which is kexec'able) implements this in startup_32: @ http://svn.gna.org/viewcvs/grub4dos/trunk/stage2/dosstart.S?view=markup


2) Adjust the ELF images made by grub-mkimage (for coreboot) to be loaded by kexec-tools's ELF loader (or vice-versa).
  
  I figure this is the best route to go about adding kexec boot ability to grub2
  since the BIOS-services-less kexec environment may be similar to coreboot's environment.

  Currently, loading this image:

    grub-mkelfimage --directory=/usr/lib/grub/i386-coreboot --prefix="/boot/grub" --output=grub2.elf --memdisk=memdisk.cpio memdisk cpio

    #readelf -l grub2.elf 
    > 
    > Elf file type is EXEC (Executable file)
    > Entry point 0x8200
    > There are 3 program headers, starting at offset 52
    > 
    > Program Headers:
    >   Type           Offset   VirtAddr   PhysAddr   FileSiz MemSiz  Flg Align
    >   LOAD           0x000094 0x00008200 0x00008200 0x06fd8 0x0e86c RWE 0x20
    >   GNU_STACK      0x00706c 0x00000000 0x00000000 0x00000 0x00000 RWE 0x4
    >   LOAD           0x00706c 0x00017000 0x00017000 0x73fb0 0x73fb0 RWE 0x4
    > 

    #file -k grub2.elf 
    > grub2.elf: ELF 32-bit LSB executable, Intel 80386, version 1 (SYSV), statically linked, stripped
  
  like so:
  (using latest git://git.kernel.org/pub/scm/linux/kernel/git/horms/kexec-tools.git)
  # kexec --type multiboot-x86 --load grub2.elf
  
  issues this error:
  > Base address: 8200 is not page aligned
  
  The original kexec kernel patch maintainer had these things to say about that:
  https://lists.linux-foundation.org/pipermail/fastboot/2005-August/008743.html
  http://www.mail-archive.com/fastboot@lists.linux-foundation.org/msg00249.html

  I noticed this line in the grub2 src:
   ./conf/i386-coreboot.rmk:36:kernel_elf_LDFLAGS = $(COMMON_LDFLAGS) -Wl,-N,-S,-Ttext,0x8200,-Bstatic
  but I'm sure there's gonna be more involved than just changing that to 0x8000.
  
  kexec_test is an example of a kexec-loadable elf:
   (http://git.kernel.org/?p=linux/kernel/git/horms/kexec-tools.git;a=tree;f=kexec_test;hb=HEAD)
   #file -k kexec-tools.git/build/lib/kexec-tools/kexec_test
   > kexec_test: ELF 32-bit LSB executable, Intel 80386, version 1 (SYSV), statically linked, not stripped

   #readelf -l /tmp/kexec-tools/build/lib/kexec-tools/kexec
   > 
   > Elf file type is EXEC (Executable file)
   > Entry point 0x109c4
   > There are 2 program headers, starting at offset 52
   > 
   > Program Headers:
   >   Type           Offset   VirtAddr   PhysAddr   FileSiz MemSiz  Flg Align
   >   LOAD           0x001000 0x00010000 0x00010000 0x00e40 0x00e40 R E 0x1000
   >   LOAD           0x002000 0x00011000 0x00011000 0x00000 0x0102c RW  0x1000
   > 
   >  Section to Segment mapping:
   >   Segment Sections...
   >    00     .text 
   >    01     .bss
   

I don't have the know-how currently to implement either route but I may be able to
learn with a little guidance. I'm asking about it here so as not to repeat any work-in-progress.

Thanks
-joey


