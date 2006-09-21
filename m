Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GQTFG-00028t-D6
	for mharc-grub-devel@gnu.org; Thu, 21 Sep 2006 14:25:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GQTFE-00028L-7U
	for grub-devel@gnu.org; Thu, 21 Sep 2006 14:25:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GQTFB-00026J-NY
	for grub-devel@gnu.org; Thu, 21 Sep 2006 14:25:55 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GQTFB-00026G-HW
	for grub-devel@gnu.org; Thu, 21 Sep 2006 14:25:53 -0400
Received: from [69.60.117.155] (helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1GQTIk-0006fQ-NU
	for grub-devel@gnu.org; Thu, 21 Sep 2006 14:29:34 -0400
Received: from 138.red-62-57-141.user.auna.net ([62.57.141.138]
	helo=khazad.dyndns.org)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1GQTEv-00062Y-K2
	for grub-devel@gnu.org; Thu, 21 Sep 2006 20:25:38 +0200
Received: from rmh by khazad.dyndns.org with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1GQTEq-000805-Tf
	for grub-devel@gnu.org; Thu, 21 Sep 2006 20:25:32 +0200
Date: Thu, 21 Sep 2006 20:25:32 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20060921182532.GA30720@khazad.dyndns.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="sm4nu43k4a2Rpi4c"
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
User-Agent: Mutt/1.5.13 (2006-08-11)
Subject: [PATCH] Sync grub-emu and grub-mkimage paths with i386 version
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
X-List-Received-Date: Thu, 21 Sep 2006 18:25:56 -0000


--sm4nu43k4a2Rpi4c
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline


2006-09-21  Robert Millan  <rmh@aybabtu.com>

	* conf/powerpc-ieee1275.rmk: Sync grub-emu and grub-mkimage paths with
	i386 version.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended for
spam harvesters.  Writing to it will get you added to my black list.

--sm4nu43k4a2Rpi4c
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="ppc_paths.diff"

2006-09-21  Robert Millan  <rmh@aybabtu.com>

	* conf/powerpc-ieee1275.rmk: Sync grub-emu and grub-mkimage paths with
	i386 version.

Index: conf/powerpc-ieee1275.rmk
===================================================================
RCS file: /sources/grub/grub2/conf/powerpc-ieee1275.rmk,v
retrieving revision 1.58
diff -u -r1.58 powerpc-ieee1275.rmk
--- conf/powerpc-ieee1275.rmk	28 May 2006 23:01:43 -0000	1.58
+++ conf/powerpc-ieee1275.rmk	21 Sep 2006 18:22:59 -0000
@@ -26,9 +26,9 @@
 pkgdata_PROGRAMS = kernel.elf
 
 # Utilities.
-bin_UTILITIES = grub-emu
-sbin_UTILITIES = grub-mkimage
-
+bin_UTILITIES = grub-mkimage
+sbin_UTILITIES = grub-emu 
+ 
 # For grub-mkimage.
 grub_mkimage_SOURCES = util/powerpc/ieee1275/grub-mkimage.c util/misc.c \
         util/resolve.c 

--sm4nu43k4a2Rpi4c--


