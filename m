Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WIjHO-00020l-Qe
	for mharc-grub-devel@gnu.org; Wed, 26 Feb 2014 13:32:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42925)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <linuxram@us.ibm.com>) id 1WIjHF-0001jJ-Si
	for grub-devel@gnu.org; Wed, 26 Feb 2014 13:32:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <linuxram@us.ibm.com>) id 1WIjH8-0001Cv-QM
	for grub-devel@gnu.org; Wed, 26 Feb 2014 13:32:17 -0500
Received: from e35.co.us.ibm.com ([32.97.110.153]:38696)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <linuxram@us.ibm.com>) id 1WIjH8-0001Ce-K7
	for grub-devel@gnu.org; Wed, 26 Feb 2014 13:32:10 -0500
Received: from /spool/local
	by e35.co.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <linuxram@us.ibm.com>;
	Wed, 26 Feb 2014 11:32:10 -0700
Received: from d03dlp03.boulder.ibm.com (9.17.202.179)
	by e35.co.us.ibm.com (192.168.1.135) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Wed, 26 Feb 2014 11:32:07 -0700
Received: from b03cxnp08026.gho.boulder.ibm.com
	(b03cxnp08026.gho.boulder.ibm.com [9.17.130.18])
	by d03dlp03.boulder.ibm.com (Postfix) with ESMTP id 1BCE019D804C
	for <grub-devel@gnu.org>; Wed, 26 Feb 2014 11:32:05 -0700 (MST)
Received: from d03av02.boulder.ibm.com (d03av02.boulder.ibm.com [9.17.195.168])
	by b03cxnp08026.gho.boulder.ibm.com (8.13.8/8.13.8/NCO v10.0) with
	ESMTP id s1QIVeOY11403568
	for <grub-devel@gnu.org>; Wed, 26 Feb 2014 19:31:40 +0100
Received: from d03av02.boulder.ibm.com (localhost [127.0.0.1])
	by d03av02.boulder.ibm.com (8.14.4/8.14.4/NCO v10.0 AVout) with ESMTP
	id s1QIW6Bo017352
	for <grub-devel@gnu.org>; Wed, 26 Feb 2014 11:32:06 -0700
Received: from ram.oc3035372033.ibm.com.com (sig-9-65-83-23.mts.ibm.com
	[9.65.83.23])
	by d03av02.boulder.ibm.com (8.14.4/8.14.4/NCO v10.0 AVin) with ESMTP id
	s1QIVZLb014663; Wed, 26 Feb 2014 11:32:04 -0700
From: Ram Pai <linuxram@us.ibm.com>
To: grub-devel@gnu.org
Subject: [RFC PATCH 12/23] Add powerpc64 ieee1275 trampoline
Date: Wed, 26 Feb 2014 10:31:11 -0800
Message-Id: <1393439482-20341-13-git-send-email-linuxram@us.ibm.com>
X-Mailer: git-send-email 1.7.1
In-Reply-To: <1393439482-20341-1-git-send-email-linuxram@us.ibm.com>
References: <1393439482-20341-1-git-send-email-linuxram@us.ibm.com>
X-TM-AS-MML: disable
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 14022618-6688-0000-0000-000007007EBD
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 32.97.110.153
Cc: tlfalcon@linux.vnet.ibm.com, tbberry@us.ibm.com, anton@au1.ibm.com,
	linuxram@us.ibm.com, tonyb@au1.ibm.com, Anton Blanchard <anton@samba.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 26 Feb 2014 18:32:25 -0000

From: Anton Blanchard <anton@samba.org>

Add a trampoline so a 64bit grub can call a 32 bit OF

