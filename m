Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D0M59-0007BJ-22
	for mharc-grub-devel@gnu.org; Sun, 13 Feb 2005 10:54:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D0M4v-00078T-Am
	for grub-devel@gnu.org; Sun, 13 Feb 2005 10:54:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D0M4g-00073u-4V
	for grub-devel@gnu.org; Sun, 13 Feb 2005 10:54:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D0M4f-00070T-0G
	for grub-devel@gnu.org; Sun, 13 Feb 2005 10:54:17 -0500
Received: from [207.217.121.249] (helo=pop-a065d05.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D0Lhz-0005qb-4a
	for grub-devel@gnu.org; Sun, 13 Feb 2005 10:30:51 -0500
Received: from user-0vvde2g.cable.mindspring.com ([63.246.184.80] helo=miracle)
	by pop-a065d05.pas.sa.earthlink.net with esmtp (Exim 3.33 #1)
	id 1D0Lhy-0005wd-00
	for grub-devel@gnu.org; Sun, 13 Feb 2005 07:30:50 -0800
Received: from hollis by miracle with local (Exim 3.36 #1 (Debian))
	id 1D0LJK-00012e-00
	for <grub-devel@gnu.org>; Sun, 13 Feb 2005 09:05:22 -0600
Date: Sun, 13 Feb 2005 09:05:20 -0600
To: grub-devel@gnu.org
Message-ID: <20050213150520.GA4004@miracle>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.6+20040907i
From: Hollis Blanchard <hollis@penguinppc.org>
Subject: [patch] ls on PPC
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
X-List-Received-Date: Sun, 13 Feb 2005 15:54:41 -0000

Turns out the `ls' module was omitted from PPC's module list. Once I
added it, I found it needs one more libgcc export.

-Hollis

2005-02-13  Hollis Blanchard  <hollis@penguinppc.org>

	* conf/powerpc-ieee1275.rmk (pkgdata_MODULES): Add ls.mod.
	* include/grub/powerpc/libgcc.h (__mulsf3): Add prototype.

Index: conf/powerpc-ieee1275.rmk
===================================================================
RCS file: /cvsroot/grub/grub2/conf/powerpc-ieee1275.rmk,v
retrieving revision 1.23
diff -u -p -r1.23 powerpc-ieee1275.rmk
--- conf/powerpc-ieee1275.rmk	31 Jan 2005 21:40:25 -0000	1.23
+++ conf/powerpc-ieee1275.rmk	13 Feb 2005 15:26:56 -0000
@@ -63,7 +63,7 @@ genmoddep_SOURCES = util/genmoddep.c
 
 # Modules.
 pkgdata_MODULES = _linux.mod linux.mod fat.mod ufs.mod ext2.mod minix.mod \
-	hfs.mod jfs.mod normal.mod hello.mod font.mod \
+	hfs.mod jfs.mod normal.mod hello.mod font.mod ls.mod \
 	boot.mod cmp.mod cat.mod terminal.mod fshelp.mod amiga.mod apple.mod \
 	pc.mod suspend.mod loopback.mod help.mod reboot.mod halt.mod
 
Index: include/grub/powerpc/libgcc.h
===================================================================
RCS file: /cvsroot/grub/grub2/include/grub/powerpc/libgcc.h,v
retrieving revision 1.1
diff -u -p -r1.1 libgcc.h
--- include/grub/powerpc/libgcc.h	27 Dec 2004 13:46:20 -0000	1.1
+++ include/grub/powerpc/libgcc.h	13 Feb 2005 15:26:56 -0000
@@ -30,6 +30,7 @@ void EXPORT_FUNC (__lshrdi3) (void);
 void EXPORT_FUNC (__make_dp) (void);
 void EXPORT_FUNC (__make_fp) (void);
 void EXPORT_FUNC (__muldf3) (void);
+void EXPORT_FUNC (__mulsf3) (void);
 void EXPORT_FUNC (__pack_d) (void);
 void EXPORT_FUNC (__pack_f) (void);
 void EXPORT_FUNC (__subdf3) (void);


