Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C71lC-0002VP-Qr
	for mharc-grub-devel@gnu.org; Mon, 13 Sep 2004 21:05:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C71lA-0002VJ-Ud
	for grub-devel@gnu.org; Mon, 13 Sep 2004 21:05:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C71l8-0002V6-Ov
	for grub-devel@gnu.org; Mon, 13 Sep 2004 21:05:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C71l8-0002V3-KE
	for grub-devel@gnu.org; Mon, 13 Sep 2004 21:05:26 -0400
Received: from [207.217.120.228] (helo=mynah.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C71fG-0002YW-P6
	for grub-devel@gnu.org; Mon, 13 Sep 2004 20:59:22 -0400
Received: from bi01p1.co.us.ibm.com ([32.97.110.142] helo=[10.0.0.2])
	by mynah.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1C71fG-000682-DL
	for grub-devel@gnu.org; Mon, 13 Sep 2004 17:59:22 -0700
Mime-Version: 1.0 (Apple Message framework v619)
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-Id: <5001D8BF-05E9-11D9-8F77-000A95A0560C@penguinppc.org>
Content-Type: multipart/mixed; boundary=Apple-Mail-15-852244257
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 13 Sep 2004 19:59:21 -0500
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec794af7f058b50c450b1c468b4a8f396b4f350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 32.97.110.142
Subject: [ppc patch] shrink grubof build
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
X-List-Received-Date: Tue, 14 Sep 2004 01:05:29 -0000


--Apple-Mail-15-852244257
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed

This patch shrinks the size of the 'grubof' binary from >300K to ~60K

2004-09-13	Hollis Blanchard	<hollis@penguinppc.org>

	* conf/powerpc-ieee1275.rmk (grubof_LDFLAGS): add -N and -S

-Hollis

--Apple-Mail-15-852244257
Content-Transfer-Encoding: 7bit
Content-Type: application/octet-stream; x-unix-mode=0644;
	name="04-ppc-shrink.diff"
Content-Disposition: attachment;
	filename=04-ppc-shrink.diff

Index: conf/powerpc-ieee1275.rmk
===================================================================
RCS file: /cvsroot/grub/grub2/conf/powerpc-ieee1275.rmk,v
retrieving revision 1.8
diff -u -r1.8 powerpc-ieee1275.rmk
--- conf/powerpc-ieee1275.rmk	11 Sep 2004 11:42:43 -0000	1.8
+++ conf/powerpc-ieee1275.rmk	14 Sep 2004 00:35:44 -0000
@@ -46,7 +46,7 @@
 grubof_HEADERS = grub/powerpc/ieee1275/ieee1275.h
 grubof_CFLAGS = $(COMMON_CFLAGS)
 grubof_ASFLAGS = $(COMMON_ASFLAGS)
-grubof_LDFLAGS = -nostdlib -static-libgcc -lgcc -Wl,-Ttext,0x200000,-Bstatic
+grubof_LDFLAGS = -nostdlib -static-libgcc -lgcc -Wl,-N,-S,-Ttext,0x200000,-Bstatic
 
 # For genmoddep.
 genmoddep_SOURCES = util/genmoddep.c

--Apple-Mail-15-852244257--