Signed-off-by: Ram Pai <linuxram@us.ibm.com>
From: Anton Blanchard <anton@samba.org>
---
 grub-core/Makefile.core.def              |   2 +
 grub-core/kern/powerpc/ieee1275/entry.S  | 150 +++++++++++++++++++++++++++++++
 include/grub/powerpc/ieee1275/ieee1275.h |   6 ++
 3 files changed, 158 insertions(+)
 create mode 100644 grub-core/kern/powerpc/ieee1275/entry.S

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index c6e70bb..0c80fe4 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -256,9 +256,11 @@ kernel = {
 
   powerpc_ieee1275 = kern/powerpc/cache.S;
   powerpc_ieee1275 = kern/powerpc/dl.c;
+  powerpc_ieee1275 = kern/powerpc/ieee1275/entry.S;
 
   powerpc64le_ieee1275 = kern/powerpc/cache.S;
   powerpc64le_ieee1275 = kern/powerpc/dl.c;
+  powerpc64le_ieee1275 = kern/powerpc/ieee1275/entry.S;
 
   sparc64_ieee1275 = kern/sparc64/cache.S;
   sparc64_ieee1275 = kern/sparc64/dl.c;
diff --git a/grub-core/kern/powerpc/ieee1275/entry.S b/grub-core/kern/powerpc/ieee1275/entry.S
new file mode 100644
index 0000000..5d58149
--- /dev/null
+++ b/grub-core/kern/powerpc/ieee1275/entry.S
@@ -0,0 +1,150 @@
+/* entry.S - open firmware call entry and return  */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2004,2007,2010,2014  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
+#include <ppc-asm.h>
+
+#define STACK_FRAME_SIZE	(48 + 64 + 16 + 144)
+#define MSR_OFFSET		(48 + 64)
+#define R13_OFFSET		(MSR_OFFSET + 8)
+#define NVREG_OFFSET(i)		(STACK_FRAME_SIZE - (32-(i))*8)
+#define SAVE_NVGPR(A)	std	(A),NVREG_OFFSET(A)(r1)
+#define REST_NVGPR(A)	ld	(A),NVREG_OFFSET(A)(r1)
+#define SPRN_SRR0	0x01A
+#define SPRN_SRR1	0x01B
+#define r1	sp
+
+
+#if defined(_CALL_ELF) && _CALL_ELF == 1  /* BIG ENDIAN */
+#define TOC_OFFSET		40
+#define r2	toc
+#endif
+
+/*
+ * OF runs in 32 bit mode so it clobbers the high 32 bits of all registers
+ * it saves. We save and restore all the non volatile registers to avoid
+ * this issue.
+ *
+ * unsigned int ieee1275_call_entry_fn(void *args, unsigned long entry);
+ */
+FUNC_START(ieee1275_call_entry_fn)
+	mflr	r0
+	std	r0,16(r1)
+	stdu	r1,-STACK_FRAME_SIZE(r1)
+
+#if defined(_CALL_ELF) && _CALL_ELF == 1  /* BIG ENDIAN */
+	std	r2,TOC_OFFSET(r1)
+#endif
+	std	r13,R13_OFFSET(r1)
+
+	SAVE_NVGPR(r14)
+	SAVE_NVGPR(r15)
+	SAVE_NVGPR(r16)
+	SAVE_NVGPR(r17)
+	SAVE_NVGPR(r18)
+	SAVE_NVGPR(r19)
+	SAVE_NVGPR(r20)
+	SAVE_NVGPR(r21)
+	SAVE_NVGPR(r22)
+	SAVE_NVGPR(r23)
+	SAVE_NVGPR(r24)
+	SAVE_NVGPR(r25)
+	SAVE_NVGPR(r26)
+	SAVE_NVGPR(r27)
+	SAVE_NVGPR(r28)
+	SAVE_NVGPR(r29)
+	SAVE_NVGPR(r30)
+	SAVE_NVGPR(r31)
+
+	mfmsr	r31
+	std	r31, MSR_OFFSET(r1)
+
+	/* Clear 64bit mode */
+	rldicl r31,r31,0,1
+
+#if defined(_CALL_ELF) && _CALL_ELF == 2  /* LITTLE ENDIAN */
+	/* Clear LE mode */
+	rldicr r31,r31,0,62
+#endif
+
+	mtspr	SPRN_SRR0,r4
+	mtspr	SPRN_SRR1,r31
+
+	/* Point the LR at our return code */
+	bl	1f
+1:	mflr	r30
+	addi	r30,r30,(2f - 1b)
+	mtlr	r30
+
+	/* Call OF */
+	rfid
+
+#if defined(_CALL_ELF) && _CALL_ELF == 2  /* LITTLE ENDIAN */
+2:     .long 0x05009f42        /* bcl     20,31,$+4 */
+       .long 0xa602487d        /* mflr    r10 */
+       .long 0x1c004a39        /* addi    r10,r10,28 */
+       .long 0xa6035a7d        /* mtsrr0  r10 */
+       .long 0xa600407d        /* mfmsr   r10 */
+       .long 0x01004a69        /* xori    r10,r10,1 */
+       .long 0xa6035b7d        /* mtsrr1  r10 */
+       .long 0x2400004c        /* rfid */
+#endif
+
+	/* Clear the top 32 bits of r1, just in case */
+2:	rldicl	r1,r1,0,32
+
+	/* Reset our MSR */
+	ld	r31,MSR_OFFSET(r1)
+	mtspr	SPRN_SRR1,r31
+
+	bl	3f
+3:	mflr	r30
+	addi	r30,r30,(4f - 3b)
+	mtspr	SPRN_SRR0,r30
+
+	rfid
+
+#if defined(_CALL_ELF) && _CALL_ELF == 1  /* BIG ENDIAN */
+4:	ld	r2,TOC_OFFSET(r1)
+#endif
+4:	ld	r13,R13_OFFSET(r1)
+
+	REST_NVGPR(r14)
+	REST_NVGPR(r15)
+	REST_NVGPR(r16)
+	REST_NVGPR(r17)
+	REST_NVGPR(r18)
+	REST_NVGPR(r19)
+	REST_NVGPR(r20)
+	REST_NVGPR(r21)
+	REST_NVGPR(r22)
+	REST_NVGPR(r23)
+	REST_NVGPR(r24)
+	REST_NVGPR(r25)
+	REST_NVGPR(r26)
+	REST_NVGPR(r27)
+	REST_NVGPR(r28)
+	REST_NVGPR(r29)
+	REST_NVGPR(r30)
+	REST_NVGPR(r31)
+
+	addi	r1,r1,STACK_FRAME_SIZE
+	ld	r0,16(r1)
+	mtlr	r0
+	blr
+FUNC_END(ieee1275_call_entry_fn)
diff --git a/include/grub/powerpc/ieee1275/ieee1275.h b/include/grub/powerpc/ieee1275/ieee1275.h
index 3c7683f..14bdc43 100644
--- a/include/grub/powerpc/ieee1275/ieee1275.h
+++ b/include/grub/powerpc/ieee1275/ieee1275.h
@@ -25,4 +25,10 @@
 #define GRUB_IEEE1275_CELL_SIZEOF 4
 typedef grub_uint32_t grub_ieee1275_cell_t;
 
+#ifdef __powerpc64__
+int EXPORT_FUNC(ieee1275_call_entry_fn)(void *args, void *entry);
+#define	IEEE1275_CALL_ENTRY_FN(args)	\
+		ieee1275_call_entry_fn((args), grub_ieee1275_entry_fn)
+#endif
+
 #endif /* ! GRUB_IEEE1275_MACHINE_HEADER */
-- 
1.8.5.3


