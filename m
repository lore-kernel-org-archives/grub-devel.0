Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7Qyi-000623-4X
	for mharc-grub-devel@gnu.org; Wed, 15 Sep 2004 00:01:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7Qye-00060n-P0
	for grub-devel@gnu.org; Wed, 15 Sep 2004 00:01:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7Qyc-0005zV-AP
	for grub-devel@gnu.org; Wed, 15 Sep 2004 00:01:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7Qyc-0005zL-5A
	for grub-devel@gnu.org; Wed, 15 Sep 2004 00:01:02 -0400
Received: from [207.217.120.253] (helo=audiogram.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C7Qsz-0002UO-Bs
	for grub-devel@gnu.org; Tue, 14 Sep 2004 23:55:13 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by audiogram.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1C7Qsy-0003IB-RE
	for grub-devel@gnu.org; Tue, 14 Sep 2004 20:55:12 -0700
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <93C9AAE0-065E-11D9-981C-000A95A0560C@penguinppc.org>
References: <DEB90B32-05E8-11D9-8F77-000A95A0560C@penguinppc.org>
	<200409141101.44648.okuji@enbug.org>
	<93C9AAE0-065E-11D9-981C-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <0BAFB502-06CB-11D9-9FA6-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 14 Sep 2004 22:55:12 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79f5acbb1ff67cf7b7234e91820a9d50a5350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: Re: [patch] allow ls to handle device names containing '/'
	characters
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
X-List-Received-Date: Wed, 15 Sep 2004 04:01:05 -0000

On Sep 14, 2004, at 4:01 AM, Yoshinori K. Okuji wrote:
>
> Your patch will fail if the name does not contain a device part.

Here is the updated (and tested) patch.

2004-09-14	Hollis Blanchard	<hollis@penguinppc.org>

	* commands/ls.c (grub_ls_list_files): use the string following the 
initial ')', if present,
	as the filesystem path

-Hollis

Index: commands/ls.c
===================================================================
RCS file: /cvsroot/grub/grub2/commands/ls.c,v
retrieving revision 1.2
diff -u -r1.2 ls.c
--- commands/ls.c       4 Apr 2004 13:46:00 -0000       1.2
+++ commands/ls.c       15 Sep 2004 03:44:11 -0000
@@ -100,7 +100,7 @@
  {
    char *device_name;
    grub_fs_t fs;
-  char *path;
+  const char *path;
    grub_device_t dev;

    static int print_files (const char *filename, int dir)
@@ -177,7 +177,11 @@
      goto fail;

    fs = grub_fs_probe (dev);
-  path = grub_strchr (dirname, '/');
+  path = grub_strchr (dirname, ')');
+  if (! path)
+    path = dirname;
+  else
+    path++;

    if (! path && ! device_name)
      {



