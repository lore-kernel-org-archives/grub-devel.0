Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7Pv9-0001sw-1v
	for mharc-grub-devel@gnu.org; Tue, 14 Sep 2004 22:53:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7Pv6-0001sr-Cd
	for grub-devel@gnu.org; Tue, 14 Sep 2004 22:53:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7Pv5-0001se-Ht
	for grub-devel@gnu.org; Tue, 14 Sep 2004 22:53:19 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7Pv5-0001sb-EE
	for grub-devel@gnu.org; Tue, 14 Sep 2004 22:53:19 -0400
Received: from [207.217.120.253] (helo=audiogram.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C7Poz-00010P-RI
	for grub-devel@gnu.org; Tue, 14 Sep 2004 22:47:02 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by audiogram.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1C7Poy-0008C5-ED
	for grub-devel@gnu.org; Tue, 14 Sep 2004 19:47:00 -0700
Mime-Version: 1.0 (Apple Message framework v619)
Content-Transfer-Encoding: 7bit
Message-Id: <84427FD2-06C1-11D9-9FA6-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 14 Sep 2004 21:47:00 -0500
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79d19957095b1f0eb846e364d67bc3214b350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: [ppc patch] change link order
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
X-List-Received-Date: Wed, 15 Sep 2004 02:53:20 -0000

I forgot this important one: When I objcopy -O binary, I lose little 
details like the ELF entry point. So we really want crt0.o to be linked 
first, so that _start is at offset 0 in the binary.

The below inline patch will likely line-wrap, but it is easy enough to 
apply by hand.

2004-09-14	Hollis Blanchard	<hollis@penguinppc.org>

	* conf/powerpc-ieee1275.rmk (grubof_SOURCES): list crt0.S first

-Hollis

Index: conf/powerpc-ieee1275.rmk
===================================================================
RCS file: /cvsroot/grub/grub2/conf/powerpc-ieee1275.rmk,v
retrieving revision 1.8
diff -u -r1.8 powerpc-ieee1275.rmk
--- conf/powerpc-ieee1275.rmk   11 Sep 2004 11:42:43 -0000      1.8
+++ conf/powerpc-ieee1275.rmk   15 Sep 2004 02:38:47 -0000
@@ -33,8 +33,8 @@
         commands/terminal.c commands/boot.c commands/cmp.c 
commands/cat.c
  grub_emu_LDFLAGS = -lncurses

-grubof_SOURCES = boot/powerpc/ieee1275/cmain.c 
boot/powerpc/ieee1275/ieee1275.c \
-       boot/powerpc/ieee1275/crt0.S kern/main.c kern/device.c \
+grubof_SOURCES = boot/powerpc/ieee1275/crt0.S 
boot/powerpc/ieee1275/cmain.c \
+       boot/powerpc/ieee1275/ieee1275.c kern/main.c kern/device.c \
         kern/disk.c kern/dl.c kern/file.c kern/fs.c kern/err.c 
fs/fshelp.c \
         kern/misc.c kern/mm.c kern/loader.c kern/rescue.c kern/term.c \
         kern/powerpc/ieee1275/init.c term/powerpc/ieee1275/ofconsole.c \



