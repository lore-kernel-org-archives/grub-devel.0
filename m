Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1npeTQ-0007Db-NG
	for mharc-grub-devel@gnu.org; Fri, 13 May 2022 19:13:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56146)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npeTP-00078i-6Q
 for grub-devel@gnu.org; Fri, 13 May 2022 19:13:27 -0400
Received: from mail-vs1-xe2e.google.com ([2607:f8b0:4864:20::e2e]:44576)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npeTN-0007R4-9h
 for grub-devel@gnu.org; Fri, 13 May 2022 19:13:26 -0400
Received: by mail-vs1-xe2e.google.com with SMTP id x8so9870099vsg.11
 for <grub-devel@gnu.org>; Fri, 13 May 2022 16:13:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=wUA/O/16uTIdQjMGx8sq+adxEoSsooZq5xjQ6Szp+sE=;
 b=ppK7my8n50fZ4AI+aG6kMd0MlyUTL5KHVXW+VJNRdRWncZprduVfBYTPnDFWlnLa4T
 VrFJKU7DILyz/nlHBSuP0repJXpNJWomY+oTmAQyfm3kLK6WYP6M8aygSg92sA7ShvI8
 d6vu00fIxGFv+1tLp6wlRKcB69wOHuQrrKCmW4f5HqBeEGG2oxrcoAht4BmSw4dk6aUW
 AFZnnUJTnj7tr1Lg/YCRX8+mkghaBvk7AYT6AwjB3srJiHUgxj8KO7GqXfDhnowfhuqJ
 oNz407UpkOkOFlZ4RYzyqd5yjRWuinAMHe7qVmCuND1F4m2iIZ5lrGVTxb6/3eCk78qy
 uFuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=wUA/O/16uTIdQjMGx8sq+adxEoSsooZq5xjQ6Szp+sE=;
 b=cPnpvvon6/GpgVfHKp35uwVm7zg83OHYjQwa/8rDMk6SesqoMhSsyVBNnuak2xTH6T
 ZU44U4cwQ3oFctb2xazU/ZM5CitzSZYkT91X1G9bVuUUfJshQ8vNLrXqskibMhcGGLXp
 /9InCJVkY0F6XC86atTISXsKMoOv6eLXXQYSWTyIuev2oSsSYt/3TZW9u5DHehXJTzH2
 PigfWMXhikGY0NMbSq78CjlrSxx3IlqSx0IE7uMryRM4ZW45W4oa9nNUtMHl0NQfhe4c
 sE5DrFR5pt8r5061DgN2cJQWzIXYfuvtSruxiZuy8Mz2pMneghyfjbs4+MRlFyYdTm8s
 zN7w==
X-Gm-Message-State: AOAM531PecwEm6d08F8bi9L6csml0hDUIyhvDmftmYfRF871n3NoT0Pq
 S3nJfaYps7FuubLtb+4ibHe0myC67PfsvVGY
X-Google-Smtp-Source: ABdhPJzDbYcGPdvkM2iKW9GQ1Pl06enYPV/YgbU66I56/TY5eJwX4XBEFggRURLbqkcry6BK0UPoKg==
X-Received: by 2002:a67:d803:0:b0:32d:47ca:c83e with SMTP id
 e3-20020a67d803000000b0032d47cac83emr3621697vsj.81.1652483604074; 
 Fri, 13 May 2022 16:13:24 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 129-20020a1f1387000000b0034e6f1fd067sm423865vkt.49.2022.05.13.16.13.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 May 2022 16:13:23 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Peter Jones <pjones@redhat.com>, Robbie Harwood <rharwood@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 08/15] gdb: Remove Perl dependency for GRUB GDB script
Date: Fri, 13 May 2022 18:12:41 -0500
Message-Id: <5afdb8b08ee1a1b01c1e0dd3a721476d94ea884d.1652482822.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1652482822.git.development@efficientek.com>
References: <cover.1652482822.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2e;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe2e.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 13 May 2022 23:13:27 -0000

Remove gmodule.pl and rewrite as a shell function in gdb_helper.sh.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/Makefile.core.def |  6 ------
 grub-core/gdb_grub.in       |  4 ++--
 grub-core/gdb_helper.sh.in  | 41 +++++++++++++++++++++++++++++++++++++
 grub-core/gmodule.pl.in     | 30 ---------------------------
 4 files changed, 43 insertions(+), 38 deletions(-)
 delete mode 100644 grub-core/gmodule.pl.in

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 574afa50c..726f51be7 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -18,12 +18,6 @@ transform_data = {
   common = modinfo.sh.in;
 };
 
