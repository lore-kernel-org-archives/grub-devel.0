Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CkEzx-0005OX-E7
	for mharc-grub-devel@gnu.org; Fri, 31 Dec 2004 00:06:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CkEzt-0005Mq-PW
	for grub-devel@gnu.org; Fri, 31 Dec 2004 00:06:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CkEzq-0005JP-Oe
	for grub-devel@gnu.org; Fri, 31 Dec 2004 00:06:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CkEzo-0005HV-NA
	for grub-devel@gnu.org; Fri, 31 Dec 2004 00:06:40 -0500
Received: from [205.152.59.70] (helo=imf22aec.mail.bellsouth.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CkElY-0004l4-3C
	for grub-devel@gnu.org; Thu, 30 Dec 2004 23:51:56 -0500
Received: from steve ([208.60.233.144]) by imf22aec.mail.bellsouth.net
	(InterMail vM.5.01.06.11 201-253-122-130-111-20040605) with ESMTP
	id <20041231045154.UIIM2069.imf22aec.mail.bellsouth.net@steve>
	for <grub-devel@gnu.org>; Thu, 30 Dec 2004 23:51:54 -0500
From: "Steve Croom III" <stevec3@bellsouth.net>
To: <grub-devel@gnu.org>
Date: Thu, 30 Dec 2004 23:51:52 -0500
Message-ID: <000001c4eef4$7322ade0$410a0a0a@steve>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.2627
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2800.1106
Importance: Normal
Subject: GRUB2 Reading floppy but not HD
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
X-List-Received-Date: Fri, 31 Dec 2004 05:06:46 -0000

Hello,

I am having a small problem with GRUB2 reading my HD.
Mr. Gerards ask me to post it here, what we were talking on IRC
Here is the info as to what I have and then what is going on:
12/29/04 CVS GRUB2 checkout..
P5-266 with a 2.5 HD, grub2 on floppy (fd0)   

I built GRUB2 with no errors and loaded it on an floppy w/ all the mod's
After booting off the floppy I get this screen and do the following
commands
And you can see what happens:
------------------------------------------------------------------------
---------------------------------------
                         GNU GRUB  version 1.90

 [ Minimal BASH-like line editing is supported. For the first word, TAB
   lists possible command completions. Anywhere else TAB lists possible
   device/file completions. ]

grub> insmod boot
grub> insmod linux
grub> insmod ls
grub> ls
(fd0) (hd0)
grub> ls /
grub/ vmlinuz initrd-2.4.23.img
grub> ls (fd0)/
grub/ vmlinuz initrd-2.4.23.img
grub>ls (hd0,0)/
alloc magic is broken at 0x97ff0
------------------------------------------------------------------------
--------------------------------------
I put my vmlinuz and initrd on the floppy and I can load from the floppy
with no problems.
But I can not read off the HD... Grub leg has no problems doing this.
Here is the cmd line
/vmlinuz-2.4.23 ro root=LABEL=/ idebus=66

I added this small patch to boot.S so it would look the same as Leg grub
and still
Same results..
--- old-boot.S  2004-12-30 16:41:51.000000000 -0500
+++ boot.S      2004-12-30 17:14:06.000000000 -0500
@@ -108,6 +108,15 @@
 /* general setup */
        cli             /* we're not safe here! */

+        /*
+         * This is a workaround for buggy BIOSes which don't pass boot
+         * drive correctly. If GRUB is installed into a HDD, do
+         * "orb $0x80, %dl", otherwise "orb $0x00, %dl" (i.e. nop).
+         */
+        .byte   0x80, 0xca
+boot_drive_mask:
+        .byte   0x00
+
        /*
         * ljmp to the next instruction because some bogus BIOSes
         * jump to 07C0:0000 instead of 0000:7C00.

I see where the "alloc is broken." message is in mm.c and dealing with 
"get_header_from_pointer(void *ptr, grub_mm_header_t *p,
grub_mm_region_t *r)"
I am trying to look at this to see what is going on...??????????


Thank you
Steve






