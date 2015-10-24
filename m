Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZpxfB-0008SL-Uy
	for mharc-grub-devel@gnu.org; Sat, 24 Oct 2015 08:11:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39596)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pryorm09@gmail.com>) id 1ZpmR0-0005bE-GZ
	for grub-devel@gnu.org; Fri, 23 Oct 2015 20:11:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pryorm09@gmail.com>) id 1ZpmQw-0005tU-Fy
	for grub-devel@gnu.org; Fri, 23 Oct 2015 20:11:46 -0400
Received: from mail-pa0-x22d.google.com ([2607:f8b0:400e:c03::22d]:34491)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pryorm09@gmail.com>) id 1ZpmQw-0005tQ-AD
	for grub-devel@gnu.org; Fri, 23 Oct 2015 20:11:42 -0400
Received: by padhk11 with SMTP id hk11so131066628pad.1
	for <grub-devel@gnu.org>; Fri, 23 Oct 2015 17:11:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:to:cc:subject:date:message-id;
	bh=lwYPC0/DENX7olHakun1BsPJcTX/af5CYqb5rfMCifo=;
	b=q+J38ez2wvduYkMT3w6WQKO4zx7SQOeUWIVyd69lC0x/iZlKYSFN88qw9yCKlCT+Kj
	rJ5u7ks+P/yKb786kib9qTySKyvfjto4KcEreBgFn0Lx2uAGJnzQ1vqIzmZJ2Feex21u
	eGV5j3NqOElUmhgPXSLaVXi5vx4Y+6PyY8uWOHfLHEaSkFhwDTiN/NFpzMONckqP85Sq
	8M95I2b40AjIMvVrsDenzOs10a1jqa+PmHYq0TrenTTS/4zCG9P12HbQRmq3kp5MpiwG
	jpAWcr+A5stkwjLlCTDz7NJbikKZSKiT9XZid+MMA0ebH6+HmqA2upSHsPJH08ioOei1
	j/fw==
X-Received: by 10.68.200.35 with SMTP id jp3mr8097226pbc.122.1445645501153;
	Fri, 23 Oct 2015 17:11:41 -0700 (PDT)
Received: from smtp.googlemail.com (cpe-107-185-144-55.socal.res.rr.com.
	[107.185.144.55]) by smtp.googlemail.com with ESMTPSA id
	ci2sm20985265pbc.66.2015.10.23.17.11.39
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-SHA bits=128/128);
	Fri, 23 Oct 2015 17:11:40 -0700 (PDT)
From: Mark Pryor <pryorm09@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH grub-core/kern/xen/init.c] pvgrub2 xen cmdline xenstore var to
	grubenv
Date: Fri, 23 Oct 2015 17:11:33 -0700
Message-Id: <1445645493-24798-1-git-send-email-pryorm09@gmail.com>
X-Mailer: git-send-email 2.1.4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c03::22d
X-Mailman-Approved-At: Sat, 24 Oct 2015 08:11:07 -0400
Cc: ian.campbell@citrix.com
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
X-List-Received-Date: Sat, 24 Oct 2015 00:11:47 -0000

When entering the grub2 shell during a pvgrub2 boot, there is no info about the current
domU in the grubenv (set). Starting with a patch submitted by Olaf Herring I exported
the xenstore cmdline only.

The env var, xen_cmdline, can then be used in the top level script used to make
the pvgrub2 kernel blob.

Signed-off-by: Mark Pryor <pryorm09@gmail.com>
---
 grub-core/kern/xen/init.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/grub-core/kern/xen/init.c b/grub-core/kern/xen/init.c
index 0559c03..2a3112d 100644
--- a/grub-core/kern/xen/init.c
+++ b/grub-core/kern/xen/init.c
@@ -524,6 +524,29 @@ map_all_pages (void)
   grub_mm_init_region ((void *) heap_start, heap_end - heap_start);
 }
 
+/*
+ * Find all name=val pairs in the provided cmd_line and export them
+ * so that scripts can evaluate the variables for their own purpose.
+ */
+static void
+export_cmdline (void)
+{
+  char *p;
+  const char *name="xen_cmdline";
+
+  p = grub_malloc (MAX_GUEST_CMDLINE + 1);
+  if (!p)
+    return;
+
+  grub_memcpy (p, grub_xen_start_page_addr->cmd_line, MAX_GUEST_CMDLINE);
+  p[MAX_GUEST_CMDLINE] = '\0';
+
+  grub_env_set (name, p);
+  grub_env_export (name);
+
+   grub_free (p);
+}
+
 extern char _end[];
 
 void
@@ -539,6 +562,8 @@ grub_machine_init (void)
 
   map_all_pages ();
 
+  export_cmdline ();
+
   grub_console_init ();
 
   grub_tsc_init ();
-- 
2.1.4


