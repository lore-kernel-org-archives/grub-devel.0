Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f4xG9-0006N0-V0
	for mharc-grub-devel@gnu.org; Sat, 07 Apr 2018 19:28:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40354)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f4xG4-0006GW-Pz
	for grub-devel@gnu.org; Sat, 07 Apr 2018 19:28:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f4xG3-0003Oj-I7
	for grub-devel@gnu.org; Sat, 07 Apr 2018 19:28:32 -0400
Received: from mail-pl0-x233.google.com ([2607:f8b0:400e:c01::233]:42857)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1f4xG3-0003OF-BD
	for grub-devel@gnu.org; Sat, 07 Apr 2018 19:28:31 -0400
Received: by mail-pl0-x233.google.com with SMTP id t20-v6so8626ply.9
	for <grub-devel@gnu.org>; Sat, 07 Apr 2018 16:28:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:subject:date:message-id:in-reply-to:references:in-reply-to
	:references; bh=q2T5kcOy0A6T05SlLmQyFAALKGDycrb+gLohN7tI1cA=;
	b=KWoHhPUD5KBtQlNUMPtU4Apfj8zlS33vZtt/woqt+JfpoU7G/GlXWoQ1BcTUN70H7g
	m2ZQgvI1AT4PnJYfYO0WnhFoPzeOSGfCzvooWzUY1pGYH3BsUowmK/CI68gcIRSpBqYM
	dAIMYazQ+gmyyEoyvULLEi+1Ipvwf1leDJzgl/g05WFYo/7dwg23VfpzZgWYJCc96P3s
	BryoFV8Mw0YeS0wqboDXbs7wd5sNDtsVUP9prGaXl9c1PVUA3vLQ0d+dWpHEnWU4/au/
	CvMf/OpDz7V5xOn1ffUO6mw9XAPEXnDpKE7cc97T/PY2iktYCguhbXGXrhUNPXjpha6v
	+sRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:subject:date:message-id:in-reply-to
	:references:in-reply-to:references;
	bh=q2T5kcOy0A6T05SlLmQyFAALKGDycrb+gLohN7tI1cA=;
	b=pDf2ZE5cupx5nKGHOfHtNuTl1DmxX/XNnoSkVTdiBz1mB3h+sdPYyK1n8g4bVqrXIE
	XE5tNuM5EwJ+S6vPG/KAwvLJGykJmCknVYOUbG39l3opKqdNJaQhjJWbW4f9iJvtKbGm
	4GRDPq1lCVX83F3+4y3bJUGwzC8HiUiemwh0O6Gz1h9io9xYkxk/2ElpdCGvN8+UdcTy
	LtXlJFpV8/EAGR+89JfcrKvsyZUtA+u/6/+FH6PTgEgyfmnZ8VMXGbVw6hwkr7pBpB/n
	fF/I0Zn+x9ww9sg7bKJz/l6oOqEbKE4J+Mvcs8+uDbX2z596tFLZmh6InKag6yLBF+1y
	/lUw==
X-Gm-Message-State: ALQs6tBp0JOLyI0BMpN7n8+4vAlpOOEFI4rxCoAdLz70U6Ruo0gjgWdG
	1ClJ0jhxAADEZebIahVvqnFdiA==
X-Google-Smtp-Source: AIpwx49f/WOMGK9CklcbhOB6Uj2bRzzGF6OWPeCP8TmeaJLbk4R8JcxHJQ+kw1xSkIy+1t6IQRjYig==
X-Received: by 2002:a17:902:8f8b:: with SMTP id
	z11-v6mr10337646plo.8.1523143709957; 
	Sat, 07 Apr 2018 16:28:29 -0700 (PDT)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	85sm26092944pfz.155.2018.04.07.16.28.28 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 07 Apr 2018 16:28:28 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Subject: [GRUB PARTUUID PATCH V9 4/5] Update grub script template files
Date: Sat,  7 Apr 2018 16:28:13 -0700
Message-Id: <215c48d12d36aec6c8c2c48a4be325fc743d764c.1523131110.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.17.0
In-Reply-To: <cover.1523131110.git.nvinson234@gmail.com>
References: <cover.1523131110.git.nvinson234@gmail.com>
In-Reply-To: <cover.1523131110.git.nvinson234@gmail.com>
References: <cover.1523131110.git.nvinson234@gmail.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c01::233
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
X-List-Received-Date: Sat, 07 Apr 2018 23:28:34 -0000

Update grub-mkconfig.in and 10_linux.in to support grub-probe's new
partuuid target.  Update grub.texi documentation.  The following table
shows how GRUB_DISABLE_LINUX_UUID, GRUB_DISABLE_LINUX_PARTUUID, and
initramfs detection interact:

