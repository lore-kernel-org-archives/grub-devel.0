Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1Bd5Fj-0001cE-Rn
	for mharc-grub-devel@gnu.org; Wed, 23 Jun 2004 06:45:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1Bd5Fi-0001bx-8B
	for grub-devel@gnu.org; Wed, 23 Jun 2004 06:45:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1Bd5Fh-0001bK-9e
	for grub-devel@gnu.org; Wed, 23 Jun 2004 06:45:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1Bd5Fh-0001bA-4d
	for grub-devel@gnu.org; Wed, 23 Jun 2004 06:45:13 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Bd5EA-0001en-2G
	for grub-devel@gnu.org; Wed, 23 Jun 2004 06:43:38 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 7B50B41E1; Wed, 23 Jun 2004 12:43:37 +0200 (CEST)
Date: Wed, 23 Jun 2004 12:43:37 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040623104337.GB6327@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040621180005.GA11079@artax.karlin.mff.cuni.cz>
	<87u0x4c6hq.fsf@marco.marco-g.com>
	<20040622114156.GB21527@artax.karlin.mff.cuni.cz>
	<874qp3wda0.fsf@marco.marco-g.com>
	<20040623081143.GA22132@artax.karlin.mff.cuni.cz>
	<87wu1y644z.wl@pc-jeroen.dekkers.cx>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87wu1y644z.wl@pc-jeroen.dekkers.cx>
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: Re: Copyright crap Was: Re: normal mode chainloader
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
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
X-List-Received-Date: Wed, 23 Jun 2004 10:45:14 -0000

> 
> You should probably change "this gensymlist.sh" to "this file".
> 

Yes I should read what I copy.

This should be correct (If the years match).:

Changelog:
2004-06-23  Tomas Ebenlendr  <ebik@ucw.cz>

	* autogen.sh: Add copyright.
	* conf/i386-pc.rmk: Likewise.
	* conf/powerpc-ieee1275.rmk: Likewise.

diff -rupN -x CVS grub2_x/autogen.sh grub2_work/autogen.sh
--- grub2_x/autogen.sh	2004-06-05 00:20:17.000000000 +0200
+++ grub2_work/autogen.sh	2004-06-23 09:59:03.000000000 +0200
@@ -1,4 +1,15 @@
 #! /bin/sh
+#
+# Copyright (C) 2002  Free Software Foundation, Inc.
+#
+# This autogen.sh is free software; the author
+# gives unlimited permission to copy and/or distribute it,
+# with or without modifications, as long as this notice is preserved.
+#
+# This program is distributed in the hope that it will be useful,
+# but WITHOUT ANY WARRANTY, to the extent permitted by law; without
+# even the implied warranty of MERCHANTABILITY or FITNESS FOR A
+# PARTICULAR PURPOSE.
 
 set -e
 
diff -rupN -x CVS grub2_x/conf/i386-pc.mk grub2_work/conf/i386-pc.mk
--- grub2_x/conf/i386-pc.mk	2004-06-23 09:58:16.000000000 +0200
+++ grub2_work/conf/i386-pc.mk	2004-06-23 09:59:43.000000000 +0200
@@ -1,4 +1,15 @@
 # -*- makefile -*-
+#
+# Copyright (C) 2002,2003,2004  Free Software Foundation, Inc.
+#
+# This makefile is free software; the author
+# gives unlimited permission to copy and/or distribute it,
+# with or without modifications, as long as this notice is preserved.
+#
+# This program is distributed in the hope that it will be useful,
+# but WITHOUT ANY WARRANTY, to the extent permitted by law; without
+# even the implied warranty of MERCHANTABILITY or FITNESS FOR A
+# PARTICULAR PURPOSE.
 
 COMMON_ASFLAGS = -nostdinc -fno-builtin
 COMMON_CFLAGS = -fno-builtin -mrtd -mregparm=3
diff -rupN -x CVS grub2_x/conf/i386-pc.rmk grub2_work/conf/i386-pc.rmk
--- grub2_x/conf/i386-pc.rmk	2004-06-23 09:58:16.000000000 +0200
+++ grub2_work/conf/i386-pc.rmk	2004-06-23 10:00:47.000000000 +0200
@@ -1,4 +1,15 @@
 # -*- makefile -*-
+#
+# Copyright (C) 2002,2003,2004  Free Software Foundation, Inc.
+#
+# This makefile is free software; the author
+# gives unlimited permission to copy and/or distribute it,
+# with or without modifications, as long as this notice is preserved.
+#
+# This program is distributed in the hope that it will be useful,
+# but WITHOUT ANY WARRANTY, to the extent permitted by law; without
+# even the implied warranty of MERCHANTABILITY or FITNESS FOR A
+# PARTICULAR PURPOSE.
 
 COMMON_ASFLAGS = -nostdinc -fno-builtin
 COMMON_CFLAGS = -fno-builtin -mrtd -mregparm=3
diff -rupN -x CVS grub2_x/conf/powerpc-ieee1275.mk grub2_work/conf/powerpc-ieee1275.mk
--- grub2_x/conf/powerpc-ieee1275.mk	2004-06-05 00:20:17.000000000 +0200
+++ grub2_work/conf/powerpc-ieee1275.mk	2004-06-23 10:00:36.000000000 +0200
@@ -1,5 +1,15 @@
-
 # -*- makefile -*-
+#
+# Copyright (C) 2002,2003,2004  Free Software Foundation, Inc.
+#
+# This makefile is free software; the author
+# gives unlimited permission to copy and/or distribute it,
+# with or without modifications, as long as this notice is preserved.
+#
+# This program is distributed in the hope that it will be useful,
+# but WITHOUT ANY WARRANTY, to the extent permitted by law; without
+# even the implied warranty of MERCHANTABILITY or FITNESS FOR A
+# PARTICULAR PURPOSE.
 
 COMMON_ASFLAGS = -nostdinc -fno-builtin -D__ASSEMBLY__
 COMMON_CFLAGS = -fno-builtin -D__ASSEMBLY__
diff -rupN -x CVS grub2_x/conf/powerpc-ieee1275.rmk grub2_work/conf/powerpc-ieee1275.rmk
--- grub2_x/conf/powerpc-ieee1275.rmk	2004-06-05 00:20:17.000000000 +0200
+++ grub2_work/conf/powerpc-ieee1275.rmk	2004-06-23 10:00:07.000000000 +0200
@@ -1,5 +1,15 @@
-
 # -*- makefile -*-
+#
+# Copyright (C) 2002,2003,2004  Free Software Foundation, Inc.
+#
+# This makefile is free software; the author
+# gives unlimited permission to copy and/or distribute it,
+# with or without modifications, as long as this notice is preserved.
+#
+# This program is distributed in the hope that it will be useful,
+# but WITHOUT ANY WARRANTY, to the extent permitted by law; without
+# even the implied warranty of MERCHANTABILITY or FITNESS FOR A
+# PARTICULAR PURPOSE.
 
 COMMON_ASFLAGS = -nostdinc -fno-builtin -D__ASSEMBLY__
 COMMON_CFLAGS = -fno-builtin -D__ASSEMBLY__
-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.47685289542



