Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CEG8N-0000BP-6B
	for mharc-grub-devel@gnu.org; Sun, 03 Oct 2004 19:51:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CEG8M-0000BH-Da
	for grub-devel@gnu.org; Sun, 03 Oct 2004 19:51:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CEG8M-0000B5-02
	for grub-devel@gnu.org; Sun, 03 Oct 2004 19:51:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CEG8L-0000B2-U1
	for grub-devel@gnu.org; Sun, 03 Oct 2004 19:51:17 -0400
Received: from [207.217.120.12] (helo=harrier.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CEG1Z-00068Y-W3
	for grub-devel@gnu.org; Sun, 03 Oct 2004 19:44:18 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[192.168.0.2])
	by harrier.mail.pas.earthlink.net with esmtp (Exim 3.33 #1)
	id 1CEG1Z-00072r-00
	for grub-devel@gnu.org; Sun, 03 Oct 2004 16:44:17 -0700
Date: Sun, 3 Oct 2004 18:46:33 -0500 (CDT)
From: Hollis Blanchard <hollis@penguinppc.org>
X-X-Sender: hollis@localhost.localdomain
To: grub-devel@gnu.org
Message-ID: <Pine.LNX.4.44.0410031833410.1068-100000@localhost.localdomain>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
Subject: [ppc patch] soft-float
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
X-List-Received-Date: Sun, 03 Oct 2004 23:51:18 -0000

This patch allows the Total Impact briQ
(http://www.totalimpact.com/products/the_briq/the_briq.html) to boot GRUB.  
The briQ's firmware does not set MSR:FP; however, floating point registers
are used as per the PPC SVR4 ABI to pass variable argument lists. This
results in a fatal exception.

Our options are either to enable MSR:FP ourselves or to disable this 
behavior. Either is easy enough, but since there is no real reason to use 
FP in GRUB I chose to disable it.

I also noticed that __ASSEMBLY__ was being defined in CFLAGS, which is 
incorrect.

2004-10-03	Hollis Blanchard	<hollis@penguinppc.org>

	* conf/powerpc-ieee1275.mk (COMMON_CFLAGS): remove -D__ASSEMBLY__.
	Add -msoft-float.
	* conf/powerpc-ieee1275.rmk (COMMON_CFLAGS): remove
	-D__ASSEMBLY__.
	Add -msoft-float.

Index: conf/powerpc-ieee1275.mk
===================================================================
RCS file: /cvsroot/grub/grub2/conf/powerpc-ieee1275.mk,v
retrieving revision 1.9
diff -u -r1.9 powerpc-ieee1275.mk
--- conf/powerpc-ieee1275.mk	14 Sep 2004 21:21:12 -0000	1.9
+++ conf/powerpc-ieee1275.mk	3 Oct 2004 23:31:01 -0000
@@ -2,7 +2,7 @@
 # -*- makefile -*-
 
 COMMON_ASFLAGS = -nostdinc -fno-builtin -D__ASSEMBLY__
-COMMON_CFLAGS = -fno-builtin -D__ASSEMBLY__
+COMMON_CFLAGS = -fno-builtin -msoft-float
 
 # Images.
 
Index: conf/powerpc-ieee1275.rmk
===================================================================
RCS file: /cvsroot/grub/grub2/conf/powerpc-ieee1275.rmk,v
retrieving revision 1.10
diff -u -r1.10 powerpc-ieee1275.rmk
--- conf/powerpc-ieee1275.rmk	22 Sep 2004 18:26:16 -0000	1.10
+++ conf/powerpc-ieee1275.rmk	3 Oct 2004 23:31:01 -0000
@@ -2,7 +2,7 @@
 # -*- makefile -*-
 
 COMMON_ASFLAGS = -nostdinc -fno-builtin -D__ASSEMBLY__
-COMMON_CFLAGS = -fno-builtin -D__ASSEMBLY__
+COMMON_CFLAGS = -fno-builtin -msoft-float
 
 # Images.
 



