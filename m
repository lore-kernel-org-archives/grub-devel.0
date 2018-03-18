Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1exddP-0006YV-8J
	for mharc-grub-devel@gnu.org; Sun, 18 Mar 2018 15:06:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33142)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1exddL-0006Vy-W9
	for grub-devel@gnu.org; Sun, 18 Mar 2018 15:06:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1exddK-0007z6-St
	for grub-devel@gnu.org; Sun, 18 Mar 2018 15:06:19 -0400
Received: from mail-pg0-x243.google.com ([2607:f8b0:400e:c05::243]:39178)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1exddK-0007yk-MR
	for grub-devel@gnu.org; Sun, 18 Mar 2018 15:06:18 -0400
Received: by mail-pg0-x243.google.com with SMTP id a19so249826pgw.6
	for <grub-devel@gnu.org>; Sun, 18 Mar 2018 12:06:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:subject:date:message-id:in-reply-to:references:in-reply-to
	:references; bh=XDS+7crbRC98SBpHbq56ULFki3Gbkttklre9Kq8pqRI=;
	b=tb6uXT8u4wY8BxtAhT55h4lzpJ+QPdHxsSsHrdtUly2oCnbr7IHMPUOEnP04HN3klF
	g8q+Q5d6ATtfstIu6sB1UwRf8P/9f6p/+g5CBjGx1p7LYvsvfrKTdoF0YRZzavHdIrR2
	PQ8M93PCJgn1aahJU1knokR8iKkqMkz8zqHr2n7gLkYHTq5lW3mXZnGqxGX9NQSUgTTU
	DbeL588mbtEcPkBne7KhpohNK0SiPvnoyoUS33URJ44aclSBtwPw0CyZR/L7bpgPH3Rj
	RNY6Dv2/0x2t56JV7jUu8czAowy1UpPbtGuNnDASe8sBLaFQZ97NRutNTFAZg4XUArip
	Ebug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:subject:date:message-id:in-reply-to
	:references:in-reply-to:references;
	bh=XDS+7crbRC98SBpHbq56ULFki3Gbkttklre9Kq8pqRI=;
	b=Ac3w50H4o0QCRVhNWLUolgOGdtf13ZlUIsTUu/MPErb6t+rv09K/hLS9TMVSXp+jh5
	uUV87GQTFAtgL6Cs1QKdrQgd8fVzXmYPb9ZBKqd5qZjK8jLmJE3t3gK/fatUcyWTfngs
	9cCKhyOphDj1IZDXArF8j1IkSfu/Cpo1EZ9thYmNX1e2ACJ9y4f0vptSn+VRIuOjprg3
	JKmYv6ncd2aiyV7oZgE8AG7XANnSLDEIuv6mWJ+bBwczPo03h24ttcx7qnDJuzdPQBwM
	5jnYyjgXymHrhm+DkHQJVkDc2anh8uNFoYbdRR3Sen8Gi87LAVYV9zpxP1z/xMq4XBCR
	gLMg==
X-Gm-Message-State: AElRT7EFjPTh5EKCproxYPBqA8Jm7MEARX0Yrxyk4X3pGQB703adWS+F
	bW9eOGzlIyY3D+o4N6d69SbxAw==
X-Google-Smtp-Source: AG47ELtpWA/pMTTcP9tcIGZcFLHBvx0AOGbjsx8lgiVlmMGJYHOMc/0nrQPYvoIv/sGZ/I2oKDrzRQ==
X-Received: by 10.101.88.130 with SMTP id d2mr7077617pgu.383.1521399977243;
	Sun, 18 Mar 2018 12:06:17 -0700 (PDT)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	188sm18706437pfe.93.2018.03.18.12.06.15 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 18 Mar 2018 12:06:15 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Subject: [GRUB PARTUUID PATCH V6 4/4] Update grub script template files
Date: Sun, 18 Mar 2018 12:06:03 -0700
Message-Id: <5924a868861ba81b76bf71b4e39503669e8d7dad.1521398887.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.16.2
In-Reply-To: <cover.1521398887.git.nvinson234@gmail.com>
References: <cover.1521398887.git.nvinson234@gmail.com>
In-Reply-To: <cover.1521398887.git.nvinson234@gmail.com>
References: <cover.1521398887.git.nvinson234@gmail.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c05::243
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
X-List-Received-Date: Sun, 18 Mar 2018 19:06:21 -0000

