Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KGyAY-0006eD-I5
	for mharc-grub-devel@gnu.org; Thu, 10 Jul 2008 11:34:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KGyAW-0006b2-Al
	for grub-devel@gnu.org; Thu, 10 Jul 2008 11:34:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KGyAU-0006Xa-CU
	for grub-devel@gnu.org; Thu, 10 Jul 2008 11:34:51 -0400
Received: from [199.232.76.173] (port=49074 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KGyAU-0006XP-1Z
	for grub-devel@gnu.org; Thu, 10 Jul 2008 11:34:50 -0400
Received: from mta21.charter.net ([216.33.127.81]:37381)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1KGyAT-0002Gr-Sc
	for grub-devel@gnu.org; Thu, 10 Jul 2008 11:34:50 -0400
Received: from aarprv06.charter.net ([10.20.200.76]) by mta21.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080710153446.MGNX26743.mta21.charter.net@aarprv06.charter.net>
	for <grub-devel@gnu.org>; Thu, 10 Jul 2008 11:34:46 -0400
Received: from [192.168.0.104] (really [71.10.234.12])
	by aarprv06.charter.net with ESMTP
	id <20080710153445.KBZD3194.aarprv06.charter.net@[192.168.0.104]>
	for <grub-devel@gnu.org>; Thu, 10 Jul 2008 11:34:45 -0400
Message-ID: <48762C0A.9060201@isaac.cedarswampstudios.org>
Date: Thu, 10 Jul 2008 11:34:34 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="------------090608030603080502020409"
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: [PATCH] GRUB Loading message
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
X-List-Received-Date: Thu, 10 Jul 2008 15:34:52 -0000

This is a multi-part message in MIME format.
--------------090608030603080502020409
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

As per the "GRUB Loading kernel" discussion (interpreting silence as 
"send a patch").  I guess I need to write a ChangeLog entry, is there 
anything telling me how to do that?  I looked at other examples on this 
list and wasn't sure how to apply them here.  Is there anything else I'm 
missing?  I forgot to test that it does anything more than compile, is 
there some way to test in an emulator (documented somewhere?  Maybe 
QEMU, parted etc. work with a file as a whole set of partitions?)

-Isaac

--------------090608030603080502020409
Content-Type: text/plain;
 name="loading_message"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="loading_message"

Index: grub2patching/boot/i386/pc/diskboot.S
===================================================================
--- grub2patching.orig/boot/i386/pc/diskboot.S	2008-07-10 11:16:18.000000000 -0400
+++ grub2patching/boot/i386/pc/diskboot.S	2008-07-10 11:17:23.000000000 -0400
@@ -326,7 +326,7 @@
 /* go here when you need to stop the machine hard after an error condition */
 stop:	jmp	stop
 
-notification_string:	.string "Loading kernel"
+notification_string:	.string "Loading"
 
 notification_step:	.string "."
 notification_done:	.string "\r\n"

--------------090608030603080502020409--


