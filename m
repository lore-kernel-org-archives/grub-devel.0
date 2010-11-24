Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PLQ4j-0002wn-5Z
	for mharc-grub-devel@gnu.org; Wed, 24 Nov 2010 19:52:37 -0500
Received: from [140.186.70.92] (port=36419 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PLQ4g-0002wi-GO
	for grub-devel@gnu.org; Wed, 24 Nov 2010 19:52:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <szymon@janc.net.pl>) id 1PLQ4e-0004tR-Oj
	for grub-devel@gnu.org; Wed, 24 Nov 2010 19:52:34 -0500
Received: from cox.rootnode.net ([89.248.165.14]:54871)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <szymon@janc.net.pl>) id 1PLQ4e-0004st-HN
	for grub-devel@gnu.org; Wed, 24 Nov 2010 19:52:32 -0500
Received: from DSPAM-Daemon (localhost [127.0.0.1])
	by cox.rootnode.net (Postfix) with SMTP id 6459F801522F
	for <grub-devel@gnu.org>; Wed, 24 Nov 2010 22:19:07 +0100 (CET)
Received: from athlon.localnet (unknown [89.78.63.27])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by cox.rootnode.net (Postfix) with ESMTPSA id 0E42E801522D
	for <grub-devel@gnu.org>; Wed, 24 Nov 2010 22:19:07 +0100 (CET)
X-SenderID: Sendmail Sender-ID Filter v1.0.0 cox.rootnode.net 0E42E801522D
Authentication-Results: cox.rootnode.net;
	sender-id=none header.from=szymon@janc.net.pl; auth=pass (PLAIN);
	spf=none smtp.mfrom=szymon@janc.net.pl
From: Szymon Janc <szymon@janc.net.pl>
To: grub-devel@gnu.org
Date: Wed, 24 Nov 2010 22:19:07 +0100
User-Agent: KMail/1.13.5 (Linux/2.6.32-5-686; KDE/4.5.3; i686; ; )
MIME-Version: 1.0
Content-Type: Multipart/Mixed;
  boundary="Boundary-00=_LFY7MnP0PGGk0yn"
Message-Id: <201011242219.07731.szymon@janc.net.pl>
X-Greylist: Sender succeeded SMTP AUTH, not delayed by milter-greylist-4.3.7
	(cox.rootnode.net [0.0.0.0]); Wed, 24 Nov 2010 22:19:07 +0100 (CET)
X-DSPAM-Result: Innocent
X-DSPAM-Processed: Wed Nov 24 22:19:07 2010
X-DSPAM-Confidence: 0.9899
X-DSPAM-Probability: 0.0000
X-DSPAM-Signature: 4ced814b183431804284693
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: suppressed compilation warnings when using gnulib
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
X-List-Received-Date: Thu, 25 Nov 2010 00:52:35 -0000

--Boundary-00=_LFY7MnP0PGGk0yn
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hi all,

I've noticed that compilation warnings for regexp.c and wildcard.c are 
suppressed by CFLAGS_GNULIB. Removing it expose ftbs caused by both missing 
defines for gnulib and compilation warnings (see attached patch). I'm not sure 
how we should handle missing defines but I think that we should not suppresed 
warnings like it is done now.

Currently only regexp uses gnulib so this problem is not so important, but in 
future more modules might start using it and this should be handled somewhat 
better.  Yet, I'm not sure how.. maybe a wrapper header or CFLAGS_GNULIB_USER 
in conf/Makefile.common?

-- 
Szymon K. Janc
szymon@janc.net.pl // GG: 1383435

--Boundary-00=_LFY7MnP0PGGk0yn
Content-Type: text/x-patch;
  charset="UTF-8";
  name="warning.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename="warning.patch"

=== modified file 'grub-core/Makefile.core.def'
--- grub-core/Makefile.core.def	2010-11-14 22:36:20 +0000
+++ grub-core/Makefile.core.def	2010-11-23 22:05:06 +0000
@@ -429,7 +429,7 @@
   common = commands/regexp.c;
   common = commands/wildcard.c;
   ldadd = libgnulib.a;
-  cflags = '$(CFLAGS_POSIX) $(CFLAGS_GNULIB)';
+  cflags = '$(CFLAGS_POSIX)';
   cppflags = '$(CPPFLAGS_POSIX) $(CPPFLAGS_GNULIB)';
 };
 

=== modified file 'grub-core/commands/regexp.c'
--- grub-core/commands/regexp.c	2010-09-14 21:06:01 +0000
+++ grub-core/commands/regexp.c	2010-11-24 16:26:24 +0000
@@ -25,6 +25,15 @@
 #include <grub/extcmd.h>
 #include <grub/i18n.h>
 #include <grub/script_sh.h>
+
+#ifndef __STRICT_ANSI__
+#define __STRICT_ANSI__ 0
+#endif
+
+#ifndef __STDC_VERSION__
+#define __STDC_VERSION__ 0
+#endif
+
 #include <regex.h>
 
 static const struct grub_arg_option options[] =
@@ -87,7 +96,6 @@
 static grub_err_t
 grub_cmd_regexp (grub_extcmd_context_t ctxt, int argc, char **args)
 {
-  int argn = 0;
   regex_t regex;
   int ret;
   grub_size_t s;

=== modified file 'grub-core/commands/wildcard.c'
--- grub-core/commands/wildcard.c	2010-09-12 18:15:30 +0000
+++ grub-core/commands/wildcard.c	2010-11-24 16:27:46 +0000
@@ -24,6 +24,14 @@
 #include <grub/device.h>
 #include <grub/script_sh.h>
 
+#ifndef __STRICT_ANSI__
+#define __STRICT_ANSI__ 0
+#endif
+
+#ifndef __STDC_VERSION__
+#define __STDC_VERSION__ 0
+#endif
+
 #include <regex.h>
 
 static inline int isregexop (char ch);
@@ -266,7 +274,6 @@
 	     const regex_t *regexp)
 {
   int i;
-  int error;
   char **files;
   unsigned nfile;
   char *dir;
@@ -276,7 +283,7 @@
   grub_device_t dev;
 
   auto int match (const char *name, const struct grub_dirhook_info *info);
-  int match (const char *name, const struct grub_dirhook_info *info)
+  int match (const char *name, const struct grub_dirhook_info *info __attribute__ ((unused)))
   {
     char **t;
     char *buffer;
@@ -440,8 +447,6 @@
 
 	  else if (*start == '/') /* no device part */
 	    {
-	      char **r;
-	      unsigned n;
 	      char *root;
 	      char *prefix;
 


--Boundary-00=_LFY7MnP0PGGk0yn--



