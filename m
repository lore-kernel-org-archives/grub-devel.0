Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C72tM-0008CT-Iq
	for mharc-grub-devel@gnu.org; Mon, 13 Sep 2004 22:18:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C72tL-0008CN-4t
	for grub-devel@gnu.org; Mon, 13 Sep 2004 22:17:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C72tK-0008CB-Ez
	for grub-devel@gnu.org; Mon, 13 Sep 2004 22:17:58 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C72tK-0008C8-Be
	for grub-devel@gnu.org; Mon, 13 Sep 2004 22:17:58 -0400
Received: from [207.217.120.253] (helo=audiogram.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C72nW-0006VC-Oh
	for grub-devel@gnu.org; Mon, 13 Sep 2004 22:11:58 -0400
Received: from bi01p1.co.us.ibm.com ([32.97.110.142] helo=[10.0.0.2])
	by audiogram.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1C72nW-0007sc-64
	for grub-devel@gnu.org; Mon, 13 Sep 2004 19:11:58 -0700
Mime-Version: 1.0 (Apple Message framework v619)
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-Id: <7415032A-05F3-11D9-8F77-000A95A0560C@penguinppc.org>
Content-Type: multipart/mixed; boundary=Apple-Mail-30-856599748
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 13 Sep 2004 21:11:56 -0500
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec793d14495631c692890a3f79e33982956c350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 32.97.110.142
Subject: [ppc patch] trap on abort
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
X-List-Received-Date: Tue, 14 Sep 2004 02:17:59 -0000


--Apple-Mail-30-856599748
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed

for (;;) is really only useful if one has a hardware debugger, which I 
do not. By executing a "trap" instruction, Open Firmware's exception 
handler is called and we have some limited debug ability, which is 
better than what we get from an infinite loop.

Similarly I think grub_stop() should call grub_ieee1275_exit(), but I 
omit that for now because we should also free up all the memory we've 
claimed first, and I don't have code for that yet.

2004-09-13	Hollis Blanchard	<hollis@penguinppc.org>

	* kern/powerpc/ieee1275/init.c (abort): trap into Open Firmware

-Hollis

--Apple-Mail-30-856599748
Content-Transfer-Encoding: 7bit
Content-Type: application/octet-stream; x-unix-mode=0644;
	name="07-ppc-abort.diff"
Content-Disposition: attachment;
	filename=07-ppc-abort.diff

--- kern/powerpc/ieee1275/init.c.old    2004-09-13 21:01:35.000000000 -0500
+++ kern/powerpc/ieee1275/init.c        2004-09-13 21:03:12.000000000 -0500
@@ -41,6 +41,7 @@
 void
 abort (void)
 {
+  asm ("trap"); /* trap to Open Firmware */
   for (;;);
 }
 

--Apple-Mail-30-856599748--