Update grub-mkconfig.in and 10_linux.in to support grub-probe's new
partuuid target.  Update grub.texi documenation.

Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
---
 docs/grub.texi          |  9 +++++++++
 util/grub-mkconfig.in   |  3 +++
 util/grub.d/10_linux.in | 12 +++++++++---
 3 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 65b4bbeda..b6a44eb6b 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -1424,6 +1424,15 @@ the Linux kernel, using a @samp{root=UUID=...} kernel parameter.  This is
 usually more reliable, but in some cases it may not be appropriate.  To
 disable the use of UUIDs, set this option to @samp{true}.
 
+@item GRUB_ENABLE_LINUX_PARTUUID
+Setting this option to @samp{true} changes the behavior of
+@command{grub-mkconfig} so that it identifies the device containing the root
+filesystem by the partition UUID via the @samp{root=PARTUUID=...} kernel
+parameter.  This is desirable for Linux systems where identifying the root
+filesystem by its filesystem UUID or device name is imappropriate.  However,
+this option is only supported in Linux kernel versions least 2.6.37 (3.10 for
+systems using the MSDOS partition scheme) or newer.
+
 @item GRUB_DISABLE_RECOVERY
 If this option is set to @samp{true}, disable the generation of recovery
 mode menu entries.
diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
index 35ef583b0..9a1f92bdf 100644
--- a/util/grub-mkconfig.in
+++ b/util/grub-mkconfig.in
@@ -134,6 +134,7 @@ fi
 # Device containing our userland.  Typically used for root= parameter.
 GRUB_DEVICE="`${grub_probe} --target=device /`"
 GRUB_DEVICE_UUID="`${grub_probe} --device ${GRUB_DEVICE} --target=fs_uuid 2> /dev/null`" || true
+GRUB_DEVICE_PARTUUID="`${grub_probe} --device ${GRUB_DEVICE} --target=partuuid 2> /dev/null`" || true
 
 # Device containing our /boot partition.  Usually the same as GRUB_DEVICE.
 GRUB_DEVICE_BOOT="`${grub_probe} --target=device /boot`"
@@ -188,6 +189,7 @@ if [ "x${GRUB_ACTUAL_DEFAULT}" = "xsaved" ] ; then GRUB_ACTUAL_DEFAULT="`"${grub
 # override them.
 export GRUB_DEVICE \
   GRUB_DEVICE_UUID \
+  GRUB_DEVICE_PARTUUID \
   GRUB_DEVICE_BOOT \
   GRUB_DEVICE_BOOT_UUID \
   GRUB_FS \
@@ -223,6 +225,7 @@ export GRUB_DEFAULT \
   GRUB_TERMINAL_OUTPUT \
   GRUB_SERIAL_COMMAND \
   GRUB_DISABLE_LINUX_UUID \
+  GRUB_ENABLE_LINUX_PARTUUID \
   GRUB_DISABLE_RECOVERY \
   GRUB_VIDEO_BACKEND \
   GRUB_GFXMODE \
diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
index faedf74e1..53de33bea 100644
--- a/util/grub.d/10_linux.in
+++ b/util/grub.d/10_linux.in
@@ -45,12 +45,18 @@ esac
 
 # btrfs may reside on multiple devices. We cannot pass them as value of root= parameter
 # and mounting btrfs requires user space scanning, so force UUID in this case.
-if [ "x${GRUB_DEVICE_UUID}" = "x" ] || [ "x${GRUB_DISABLE_LINUX_UUID}" = "xtrue" ] \
-    || ! test -e "/dev/disk/by-uuid/${GRUB_DEVICE_UUID}" \
+if [ "x${GRUB_DEVICE_UUID}" = "x" ] && [ "x${GRUB_DEVICE_PARTUUID}" = "x" ] \
+    || [ "x${GRUB_DISABLE_LINUX_UUID}" = "xtrue" ] \
+    || ( ! test -e "/dev/disk/by-uuid/${GRUB_DEVICE_UUID}" \
+        && ! test -e "/dev/disk/by-partuuid/${GRUB_DEVICE_PARTUUID}" ) \
     || ( test -e "${GRUB_DEVICE}" && uses_abstraction "${GRUB_DEVICE}" lvm ); then
   LINUX_ROOT_DEVICE=${GRUB_DEVICE}
-else
+elif [ "x${GRUB_ENABLE_LINUX_PARTUUID}" != "xtrue" ] \
+    || [ "x${GRUB_DEVICE_PARTUUID}" = "x" ] \
+    || ! test -e "/dev/disk/by-partuuid/${GRUB_DEVICE_PARTUUID}"; then
   LINUX_ROOT_DEVICE=UUID=${GRUB_DEVICE_UUID}
+else
+  LINUX_ROOT_DEVICE=PARTUUID=${GRUB_DEVICE_PARTUUID}
 fi
 
 case x"$GRUB_FS" in
-- 
2.16.2


