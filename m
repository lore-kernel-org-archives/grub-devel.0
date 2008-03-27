Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jeljm-0004t0-Q0
	for mharc-grub-devel@gnu.org; Thu, 27 Mar 2008 02:37:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jeljk-0004ss-It
	for grub-devel@gnu.org; Thu, 27 Mar 2008 02:37:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jelji-0004sf-3x
	for grub-devel@gnu.org; Thu, 27 Mar 2008 02:37:19 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jeljh-0004sc-UV
	for grub-devel@gnu.org; Thu, 27 Mar 2008 02:37:17 -0400
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1Jeljh-0001Ea-AG
	for grub-devel@gnu.org; Thu, 27 Mar 2008 02:37:17 -0400
Received: from c60.cesmail.net ([216.154.195.49])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <proski@gnu.org>) id 1Jeljg-0007Zu-QM
	for grub-devel@gnu.org; Thu, 27 Mar 2008 02:37:17 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 27 Mar 2008 02:37:15 -0400
Received: from pool-96-227-100-231.phlapa.east.verizon.net
	(pool-96-227-100-231.phlapa.east.verizon.net [96.227.100.231]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Thu, 27 Mar 2008
	02:37:15 -0400
Message-ID: <20080327023715.kzdy15h4pwkg4ggw@webmail.spamcop.net>
Date: Thu, 27 Mar 2008 02:37:15 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <20080326220948.xw0fmregqocog0s0@webmail.spamcop.net>
In-Reply-To: <20080326220948.xw0fmregqocog0s0@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: [RFC PATCH] Re: Native CD test results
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
X-List-Received-Date: Thu, 27 Mar 2008 06:37:20 -0000

Quoting Pavel Roskin <proski@gnu.org>:

> One rather old system with a Syntax SV266A motherboard and
> 800 MHz AMD Duron would hang while showing "Welcome to GRUB!"  That
> system is also unique for having 3 IDE CD drives (2 CD-RWs and one
> DVD+-RW), and GRUB would hang regardless of which drive the CD is in.

I could reproduce it on another machine with AWARD BIOS, AMD Athlon =20
CPU running at 1.1GHz and just one DVD+-RW drive.  It turns out the =20
BIOS doesn't like that we represent the scratch address as =20
0x6000:0x8000, but it works with 0x6800:0x0000.

Even though int 13 returns in the original code (I can see it by =20
modifying video memory from the real mode), something get corrupted, =20
and GRUB fails to return to the protected mode.

I have a working fix, but I still need to test it on the original =20
system.  I see that a lot of code in kern/i386/pc/startup.S minimizes =20
the segment address, but some code minimizes the offset.  I don't feel =20
good about unifying it across the board.  Ad-hoc approach to BIOS bugs =20
should work better.

By the way, I prefer 32-bit operations in 32-bit code.  They should =20
produce tighter code without prefixes.  Again, I'm not going to fix =20
others' code (just to avoid breakage), but the new code should try to =20
avoid non-native register width.

ChangeLog:

         * kern/i386/pc/startup.S
         (grub_biosdisk_get_diskinfo_int13_extensions): When converting
         the data block address to the real mode, keep the offset to the
         minimum.  This works around a bug in AWARD BIOS affecting CD
         detection.

diff --git a/kern/i386/pc/startup.S b/kern/i386/pc/startup.S
index 35b19fd..635630d 100644
--- a/kern/i386/pc/startup.S
+++ b/kern/i386/pc/startup.S
@@ -806,7 +806,7 @@ FUNCTION(grub_biosdisk_get_diskinfo_int13_extensions)

  =09/* compute the address of drive parameters */
  =09movw=09%dx, %si
-=09xorw=09%dx, %dx
+=09andl=09$0xf, %esi
  =09shrl=09$4, %edx
  =09movw=09%dx, %bx=09/* save the segment into %bx */
  =09/* drive */

--=20
Regards,
Pavel Roskin


