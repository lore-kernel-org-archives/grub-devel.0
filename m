Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C2NGG-0001Km-C1
	for mharc-grub-devel@gnu.org; Wed, 01 Sep 2004 01:02:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C2NGF-0001KV-3e
	for grub-devel@gnu.org; Wed, 01 Sep 2004 01:02:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C2NGE-0001KC-CF
	for grub-devel@gnu.org; Wed, 01 Sep 2004 01:02:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C2NGE-0001K9-6d
	for grub-devel@gnu.org; Wed, 01 Sep 2004 01:02:18 -0400
Received: from [207.217.120.131] (helo=asmtp-a063f29.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C2NB4-0006kr-Hs
	for grub-devel@gnu.org; Wed, 01 Sep 2004 00:56:58 -0400
Received: from user-0vvde38.cable.mindspring.com ([63.246.184.104]
	helo=[192.168.0.6])
	by asmtp-a063f29.pas.sa.earthlink.net with asmtp (Exim 4.34)
	id 1C2NB0-0004Mk-PN
	for grub-devel@gnu.org; Tue, 31 Aug 2004 21:56:54 -0700
Mime-Version: 1.0 (Apple Message framework v619)
Content-Transfer-Encoding: 7bit
Message-Id: <4F695FE2-FBD3-11D8-806D-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
To: grub-devel@gnu.org
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 31 Aug 2004 23:56:39 -0500
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79707e435dc9c03308c63bb8493a2c81ed350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.104
Subject: slash in device name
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
X-List-Received-Date: Wed, 01 Sep 2004 05:02:19 -0000

On Open Firmware systems our device paths have slashes in them. This is 
not true in the case that there's a predefined alias to the device, 
which is how grub2 has been working on New World Power Mac so far. 
However, in the general case we have slashes.

Accordingly, this patch is needed to get ls to get the filename from 
after the close-paren of the device specifier.

-Hollis

Index: commands/ls.c
===================================================================
RCS file: /cvsroot/grub/grub2/commands/ls.c,v
retrieving revision 1.2
diff -u -r1.2 ls.c
--- commands/ls.c       4 Apr 2004 13:46:00 -0000       1.2
+++ commands/ls.c       1 Sep 2004 04:50:06 -0000
@@ -177,7 +177,8 @@
      goto fail;

    fs = grub_fs_probe (dev);
-  path = grub_strchr (dirname, '/');
+  path = grub_strchr (dirname, ')');
+  path = grub_strchr (path, '/');

    if (! path && ! device_name)
      {