Initramfs  GRUB_DISABLE_LINUX_PARTUUID  GRUB_DISABLE_LINUX_UUID  Linux Root
detected   Set                          Set                      ID Method

False      False                        False                    part UUID
False      False                        True                     part UUID
False      True                         False                    dev name
False      True                         True                     dev name
True       False                        False                    fs UUID
True       False                        True                     part UUID
True       True                         False                    fs UUID
True       True                         True                     dev name

Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
---
 docs/grub.texi          | 10 ++++++++++
 util/grub-mkconfig.in   |  3 +++
 util/grub.d/10_linux.in | 18 +++++++++++++++---
 3 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 65b4bbeda..06f0afe45 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -1424,6 +1424,16 @@ the Linux kernel, using a @samp{root=UUID=...} kernel parameter.  This is
 usually more reliable, but in some cases it may not be appropriate.  To
 disable the use of UUIDs, set this option to @samp{true}.
 
+@item GRUB_DISABLE_LINUX_PARTUUID
+If @command{grub-mkconfig} cannot identify the root filesystem via its
+universally-unique indentifier (UUID), @command{grub-mkconfig} will use the UUID
+of the partition containing the filesystem to identify the root filesystem to
+the Linux kernel via a @samp{root=PARTUUID=...} kernel parameter.  This is not
+as reliable as using the filesystem UUID, but is more reliable than using the
+Linux device names.  When enabled, this option requires the Linux kernel version
+to be greater than 2.6.37 (3.10 for systems using the MSDOS partition scheme) or
+newer.  To disable the use of partition UUIDs, set this option to @samp{true}.
+
 @item GRUB_DISABLE_RECOVERY
 If this option is set to @samp{true}, disable the generation of recovery
 mode menu entries.
diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
index 35ef583b0..33332360e 100644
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
+  GRUB_DISABLE_LINUX_PARTUUID \
   GRUB_DISABLE_RECOVERY \
   GRUB_VIDEO_BACKEND \
   GRUB_GFXMODE \
diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
index faedf74e1..6916f1841 100644
--- a/util/grub.d/10_linux.in
+++ b/util/grub.d/10_linux.in
@@ -45,10 +45,16 @@ esac
 
 # btrfs may reside on multiple devices. We cannot pass them as value of root= parameter
 # and mounting btrfs requires user space scanning, so force UUID in this case.
-if [ "x${GRUB_DEVICE_UUID}" = "x" ] || [ "x${GRUB_DISABLE_LINUX_UUID}" = "xtrue" ] \
-    || ! test -e "/dev/disk/by-uuid/${GRUB_DEVICE_UUID}" \
+if ( [ "x${GRUB_DEVICE_UUID}" = "x" ] && [ "x${GRUB_DEVICE_PARTUUID}" = "x" ) \
+    || ( [ "x${GRUB_DISABLE_LINUX_UUID}" = "xtrue" ] \
+	&& [ "x${GRUB_DISABLE_LINUX_PARTUUID}" = "xtrue" ] ) \
+    || ( ! test -e "/dev/disk/by-uuid/${GRUB_DEVICE_UUID}" \
+	&& ! test -e "/dev/disk/by-partuuid/${GRUB_DEVICE_PARTUUID}" ) \
     || ( test -e "${GRUB_DEVICE}" && uses_abstraction "${GRUB_DEVICE}" lvm ); then
   LINUX_ROOT_DEVICE=${GRUB_DEVICE}
+elif [ "x${GRUB_DEVICE_UUID}" = "x" ] \
+    || [ "x${GRUB_DISABLE_LINUX_UUID}" = "xtrue" ]; then
+  LINUX_ROOT_DEVICE=PARTUUID=${GRUB_DEVICE_PARTUUID}
 else
   LINUX_ROOT_DEVICE=UUID=${GRUB_DEVICE_UUID}
 fi
@@ -242,7 +248,13 @@ while [ "x$list" != "x" ] ; do
   if test -z "${initramfs}" && test -z "${initrd_real}" ; then
     # "UUID=" and "ZFS=" magic is parsed by initrd or initramfs.  Since there's
     # no initrd or builtin initramfs, it can't work here.
-    linux_root_device_thisversion=${GRUB_DEVICE}
+    if [ "x${GRUB_DEVICE_PARTUUID}" = "x" ] \
+	|| [ "x${GRUB_DISABLE_LINUX_PARTUUID}" = "xtrue" ]; then
+
+	linux_root_device_thisversion=${GRUB_DEVICE}
+    else
+	linux_root_device_thisversion=PARTUUID=${GRUB_DEVICE_PARTUUID}
+    fi
   fi
 
   if [ "x$is_top_level" = xtrue ] && [ "x${GRUB_DISABLE_SUBMENU}" != xy ]; then
-- 
2.16.3


