Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1COsZy-0006NZ-U4
	for mharc-grub-devel@gnu.org; Tue, 02 Nov 2004 01:55:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1COsZw-0006N4-TX
	for grub-devel@gnu.org; Tue, 02 Nov 2004 01:55:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1COsZw-0006MZ-D0
	for grub-devel@gnu.org; Tue, 02 Nov 2004 01:55:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1COsZw-0006MP-9b
	for grub-devel@gnu.org; Tue, 02 Nov 2004 01:55:40 -0500
Received: from [209.86.89.61] (helo=smtpauth01.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1COsRW-0002ok-1P
	for grub-devel@gnu.org; Tue, 02 Nov 2004 01:46:58 -0500
Received: from [63.246.184.92] (helo=[10.0.0.2])
	by smtpauth01.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1COsRV-0000Y7-P2
	for grub-devel@gnu.org; Tue, 02 Nov 2004 01:46:57 -0500
Mime-Version: 1.0 (Apple Message framework v619)
Content-Transfer-Encoding: 7bit
Message-Id: <FB6B44E7-2C9A-11D9-8335-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 2 Nov 2004 00:46:53 -0600
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec797f829f1b6e72e7cc59ff40b6cf70b387350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: [ppc patch] fix keyboard read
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
X-List-Received-Date: Tue, 02 Nov 2004 06:55:41 -0000

This patch fixes keyboard input on the briQ; with the existing code it 
tends to loop forever printing the same character. The "read" method 
returns 0 *or* a negative number on failure. Apparently CodeGen uses 
negative numbers in their firmware, while I guess Apple does not (or we 
would have seen this problem long ago).

-Hollis

2004-11-02  Hollis Blanchard  <hollis@penguinppc.org>

         * term/powerpc/ieee1275/ofconsole.c (grub_ofconsole_readkey): 
Test
         `actual' for negativity.

Index: term/powerpc/ieee1275/ofconsole.c
===================================================================
RCS file: /cvsroot/grub/grub2/term/powerpc/ieee1275/ofconsole.c,v
retrieving revision 1.4
diff -u -p -r1.4 ofconsole.c
--- term/powerpc/ieee1275/ofconsole.c   9 Oct 2004 02:37:18 -0000       
1.4
+++ term/powerpc/ieee1275/ofconsole.c   2 Nov 2004 06:46:26 -0000
@@ -124,10 +124,10 @@ grub_ofconsole_readkey (int *key)

    grub_ieee1275_read (stdin_ihandle, &c, 1, &actual);

-  if (actual && c == '\e')
+  if (actual > 0 && c == '\e')
      {
        grub_ieee1275_read (stdin_ihandle, &c, 1, &actual);
-      if (! actual)
+      if (actual <= 0)
         {
           *key = '\e';
           return 1;
@@ -137,7 +137,7 @@ grub_ofconsole_readkey (int *key)
         return 0;

        grub_ieee1275_read (stdin_ihandle, &c, 1, &actual);
-      if (! actual)
+      if (actual <= 0)
         return 0;

        switch (c)
@@ -162,7 +162,7 @@ grub_ofconsole_readkey (int *key)
      }

    *key = c;
-  return actual;
+  return actual > 0;
  }

  static int



