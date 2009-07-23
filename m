Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTqXD-0001vw-Md
	for mharc-grub-devel@gnu.org; Thu, 23 Jul 2009 01:08:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTqXB-0001sP-0r
	for grub-devel@gnu.org; Thu, 23 Jul 2009 01:08:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTqX6-0001ni-KF
	for grub-devel@gnu.org; Thu, 23 Jul 2009 01:08:00 -0400
Received: from [199.232.76.173] (port=59202 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTqX6-0001nf-CB
	for grub-devel@gnu.org; Thu, 23 Jul 2009 01:07:56 -0400
Received: from mail-gx0-f219.google.com ([209.85.217.219]:52337)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <j.auricchio@gmail.com>) id 1MTqX5-0001Dk-VG
	for grub-devel@gnu.org; Thu, 23 Jul 2009 01:07:56 -0400
Received: by gxk19 with SMTP id 19so1254926gxk.18
	for <grub-devel@gnu.org>; Wed, 22 Jul 2009 22:07:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:sender:received:message-id
	:from:to:content-type:content-transfer-encoding:mime-version:subject
	:date:x-mailer;
	bh=4LmKPUXhOD8rRTjLgYx9Y0cyxHBone0tXMimM49l79I=;
	b=JKmT/3Qi+k9i/8h4S565SmqHCdviLxdN00Y/N8IRUBU2sMG/TrIY7g2gqUuU+YMGhM
	8mhc3Y8YzQYPcUy09iDf7zjkD/TNdy1xNns5cdF9H0vAovwezGK/zpWA+eMxmo8z9fMw
	nx1ZH9n8ZvBp67HSJgLAj8vHJo58meZNf0x6g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=sender:message-id:from:to:content-type:content-transfer-encoding
	:mime-version:subject:date:x-mailer;
	b=x4aeTr3PXaFr+CBliSdxQH9Tf6MSW8P/E7sG3HMFQ8jBmZMlUdTWQCXqhLBOFnQTUn
	cci0z0jQFOAlLwU5wwzfZTt++3EVNHAQV9Zs/6RBIVrH3B3S5ERgFMWI52Vpt9yMwI60
	DY1Ily2TP5+t89/814IpOMgEb+Uo35utwVJqU=
Received: by 10.90.65.16 with SMTP id n16mr1431138aga.99.1248325672810;
	Wed, 22 Jul 2009 22:07:52 -0700 (PDT)
Received: from mail.definitelynotsafe.com (cpe-66-75-249-204.san.res.rr.com
	[66.75.249.204])
	by mx.google.com with ESMTPS id 11sm4258744aga.70.2009.07.22.22.07.51
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 22 Jul 2009 22:07:51 -0700 (PDT)
Sender: Joe Auricchio <j.auricchio@gmail.com>
Received: from [10.24.0.125] (unknown [10.24.0.1])
	(Authenticated sender: jauricch)
	by mail.definitelynotsafe.com (Postfix) with ESMTPSA id D0CC717585
	for <grub-devel@gnu.org>; Wed, 22 Jul 2009 22:07:09 -0700 (PDT)
Message-Id: <FD829D9C-9612-4C22-89D4-831CFB63C758@gmail.com>
From: Joe Auricchio <jauricchio@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Wed, 22 Jul 2009 22:07:46 -0700
X-Mailer: Apple Mail (2.935.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH 1/2] Add cls command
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
X-List-Received-Date: Thu, 23 Jul 2009 05:08:01 -0000

* commands/minicmd.c: Add cls command.

It's nice to clear the screen once in a while, after a lot of messing
around in the command line.

-joe

--- a/commands/minicmd.c	2009-07-07 16:58:05.000000000 -0700
+++ b/commands/minicmd.c	2009-07-22 15:43:30.000000000 -0700
@@ -336,8 +336,19 @@
   return 0;
}

+/* cls */
+static grub_err_t
+grub_mini_cmd_cls (struct grub_command *cmd __attribute__ ((unused)),
+		   int argc __attribute__ ((unused)),
+		   char *argv[] __attribute__ ((unused)))
+{
+  grub_cls ();
+  return 0;
+}
+
static grub_command_t cmd_cat, cmd_help, cmd_root;
static grub_command_t cmd_dump, cmd_rmmod, cmd_lsmod, cmd_exit;
+static grub_command_t cmd_cls;

GRUB_MOD_INIT(minicmd)
{
@@ -362,6 +373,9 @@
   cmd_exit =
     grub_register_command ("exit", grub_mini_cmd_exit,
			   0, "exit from GRUB");
+  cmd_cls =
+    grub_register_command ("cls", grub_mini_cmd_cls,
+			   0, "clear the screen");
}

GRUB_MOD_FINI(minicmd)
@@ -373,4 +387,5 @@
   grub_unregister_command (cmd_rmmod);
   grub_unregister_command (cmd_lsmod);
   grub_unregister_command (cmd_exit);
+  grub_unregister_command (cmd_cls);
}