-transform_data = {
-  installdir = platform;
-  name = gmodule.pl;
-  common = gmodule.pl.in;
-};
-
 transform_data = {
   installdir = platform;
   name = gdb_helper.sh;
diff --git a/grub-core/gdb_grub.in b/grub-core/gdb_grub.in
index 7891c6c07..eb4f7041b 100644
--- a/grub-core/gdb_grub.in
+++ b/grub-core/gdb_grub.in
@@ -1,6 +1,6 @@
 ###
 ### Load debuging information about GNU GRUB 2 modules into GDB
-### automatically. Needs readelf, Perl and gmodule.pl script
+### automatically. Needs readelf, objdump and gdb_helper.sh script
 ###
 ### Has to be launched from the writable and trusted
 ### directory containing *.image and *.module
@@ -63,7 +63,7 @@ end
 # Generate and execute GDB commands and delete temporary files
 # afterwards
 define match_and_load_symbols
-	shell perl gmodule.pl <.segments.tmp >.loadsym.gdb
+	shell sh gdb_helper.sh gen_module_loadsym <.segments.tmp >.loadsym.gdb
 	source .loadsym.gdb
 	shell rm -f .segments.tmp .loadsym.gdb
 end
diff --git a/grub-core/gdb_helper.sh.in b/grub-core/gdb_helper.sh.in
index b37d5adfc..1eaa976fb 100644
--- a/grub-core/gdb_helper.sh.in
+++ b/grub-core/gdb_helper.sh.in
@@ -21,6 +21,21 @@ exp() {
   echo $RES
 }
 
+get_section_names() {
+  readelf -SW "$1" | tail -n +5 | \
+    while read LINE; do
+      LINE=${LINE#*\[??*\] }
+      NAME=${LINE%% *}
+      echo -n "${NAME:-<NULL>} "
+    done
+}
+
+get_word() {
+  i=$2
+  ( set -- $1; eval echo "\${$i}"; )
+}
+
+
 # Loading symbols is complicated by the fact that kernel.exec is an ELF
 # ELF binary, but the UEFI runtime is PE32+. All the data sections of
 # the ELF binary are concatenated (accounting for ELF section alignment)
@@ -50,6 +65,32 @@ gen_kernel_exec_loadsym() {
     done
 }
 
+# Generate GDB commands, that load symbols for specified modules from stdin,
+# with proper section relocations.
+gen_module_loadsym() {
+  while read NAME SECTIONMAP; do
+    echo -n "add-symbol-file $NAME.module"
+    (
+      SECNAMES=$(get_section_names "$NAME.mod")
+
+      set -- $SECTIONMAP
+      while [ "$#" -gt 0 ]; do
+	SECIDX=$1
+	SECADDR=$2
+	SECNAME=$(get_word "$SECNAMES" $((${SECIDX}+1)))
+	shift; shift
+
+	if [ "$SECNAME" = ".text" ]; then
+	  echo -n " ${SECADDR}"
+	else
+	  echo -n " -s ${SECNAME} ${SECADDR}"
+	fi
+      done
+    )
+    echo
+  done
+}
+
 if type "$1" 2>/dev/null | grep -q 'is a shell function'; then
   if [ "x${GRUB_GDB_TRACE}" = "xy" ]; then
     exec 2>>gdb_helper.trace
diff --git a/grub-core/gmodule.pl.in b/grub-core/gmodule.pl.in
deleted file mode 100644
index 78aa1e64e..000000000
--- a/grub-core/gmodule.pl.in
+++ /dev/null
@@ -1,30 +0,0 @@
-###
-### Generate GDB commands, that load symbols for specified module,
-### with proper section relocations. See .gdbinit
-###
-### $Id: gmodule.pl,v 1.2 2006/05/14 11:38:42 lkundrak Exp lkundrak $
-### Lubomir Kundrak <lkudrak@skosi.org>
-###
-
-use strict;
-
-while (<>) {
-	my ($name, %sections) = split;
-
-	print "add-symbol-file $name.module";
-
-	open (READELF, "readelf -S $name.mod |") or die;
-	while (<READELF>) {
-		/\[\s*(\d+)\]\s+(\.\S+)/ or next;
-
-		if ($2 eq '.text') {
-			print " $sections{$1}";
-			next;
-		}
-
-		print " -s $2 $sections{$1}"
-			if ($sections{$1} ne '0x0' and $sections{$1} ne '');
-	};
-	close (READELF);
-	print "\n";
-}
-- 
2.34.1


