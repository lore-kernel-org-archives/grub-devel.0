Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C71ik-0001lC-Rl
	for mharc-grub-devel@gnu.org; Mon, 13 Sep 2004 21:02:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C71ij-0001ks-5x
	for grub-devel@gnu.org; Mon, 13 Sep 2004 21:02:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C71ii-0001kU-3H
	for grub-devel@gnu.org; Mon, 13 Sep 2004 21:02:56 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C71ih-0001k9-TC
	for grub-devel@gnu.org; Mon, 13 Sep 2004 21:02:55 -0400
Received: from [207.217.120.228] (helo=mynah.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C71cC-00022s-N2
	for grub-devel@gnu.org; Mon, 13 Sep 2004 20:56:12 -0400
Received: from bi01p1.co.us.ibm.com ([32.97.110.142] helo=[10.0.0.2])
	by mynah.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1C71cC-0003MO-ER
	for grub-devel@gnu.org; Mon, 13 Sep 2004 17:56:12 -0700
Mime-Version: 1.0 (Apple Message framework v619)
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-Id: <DEB90B32-05E8-11D9-8F77-000A95A0560C@penguinppc.org>
Content-Type: multipart/mixed; boundary=Apple-Mail-13-852054200
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 13 Sep 2004 19:56:11 -0500
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7999965057c41f8cf302be76299a193963350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 32.97.110.142
Subject: [patch] allow ls to handle device names containing '/' characters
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
X-List-Received-Date: Tue, 14 Sep 2004 01:02:57 -0000


--Apple-Mail-13-852054200
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed

I don't know if there are other commands that need to be modified in a 
similar manner; I have only tried ls.

2004-09-13	Hollis Blanchard	<hollis@penguinppc.org>

	* commands/ls.c (grub_ls_list_files): skip past ')' before searching 
for '/' as a
	filesystem path

-Hollis

--Apple-Mail-13-852054200
Content-Transfer-Encoding: 7bit
Content-Type: application/octet-stream; x-unix-mode=0644;
	name="05-ls-slash.diff"
Content-Disposition: attachment;
	filename=05-ls-slash.diff

Index: commands/ls.c
===================================================================
RCS file: /cvsroot/grub/grub2/commands/ls.c,v
retrieving revision 1.2
diff -u -r1.2 ls.c
--- commands/ls.c	4 Apr 2004 13:46:00 -0000	1.2
+++ commands/ls.c	14 Sep 2004 00:38:50 -0000
@@ -177,7 +177,8 @@
     goto fail;
 
   fs = grub_fs_probe (dev);
-  path = grub_strchr (dirname, '/');
+  path = grub_strchr (dirname, ')');
+  path = grub_strchr (path, '/');
 
   if (! path && ! device_name)
     {

--Apple-Mail-13-852054200--



