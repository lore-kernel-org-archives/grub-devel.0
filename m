Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C1ZYr-00080E-AH
	for mharc-grub-devel@gnu.org; Sun, 29 Aug 2004 19:58:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C1ZYp-0007yS-CC
	for grub-devel@gnu.org; Sun, 29 Aug 2004 19:58:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C1ZYo-0007y3-RG
	for grub-devel@gnu.org; Sun, 29 Aug 2004 19:58:11 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C1ZYo-0007xu-O3
	for grub-devel@gnu.org; Sun, 29 Aug 2004 19:58:10 -0400
Received: from [207.217.120.133] (helo=asmtp-a063f31.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C1ZTm-00039d-Pi
	for grub-devel@gnu.org; Sun, 29 Aug 2004 19:52:59 -0400
Received: from user-0vvde38.cable.mindspring.com ([63.246.184.104]
	helo=[192.168.0.6])
	by asmtp-a063f31.pas.sa.earthlink.net with asmtp (Exim 4.34)
	id 1C1ZTm-0007dP-52; Sun, 29 Aug 2004 16:52:58 -0700
Mime-Version: 1.0 (Apple Message framework v619)
To: grub-devel@gnu.org
Message-Id: <842B9E25-FA16-11D8-A0F6-000A95A0560C@penguinppc.org>
Content-Type: multipart/mixed; boundary=Apple-Mail-6--447754827
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 29 Aug 2004 18:52:42 -0500
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec798079c8a7e811e52d51fb8a2819e62a58350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.104
Cc: 
Subject: patch for PPC Old World Macintosh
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
X-List-Received-Date: Sun, 29 Aug 2004 23:58:11 -0000


--Apple-Mail-6--447754827
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed

Seeing that Marco did the hard work of porting grub2 to New World Power 
Mac, I though I'd try to support Old World (i.e. Macs with sucky Open 
Firmware).

