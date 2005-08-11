Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E39j2-0004Ld-SQ
	for mharc-grub-devel@gnu.org; Thu, 11 Aug 2005 05:51:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E39ix-0004IZ-Vf
	for grub-devel@gnu.org; Thu, 11 Aug 2005 05:51:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E39iu-0004Gm-Gv
	for grub-devel@gnu.org; Thu, 11 Aug 2005 05:51:42 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E39ir-00044M-P7
	for grub-devel@gnu.org; Thu, 11 Aug 2005 05:51:39 -0400
Received: from [130.104.239.239] (helo=sprbodj.inma.ucl.ac.be)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E39qH-0003CF-CP
	for grub-devel@gnu.org; Thu, 11 Aug 2005 05:59:17 -0400
Received: from [130.104.239.234] (pc-babaorom.inma.ucl.ac.be [130.104.239.234])
	by sprbodj.inma.ucl.ac.be (Postfix) with ESMTP id 7BC6B19C8184
	for <grub-devel@gnu.org>; Thu, 11 Aug 2005 11:44:24 +0200 (CEST)
Message-ID: <42FB1DF1.5030400@inma.ucl.ac.be>
Date: Thu, 11 Aug 2005 11:44:17 +0200
From: Vincent Guffens <guffens@inma.ucl.ac.be>
User-Agent: Mozilla/4.0 (compatible; MSIE 6.0; Windows NT 5.1)
X-Accept-Language: en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
X-ucl-inma-MailScanner-Information: Please contact the ISP for more information
X-ucl-inma-MailScanner: Found to be clean
X-MailScanner-From: guffens@inma.ucl.ac.be
Subject: [PATCH] set correct gcc version in INSTALL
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
X-List-Received-Date: Thu, 11 Aug 2005 09:51:45 -0000

The first reference I could find in the gcc doc about unnamed union was 
in 3.1.1,

http://gcc.gnu.org/onlinedocs/gcc-3.1.1/gcc/Unnamed-Fields.html#Unnamed%20Fields

If someone is however interrested, I have a version of grub (at least 6 
months old) which compiles with 2.95.


diff -ru grub2/ChangeLog grub2-gcc-ver/ChangeLog
--- grub2/ChangeLog     Tue Aug  9 16:39:50 2005
+++ grub2-gcc-ver/ChangeLog     Thu Aug 11 11:31:11 2005
@@ -1,3 +1,6 @@
+2005-08-11  Vincent Guffens <guffens@inma.ucl.ac.be>
+       * INSTALL: needed gcc version is >= 3.1.1 because of unnamed union
+
  2005-08-09  Vesa Jaaskelainen  <chaac@nic.fi>

         * conf/i386-pc.rmk (kernel_img_HEADERS): Added machine/vbe.h.
diff -ru grub2/INSTALL grub2-gcc-ver/INSTALL
--- grub2/INSTALL       Sun Apr  4 15:45:59 2004
+++ grub2-gcc-ver/INSTALL       Thu Aug 11 11:28:46 2005
@@ -11,7 +11,7 @@
  you don't have any of them, please obtain and install them before
  configuring the GRUB.

-* GCC 2.95 or later
+* GCC 3.1.1 or later
  * GNU Make
  * GNU binutils 2.9.1.0.23 or later
  * Other standard GNU/Unix tools



-- 
				Vincent Guffens
				PhD Student UCL/CESAME
				tel:   +32 10 47 80 30
Value your freedom, or you will lose it, teaches history.
"Don't bother us with politics," respond those who don't want to learn.
	      	-- Richard M. Stallman


