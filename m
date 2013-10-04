Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VS0Zi-0001ut-Tr
	for mharc-grub-devel@gnu.org; Fri, 04 Oct 2013 04:17:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49095)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VS0ZY-0001ui-Pb
	for grub-devel@gnu.org; Fri, 04 Oct 2013 04:17:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VS0ZO-0001z5-DF
	for grub-devel@gnu.org; Fri, 04 Oct 2013 04:17:16 -0400
Received: from gate2.combitech.se ([146.75.247.197]:59225
	helo=weald2.air.saab.se) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VS0ZO-0001wv-2i
	for grub-devel@gnu.org; Fri, 04 Oct 2013 04:17:06 -0400
Received: from mailhub1.air.saab.se ([136.163.213.4])
	by weald2.air.saab.se (8.14.4/8.14.4) with ESMTP id r948Go2k002900
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Fri, 4 Oct 2013 10:16:50 +0200
Received: from corpappl741.corp.saab.se ([136.163.101.16])
	by mailhub1.air.saab.se (8.13.8/8.13.8) with ESMTP id r948GW6I018052
	for <grub-devel@gnu.org>; Fri, 4 Oct 2013 10:16:33 +0200
Received: from CORPAPPL747.corp.saab.se ([169.254.4.152]) by
	corpappl741.corp.saab.se ([136.163.101.16]) with mapi id 14.03.0158.001;
	Fri, 4 Oct 2013 10:16:32 +0200
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Minor fubar in at_keyboard.c
Thread-Topic: Minor fubar in at_keyboard.c
Thread-Index: Ac7A2ZdCYQxI9vOIQVmjF7r0Yhz3JA==
Date: Fri, 4 Oct 2013 08:16:32 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F92A59B@corpappl747.corp.saab.se>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: r948GW6I018052
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=2.593, required 5, BAYES_50 0.80,
	PB_NE_FROMS 1.00, RDNS_NONE 0.79)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1381479397.73943@wOR5ysEKUO4lWAnknAEzhA
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald2.air.saab.se [136.163.212.4]);
	Fri, 04 Oct 2013 10:16:50 +0200 (CEST)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 146.75.247.197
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
X-List-Received-Date: Fri, 04 Oct 2013 08:17:25 -0000

With debug disabled by default, someone forgot to fix a minor boo-boo. :)
Don't really care about those dprintf's anyway. You might as well remove th=
em.

Index: grub-core/term/at_keyboard.c

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- grub-core/term/at_keyboard.c        (revision 5473)
+++ grub-core/term/at_keyboard.c        (working copy)
@@ -541,7 +541,7 @@
   if (code =3D=3D -1)
     return GRUB_TERM_NO_KEY;
 #ifdef DEBUG_AT_KEYBOARD
-  grub_dprintf ("atkeyb", "Detected key 0x%x\n", key);
+  grub_dprintf ("atkeyb", "Detected key 0x%x\n", code);
 #endif
   switch (code)
     {
@@ -551,7 +551,7 @@
        keyboard_controller_led (led_status);

 #ifdef DEBUG_AT_KEYBOARD
-       grub_dprintf ("atkeyb", "caps_lock =3D %d\n", !!(at_keyboard_status=
 & KEYBOARD_STATUS_CAPS_LOCK));
+       grub_dprintf ("atkeyb", "caps_lock =3D %d\n", !!(at_keyboard_status=
 & GRUB_KEYBOARD_KEY_CAPS_LOCK));
 #endif
        return GRUB_TERM_NO_KEY;
       case GRUB_KEYBOARD_KEY_NUM_LOCK:
@@ -560,7 +560,7 @@
        keyboard_controller_led (led_status);

 #ifdef DEBUG_AT_KEYBOARD
-       grub_dprintf ("atkeyb", "num_lock =3D %d\n", !!(at_keyboard_status =
& KEYBOARD_STATUS_NUM_LOCK));
+       grub_dprintf ("atkeyb", "num_lock =3D %d\n", !!(at_keyboard_status =
& GRUB_KEYBOARD_KEY_NUM_LOCK));
 #endif
        return GRUB_TERM_NO_KEY;
       case GRUB_KEYBOARD_KEY_SCROLL_LOCK:


