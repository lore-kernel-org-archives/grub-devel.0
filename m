Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dLU9d-0006vv-Qo
	for mharc-grub-devel@gnu.org; Thu, 15 Jun 2017 08:45:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45375)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from
	<39dJBWQUKCnIcZWvzWeeWbU.SecWhkR-TUlUbWdk.ehW@flex--matthewgarrett.bounces.google.com>)
	id 1dLIXB-0000d8-G7
	for grub-devel@gnu.org; Wed, 14 Jun 2017 20:21:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from
	<39dJBWQUKCnIcZWvzWeeWbU.SecWhkR-TUlUbWdk.ehW@flex--matthewgarrett.bounces.google.com>)
	id 1dLIXA-0001Ht-4E
	for grub-devel@gnu.org; Wed, 14 Jun 2017 20:21:13 -0400
Received: from mail-ot0-x249.google.com ([2607:f8b0:4003:c0f::249]:36896)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from
	<39dJBWQUKCnIcZWvzWeeWbU.SecWhkR-TUlUbWdk.ehW@flex--matthewgarrett.bounces.google.com>)
	id 1dLIX9-0001HC-VM
	for grub-devel@gnu.org; Wed, 14 Jun 2017 20:21:12 -0400
Received: by mail-ot0-x249.google.com with SMTP id k36so436306otb.4
	for <grub-devel@gnu.org>; Wed, 14 Jun 2017 17:21:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:date:in-reply-to:message-id:references:subject:from:to
	:cc; bh=oBtUzOpi+KLMnriRxZi1hchkK1weryjEKhl9o6GwlCU=;
	b=FUXiUR75hXkStzFuqHKJ6enu8VvSXM5eN/4pNCCU5Le6hmF1FxiRjoxpR6v02oLdDe
	DiQM3hN18TLo3TXDLebuejcQJzxZkv17c+6fahYOhWEqvgZrrkgcD8hgiR1dRBo6Kf89
	pUVErr65YeEtrBJ0/aARe3TL9lxWHhQn1PyeiyKG7y0P+7Q2/UqONAYGNHmcEIYB/lN6
	6ClTBNavq4tQn4pAH+vRFwHsvkXMyzZF8Rlk4dbR8isFmFadg7OMVaSAMqFCmP3BTmVJ
	/RsIP2DW4USwe8LqbBHdRvPm+1PdqilDCt+0FkUTofFBHusOwKzisVdt1dCrbGfA4ZsO
	su/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:date:in-reply-to:message-id
	:references:subject:from:to:cc;
	bh=oBtUzOpi+KLMnriRxZi1hchkK1weryjEKhl9o6GwlCU=;
	b=QrNH/9wk1OMrWwmyU2ej8V0QJMY12AZRMz34ZVLbbhFOj9LQJshtWOC8yab78ZBm+7
	aNEjiW/rz4e2XkJ1rSNW6orw2jlxQMsMcvc2sCHB53L/846cL0+QJss0886RASLrYFdI
	iQvFzuyPNacCzf/wCzgdWT8SSWtcf4y9aQKA+hAeLS98CJUWGLpreRh12fNkwvGWqxvU
	4SyEZMVE+dk8ExHVkqokwtypeLASGaZ9T3GF5A3jc0n0vC2MQWPNb45C4dK403cMjPlN
	O3HhuaNPcN9Mgr/KsA2o1Zp63F90XwiwJEfN9cfsISqheK4B1u9AipsMNxMubgeOJ20E
	kyZg==
X-Gm-Message-State: AKS2vOz2tZf9l8rDJgMTjOXy1xYllu5BghNuBMtYALm6/5S+livugzIk
	qE8h20yDQEvtSc9BZsv3clpNJ9J92EXSW/ZHU+tdilZbzTBdDKQM28Qg5PZTOAklR4bxd6rxpwT
	LbdzoQqfR
MIME-Version: 1.0
X-Received: by 10.157.57.137 with SMTP id y9mr1470401otb.75.1497486069432;
	Wed, 14 Jun 2017 17:21:09 -0700 (PDT)
Date: Wed, 14 Jun 2017 17:21:00 -0700
In-Reply-To: <20170615002102.123757-1-mjg59@google.com>
Message-Id: <20170615002102.123757-2-mjg59@google.com>
References: <20170615002102.123757-1-mjg59@google.com>
X-Mailer: git-send-email 2.13.1.518.g3df882009-goog
Subject: [PATCH 1/3] Move verifiers to the kernel
From: Matthew Garrett <mjg59@google.com>
To: grub-devel@gnu.org
Cc: Matthew Garrett <mjg59@google.com>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c0f::249
X-Mailman-Approved-At: Thu, 15 Jun 2017 08:45:40 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 15 Jun 2017 00:21:14 -0000

We want to be able to measure stuff right from the very beginning of
grub execution, so it makes sense for the core verifiers code to be
present in-kernel rather than having it as an external module.
---
 grub-core/Makefile.am                              |  1 +
 grub-core/Makefile.core.def                        |  6 +---
 grub-core/kern/main.c                              |  3 ++
 .../{commands/verify_helper.c => kern/verifiers.c} | 35 +++++++++++++++++-----
 include/grub/verify.h                              | 16 +++-------
 5 files changed, 36 insertions(+), 25 deletions(-)
 rename grub-core/{commands/verify_helper.c => kern/verifiers.c} (78%)

diff --git a/grub-core/Makefile.am b/grub-core/Makefile.am
index 104513847..ef2b66e0f 100644
--- a/grub-core/Makefile.am
+++ b/grub-core/Makefile.am
@@ -93,6 +93,7 @@ KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/time.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/mm_private.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/net.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/memory.h
+KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/verify.h
 
 if COND_i386_pc
 KERNEL_HEADER_FILES += $(top_builddir)/include/grub/machine/kernel.h
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 16c4d0ea5..ab0f29960 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -129,6 +129,7 @@ kernel = {
   common = kern/rescue_parser.c;
   common = kern/rescue_reader.c;
   common = kern/term.c;
+  common = kern/verifiers.c;
 
   noemu = kern/compiler-rt.c;
   noemu = kern/mm.c;
@@ -899,11 +900,6 @@ module = {
   cppflags = '-I$(srcdir)/lib/posix_wrap';
 };
 
-module = {
-  name = verify_helper;
-  common = commands/verify_helper.c;
-};
-
 module = {
   name = hdparm;
   common = commands/hdparm.c;
diff --git a/grub-core/kern/main.c b/grub-core/kern/main.c
index 9cad0c448..b5a43c155 100644
--- a/grub-core/kern/main.c
+++ b/grub-core/kern/main.c
@@ -29,6 +29,7 @@
 #include <grub/command.h>
 #include <grub/reader.h>
 #include <grub/parser.h>
+#include <grub/verify.h>
 
 #ifdef GRUB_MACHINE_PCBIOS
 #include <grub/machine/memory.h>
@@ -274,6 +275,8 @@ grub_main (void)
   grub_printf ("Welcome to GRUB!\n\n");
   grub_setcolorstate (GRUB_TERM_COLOR_STANDARD);
 
+  grub_file_filter_register (GRUB_FILE_FILTER_VERIFY, grub_verify_helper_open);
+
   grub_load_config ();
 
   grub_boot_time ("Before loading embedded modules.");
diff --git a/grub-core/commands/verify_helper.c b/grub-core/kern/verifiers.c
similarity index 78%
rename from grub-core/commands/verify_helper.c
rename to grub-core/kern/verifiers.c
index 5a55927e3..f8e47b009 100644
--- a/grub-core/commands/verify_helper.c
+++ b/grub-core/kern/verifiers.c
@@ -1,8 +1,25 @@
+/* verifiers.c - core verifiers support code */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2009  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
 #include <grub/file.h>
 #include <grub/verify.h>
-#include <grub/dl.h>
-
-GRUB_MOD_LICENSE ("GPLv3+");
+#include <grub/misc.h>
 
 struct grub_file_verifier *grub_file_verifiers;
 
@@ -55,7 +72,7 @@ struct grub_fs verified_fs =
   .close = verified_close
 };
 
-static grub_file_t
+grub_file_t
 grub_verify_helper_open (grub_file_t io, enum grub_file_type type)
 {
   grub_verified_t verified = 0;
@@ -175,12 +192,14 @@ grub_verify_string (char *str, enum grub_verify_string_type type)
   return GRUB_ERR_NONE;
 }
 
-GRUB_MOD_INIT(verify_helper)
+void
+grub_verifier_register (struct grub_file_verifier *ver)
 {
-  grub_file_filter_register (GRUB_FILE_FILTER_VERIFY, grub_verify_helper_open);
+  grub_list_push (GRUB_AS_LIST_P (&grub_file_verifiers), GRUB_AS_LIST (ver));
 }
 
-GRUB_MOD_FINI(verify_helper)
+void
+grub_verifier_unregister (struct grub_file_verifier *ver)
 {
-  grub_file_filter_unregister (GRUB_FILE_FILTER_VERIFY);
+  grub_list_remove (GRUB_AS_LIST (ver));
 }
diff --git a/include/grub/verify.h b/include/grub/verify.h
index acab4f437..891036eb4 100644
--- a/include/grub/verify.h
+++ b/include/grub/verify.h
@@ -37,17 +37,9 @@ struct grub_file_verifier
 
 extern struct grub_file_verifier *grub_file_verifiers;
 
-static inline void
-grub_verifier_register (struct grub_file_verifier *ver)
-{
-  grub_list_push (GRUB_AS_LIST_P (&grub_file_verifiers), GRUB_AS_LIST (ver));
-}
-
-static inline void
-grub_verifier_unregister (struct grub_file_verifier *ver)
-{
-  grub_list_remove (GRUB_AS_LIST (ver));
-}
+grub_file_t grub_verify_helper_open(grub_file_t io, enum grub_file_type type);
 
+void EXPORT_FUNC(grub_verifier_register) (struct grub_file_verifier *ver);
+void EXPORT_FUNC(grub_verifier_unregister) (struct grub_file_verifier *ver);
 grub_err_t
-grub_verify_string (char *str, enum grub_verify_string_type type);
+EXPORT_FUNC(grub_verify_string) (char *str, enum grub_verify_string_type type);
-- 
2.13.1.518.g3df882009-goog


