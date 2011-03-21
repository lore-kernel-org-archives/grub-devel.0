Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q1jg1-0002Gt-Ed
	for mharc-grub-devel@gnu.org; Mon, 21 Mar 2011 14:18:01 -0400
Received: from [140.186.70.92] (port=42200 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q1jfy-00027G-7A
	for grub-devel@gnu.org; Mon, 21 Mar 2011 14:17:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q1jfx-0003DA-1o
	for grub-devel@gnu.org; Mon, 21 Mar 2011 14:17:58 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:56496)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q1jfw-0003D2-QZ
	for grub-devel@gnu.org; Mon, 21 Mar 2011 14:17:57 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtps
	(TLS-1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q1jfu-00005K-GY
	for grub-devel@gnu.org; Mon, 21 Mar 2011 18:17:54 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q1jfp-000807-0b
	for grub-devel@gnu.org; Mon, 21 Mar 2011 18:17:49 +0000
Date: Mon, 21 Mar 2011 18:17:48 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20110321181748.GD9163@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 212.23.3.141
Subject: [PATCH] Add grub-fstest cat subcommand
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 21 Mar 2011 18:17:59 -0000

This would make it easier to use grub-fstest to inspect files in
filesystems supported by GRUB without needing to mount the device.  The
same thing can be done using the cp subcommand, but that requires a
temporary file which often isn't needed.  A cat subcommand is generally
more convenient.

For context: temporarily mounting filesystems in the context of an OS
installer or a tool such as os-prober can be problematic on Linux.  In
particular, if you want to inspect files on a journalled filesystem,
then you have three choices to the best of my knowledge:

  1) Just go ahead and mount it read-only.  This seems superficially
     sensible.  Unfortunately, Linux's journalling filesystem
     implementations will write to the block device anyway.  If the
     filesystem was hibernated, disaster will ensue.  (And, on
     principle, the kinds of places where I'm doing this kind of
     read-only mount, such as os-prober, should never write to the
     disk.)

  2) Mark the block device read-only using blockdev, to ensure that even
     journalling filesystems will never write to it.  This solves the
     hibernation problem, but has two other flaws.  If the journal needs
     recovery, mounting will fail when an ordinary read-only mount would
     succeed; and blockdev has system-wide effect, so this will
     interfere with anything unlucky enough to be trying to mount the
     filesystem for real at the same time.

  3) Create a device-mapper snapshot of the block device and operate on
     that.  Unfortunately, if the block device is not itself a
     device-mapper device, this increments the reference count of the
     block device such that you can't mount the filesystem on it
     ("/dev/foo already mounted or /mnt busy").

I'm thus getting increasingly tempted to use grub-fstest for this kind
of application wherever possible.  Of course we need a fallback for
architectures where GRUB doesn't yet work, but aside from that I suspect
that it would make things significantly more reliable.

2011-03-21  Colin Watson  <cjwatson@ubuntu.com>

	* util/grub-fstest.c (cmd_cat): New function.
	(fstest): Handle CMD_CAT.
	(options): Add cat.
	(argp_parser): Handle cat.

=== modified file 'util/grub-fstest.c'
--- util/grub-fstest.c	2010-09-20 18:09:31 +0000
+++ util/grub-fstest.c	2011-03-21 17:32:32 +0000
@@ -54,12 +54,15 @@ execute_command (char *name, int n, char
   return (cmd->func) (cmd, n, args);
 }
 
-#define CMD_LS          1
-#define CMD_CP          2
-#define CMD_CMP         3
-#define CMD_HEX         4
-#define CMD_CRC         6
-#define CMD_BLOCKLIST   7
+enum {
+  CMD_LS = 1,
+  CMD_CP,
+  CMD_CAT,
+  CMD_CMP,
+  CMD_HEX,
+  CMD_CRC,
+  CMD_BLOCKLIST
+};
 
 #define BUF_SIZE  32256
 
@@ -182,6 +185,26 @@ cmd_cp (char *src, char *dest)
 }
 
 static void
+cmd_cat (char *src)
+{
+  auto int cat_hook (grub_off_t ofs, char *buf, int len);
+  int cat_hook (grub_off_t ofs, char *buf, int len)
+  {
+    (void) ofs;
+
+    if ((int) fwrite (buf, 1, len, stdout) != len)
+      {
+	grub_util_error (_("write error"));
+	return 1;
+      }
+
+    return 0;
+  }
+
+  read_file (src, cat_hook);
+}
+
+static void
 cmd_cmp (char *src, char *dest)
 {
   FILE *ff;
@@ -312,6 +335,9 @@ fstest (int n, char **args)
     case CMD_CP:
       cmd_cp (args[0], args[1]);
       break;
+    case CMD_CAT:
+      cmd_cat (args[0]);
+      break;
     case CMD_CMP:
       cmd_cmp (args[0], args[1]);
       break;
@@ -347,6 +373,7 @@ static struct argp_option options[] = {
   {0,          0, 0      , OPTION_DOC, N_("Commands:"), 1},
   {N_("ls PATH"),  0, 0      , OPTION_DOC, N_("List files in PATH."), 1},
   {N_("cp FILE LOCAL"),  0, 0, OPTION_DOC, N_("Copy FILE to local file LOCAL."), 1},
+  {N_("cat FILE"), 0, 0      , OPTION_DOC, N_("Copy FILE to standard output."), 1},
   {N_("cmp FILE LOCAL"), 0, 0, OPTION_DOC, N_("Compare FILE with local file LOCAL."), 1},
   {N_("hex FILE"), 0, 0      , OPTION_DOC, N_("Hex dump FILE."), 1},
   {N_("crc FILE"), 0, 0     , OPTION_DOC, N_("Get crc32 checksum of FILE."), 1},
@@ -459,6 +486,11 @@ argp_parser (int key, char *arg, struct
 	  cmd = CMD_CP;
           nparm = 2;
 	}
+      else if (!grub_strcmp (arg, "cat"))
+	{
+	  cmd = CMD_CAT;
+	  nparm = 1;
+	}
       else if (!grub_strcmp (arg, "cmp"))
 	{
 	  cmd = CMD_CMP;

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