'quik' is the OF-based Old World bootloader for Linux. Unfortunately a 
stage1 is needed due to firmware limitations, so I am using a slightly 
modified quik stage1 (it now "claims" the memory it uses). I have also 
slightly modified quik installer (which installs the stage1 to disk) so 
that it sets the stage2 base to be 2M, grubof's link address. Long-term 
it may be worthwhile to copy quik's stage1 into grub2's source tree, 
but the quik *installer* is appalling code and probably warrants a 
from-scratch rewrite (maybe NetBSD's installboot(8) meets our needs).

This patch adds basic support for Old World, enough to get to the 
rescue or normal prompt. Most of the problems were related to the 
memory layout. I have not yet fixed loading from disk; it shouldn't be 
hard but I thought I should submit what I have working now.

This patch uses the "/memory/available" property to find memory. Works 
for me, but it is not very conservative. I have it on good authority 
that Old World firmware defaults to 4M-5M, so I think this is ok 
until/unless we find a machine that doesn't work...

ALIGN_UP doesn't need to be in mm.h, but it seemed as good as any place 
to put it.

-Hollis

2004-08-29	Hollis Blanchard	<hollis@penguinppc.org>
	* boot/powerpc/ieee1275/cmain.c: check for quik stage1. If present, 
use r3 rather
	than r5 as the Open Firmware entry point; claim grub's BSS range since 
quik
	stage1 doesn't; claim OF's memory range for it (since it doesn't);
	* boot/powerpc/ieee1275/crt0.S: zero BSS here since it is required on 
Old World pmac.
	If it isn't required, it can't hurt anyways.
	Pass r3-r5 through unchanged to let cmain() detect quik.
	* include/grub/mm.h: add ALIGN_UP macro.
	* kern/powerpc/ieee1275/init.c: add a "trap" to abort() so we drop 
back to Open
	Firmware.
	Claim and use all memory that's listed as available in the 
/memory/available property.


--Apple-Mail-6--447754827
Content-Transfer-Encoding: 7bit
Content-Type: application/octet-stream; x-unix-mode=0644;
	name="grub-oldworld-mem.diff"
Content-Disposition: attachment;
	filename=grub-oldworld-mem.diff

Index: boot/powerpc/ieee1275/cmain.c
===================================================================
RCS file: /cvsroot/grub/grub2/boot/powerpc/ieee1275/cmain.c,v
retrieving revision 1.2
diff -u -r1.2 cmain.c
--- boot/powerpc/ieee1275/cmain.c	4 Apr 2004 13:45:59 -0000	1.2
+++ boot/powerpc/ieee1275/cmain.c	29 Aug 2004 23:02:07 -0000
@@ -23,6 +23,7 @@
 
 #include "grub/machine/ieee1275.h"
 #include "grub/kernel.h"
+#include "grub/mm.h"
 
 struct module_info
 {
@@ -48,14 +49,34 @@
 /* Setup the argument vector and pass control over to the main
    function.  */
 void
-cmain (uint32_t firmware_entry)
+cmain (uint32_t r3, uint32_t r4 __attribute__((unused)), uint32_t r5)
 {
   char **argv, args[256];
   grub_ieee1275_phandle_t chosen;
   int argc = 0, actual;
   long batl, batu;
 
-  grub_ieee1275_entry_fn = (intptr_t (*)(void *)) firmware_entry;
+  if (r5 == 0xdeadbeef) {
+    /* entered from quik stage1 */
+    uint32_t result;
+    uint32_t aligned_bss;
+    extern char __bss_start;
+    extern char _end;
+
+    grub_ieee1275_entry_fn = (intptr_t (*)(void *)) r3;
+
+    /* Old World Open Firmware may use 4M-5M without claiming it */
+    grub_ieee1275_claim((void *) 0x00400000, 0x00100000, 0, (void *) &result);
+
+    /* we need to claim our own BSS. stage1 claimed the first partial BSS
+     * KB, so round up. */
+    aligned_bss = ALIGN_UP(&__bss_start, LOG_KB);
+    grub_ieee1275_claim((void *) aligned_bss, (grub_size_t) &_end - aligned_bss,
+    			0, (void *) &result);
+  } else {
+    /* assume we were entered from Open Firmware */
+    grub_ieee1275_entry_fn = (intptr_t (*)(void *)) r5;
+  }
 
   /* Initialize BAT registers to unmapped to not generate overlapping
      mappings below.  */
Index: boot/powerpc/ieee1275/crt0.S
===================================================================
RCS file: /cvsroot/grub/grub2/boot/powerpc/ieee1275/crt0.S,v
retrieving revision 1.2
diff -u -r1.2 crt0.S
--- boot/powerpc/ieee1275/crt0.S	4 Apr 2004 13:45:59 -0000	1.2
+++ boot/powerpc/ieee1275/crt0.S	29 Aug 2004 23:02:07 -0000
@@ -32,7 +32,10 @@
 	.long   0xffffffff      /* virt-base */
 	.long   0xffffffff      /* virt-size */
 	.long   0x00030000      /* load-base */
-	
+
+.extern __bss_start
+.extern _end
+
 	.text
 	.align	2
 	.globl	_start
@@ -43,9 +46,18 @@
 
 	li      2, 0
 	li      13, 0
-	
 
-	mr	3, 5	
+	/* We *must* zero BSS coming from quik stage1. In other cases, why
+	 * not? */
+	lis	6, __bss_start@h
+	ori	6, 6, __bss_start@l - 4
+	lis	7, _end@h
+	ori	7, 7, _end@l
+	subf	7, 6, 7
+	mtctr	7
+2:	stwu	2, 4(6) /* we know r2 is already 0 from above */
+	bdnz	2b
+
 	bl	cmain
 1:	b	1b
 
Index: include/grub/mm.h
===================================================================
RCS file: /cvsroot/grub/grub2/include/grub/mm.h,v
retrieving revision 1.3
diff -u -r1.3 mm.h
--- include/grub/mm.h	4 Apr 2004 13:46:00 -0000	1.3
+++ include/grub/mm.h	29 Aug 2004 23:02:08 -0000
@@ -36,4 +36,7 @@
 void grub_mm_dump (unsigned lineno);
 #endif
 
+#define LOG_KB 10
+#define ALIGN_UP(addr, align) ((((unsigned long)(addr - 1) >> align) + 1) << align)
+
 #endif /* ! GRUB_MM_H */
Index: kern/powerpc/ieee1275/init.c
===================================================================
RCS file: /cvsroot/grub/grub2/kern/powerpc/ieee1275/init.c,v
retrieving revision 1.4
diff -u -r1.4 init.c
--- kern/powerpc/ieee1275/init.c	27 Jul 2004 17:47:37 -0000	1.4
+++ kern/powerpc/ieee1275/init.c	29 Aug 2004 23:02:09 -0000
@@ -40,19 +40,41 @@
 void
 abort (void)
 {
+  asm ("trap"); /* trap to Open Firmware */
   for (;;);
 }
 
 void
-grub_machine_init (void)
+grub_arch_mem_init (void)
 {
+  char data[64];
+  grub_ieee1275_phandle_t memory;
+  grub_size_t actual;
+  struct grub_ieee1275_mem_region *range;
   void *mem;
 
-  if (grub_ieee1275_claim ((void *) 0x300000, 0x150000, 0, &mem) == -1)
-    abort (); /* Damn, we are in trouble!  */
-  
-  /* The memory allocations were copied from yaboot.  */
-  grub_mm_init_region ((void *) 0x300000, 0x150000);
+  if (grub_ieee1275_finddevice ("/memory", &memory))
+    abort();
+
+  if (grub_ieee1275_get_property (memory, "available", data, sizeof data,
+			     &actual))
+    abort();
+
+  /* claim and use all regions listed in /memory/available */
+
+  for (range = (struct grub_ieee1275_mem_region *)data;
+      range < (struct grub_ieee1275_mem_region *)(data + actual);
+      range++) {
+    if (grub_ieee1275_claim ((void *) range->start, range->size, 0, &mem) == -1)
+	  abort();
+    grub_mm_init_region ((void *) range->start, range->size);
+  }
+}
+
+void
+grub_machine_init (void)
+{
+  grub_arch_mem_init ();
 
   /* XXX: Loadable modules are not supported.  */
   grub_env_set ("prefix", "");

--Apple-Mail-6--447754827--



