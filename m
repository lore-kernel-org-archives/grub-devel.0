Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JFHM0-0004io-M1
	for mharc-grub-devel@gnu.org; Wed, 16 Jan 2008 18:07:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JFHLy-0004ft-IG
	for grub-devel@gnu.org; Wed, 16 Jan 2008 18:07:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JFHLx-0004eM-OD
	for grub-devel@gnu.org; Wed, 16 Jan 2008 18:07:26 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JFHLx-0004du-FB
	for grub-devel@gnu.org; Wed, 16 Jan 2008 18:07:25 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JFHLx-0002xt-2j
	for grub-devel@gnu.org; Wed, 16 Jan 2008 18:07:25 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1JFHLl-0007rj-AL; Thu, 17 Jan 2008 00:07:18 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1JFHK5-0007aO-3G; Thu, 17 Jan 2008 00:05:29 +0100
Date: Thu, 17 Jan 2008 00:05:29 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20080116230529.GA28677@thorin>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="bp/iNruPH9dso1Pn"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Jerone Young <jerone@gmail.com>
Subject: nested functions used by multiboot2 loader corrupt stack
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
X-List-Received-Date: Wed, 16 Jan 2008 23:07:26 -0000


--bp/iNruPH9dso1Pn
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit


I got pretty confused at this one.  Maybe someone can sort this out.  I'm
afraid I can't :-(

It seems that at some point when loading multiboot2 images, our stack is
corrupted for no apparent reason and one of the hooks in our nested function
calls ends up jumping to the wrong place.

This hangs qemu 0.9.0, but qemu 0.9.1 aborts with "triple fault" message.

I added a few printf calls to trace what's going on, and switched to serial
terminal so that the output can be captured.  My debugging patch is attached.
This is the output:

grub_mb2_load_elf: going to call grub_elf32_load using grub_mb2_arch_elf32_hook=0x7ffc72c as hook
grub_elf32_load: going to call grub_elf32_phdr_iterate using grub_elf32_load_segment=0x7dda4 as hook, and _load_hook=0x7ffc72c as hook's hook
grub_elf32_phdr_iterate: going to call hook=0x7dda4 using hook_arg=0x7ffc72c as hook
grub_elf32_load_segment: going to call load_hook=0x7dd9c
qemu: fatal: triple fault
EAX=0004be50 EBX=0004bf30 ECX=0008de66 EDX=0007dd2c
ESI=0004be50 EDI=0007dd9c EBP=0007dd3c ESP=0007dd10
EIP=0007dda0 EFL=00000002 [-------] CPL=0 II=0 A20=1 SMM=0 HLT=0

This seems to indicate that grub_elf32_phdr_iterate() called its hook, 0x7dda4,
aka grub_elf32_load_segment() with proper hook_arg parameter = 0x7ffc72c, aka
grub_mb2_arch_elf32_hook().

When grub_elf32_load_segment() starts, its hook_arg parameter (now known as
load_hook) has been corrupted and now points at 0x7dd9c.  The other two
parameters in this function are not tainted, only the third one is.

I'm not sure how to proceed from here.  I really miss a debugger in these
cases :-(

Also attaching the sample multiboot2 program I used.  I'm not sure of its
correctness, but nevertheless GRUB shouldn't crash because of incorrect
images; specially not at this point.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)

--bp/iNruPH9dso1Pn
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="debug_multiboot2.diff"

diff -x CVS -ur ../grub2/kern/elf.c ./kern/elf.c
--- ../grub2/kern/elf.c	2007-07-22 01:32:26.000000000 +0200
+++ ./kern/elf.c	2008-01-16 23:43:17.000000000 +0100
@@ -160,6 +160,8 @@
 		    (unsigned long) phdr->p_paddr,
 		    (unsigned long) phdr->p_memsz,
 		    (unsigned long) phdr->p_filesz);
+      grub_printf ("grub_elf32_phdr_iterate: going to call hook=%p using hook_arg=%p as hook\n", hook, hook_arg);
+
       if (hook (elf, phdr, hook_arg))
 	break;
     }
@@ -230,6 +232,7 @@
       return 0;
 
     load_addr = phdr->p_paddr;
+    grub_printf ("grub_elf32_load_segment: going to call load_hook=%p\n", load_hook);
     if (load_hook && load_hook (phdr, &load_addr))
       return 1;
 
@@ -271,6 +274,8 @@
     return 0;
   }
 
+  grub_printf ("grub_elf32_load: going to call grub_elf32_phdr_iterate using grub_elf32_load_segment=%p as hook, and _load_hook=%p as hook's hook\n", grub_elf32_load_segment, _load_hook);
+
   err = grub_elf32_phdr_iterate (_elf, grub_elf32_load_segment, _load_hook);
 
   if (base)
diff -x CVS -ur ../grub2/loader/i386/pc/multiboot2.c ./loader/i386/pc/multiboot2.c
--- ../grub2/loader/i386/pc/multiboot2.c	2007-07-25 02:44:02.000000000 +0200
+++ ./loader/i386/pc/multiboot2.c	2008-01-16 23:48:40.000000000 +0100
@@ -27,7 +27,12 @@
 grub_err_t
 grub_mb2_arch_elf32_hook (Elf32_Phdr *phdr, UNUSED grub_addr_t *addr)
 {
-  Elf32_Addr paddr = phdr->p_paddr;
+  Elf32_Addr paddr;
+
+  grub_printf ("success! we reached grub_mb2_arch_elf32_hook\n");
+  while (1);
+
+  paddr = phdr->p_paddr;
 
   if ((paddr < grub_os_area_addr)
       || (paddr + phdr->p_memsz > grub_os_area_addr + grub_os_area_size))
diff -x CVS -ur ../grub2/loader/multiboot2.c ./loader/multiboot2.c
--- ../grub2/loader/multiboot2.c	2007-07-25 02:44:02.000000000 +0200
+++ ./loader/multiboot2.c	2008-01-16 23:42:17.000000000 +0100
@@ -279,6 +279,7 @@
   if (grub_elf_is_elf32 (elf))
     {
       entry = elf->ehdr.ehdr32.e_entry;
+      grub_printf ("grub_mb2_load_elf: going to call grub_elf32_load using grub_mb2_arch_elf32_hook=%p as hook\n", grub_mb2_arch_elf32_hook);
       err = grub_elf32_load (elf, grub_mb2_arch_elf32_hook, &kern_base,
 			     &kern_size);
     }

--bp/iNruPH9dso1Pn
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="hello.S"

/* Trivial multiboot2 program.  If it works, you'll see a red A in the screen.

   gcc -fno-builtin -nostdinc -m32 -nostdlib -Wl,-N -Wl,-Ttext -Wl,0x100000 -o hello hello.S
*/

	.file	"startup.S"
	.text
	.globl	start, _start

	.long	0xe85250d6
	.long	0
	.long	-0xe85250d6

start:
_start:
	movw $0x4141, 0xb8000
	jmp _start

--bp/iNruPH9dso1Pn--


