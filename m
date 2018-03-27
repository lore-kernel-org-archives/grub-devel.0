Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f0hmK-0007Xa-Jb
	for mharc-grub-devel@gnu.org; Tue, 27 Mar 2018 02:08:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43638)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f0hmH-0007Ua-3P
	for grub-devel@gnu.org; Tue, 27 Mar 2018 02:08:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f0hmG-0005qM-0w
	for grub-devel@gnu.org; Tue, 27 Mar 2018 02:08:13 -0400
Received: from mail-io0-x241.google.com ([2607:f8b0:4001:c06::241]:35336)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1f0hmF-0005q6-S4
	for grub-devel@gnu.org; Tue, 27 Mar 2018 02:08:11 -0400
Received: by mail-io0-x241.google.com with SMTP id e7so26125220iof.2
	for <grub-devel@gnu.org>; Mon, 26 Mar 2018 23:08:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:subject:date:message-id:in-reply-to:references:in-reply-to
	:references; bh=+jzqlHocfv41Oc3DtElYf9hOoUaTldEgAQu+jXpTqIo=;
	b=HIUsYMRDYx2SkgU2Mxb6Cxvuop41dZAXYoKxIDBw6gZ4TEfh/Xq7lz9uDWdoM3Gj+O
	gyhq7TBzaijUuLEkRVare5A4mT/hY03AHofUpMzy8zBJ2mKu6Lb5M5syc/2jK+1JGq8x
	spyCMDTU7J97JUY6ZfR30EhQ8AlpyAh5Y/Wdvgf7vf4f6qecB8WvoWmvjTZMOIIEgx0N
	+miHj3D1JjER9eDgWSxIpMcpLsnj5mpQezP3wnRQ5i1mBqmLOIe16dM51GBTvfGUh0ly
	krTIO8/nUZX3WRWbQXyD4OKceVV2JOJyKLVcfwq9hTSiqGpYvCqrfJt1Ar+Ni5kRnUqs
	uWNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:subject:date:message-id:in-reply-to
	:references:in-reply-to:references;
	bh=+jzqlHocfv41Oc3DtElYf9hOoUaTldEgAQu+jXpTqIo=;
	b=rKJKprtaE45iWqIhU5i+Q35RXVmtuD0L/2arO6Wbjp8U8BDS9qdXEGyon8h+MwBI1S
	CnARA/ytIEolTI6AGZFMnNvj9f3dr/US5Vewb9uQrfsIEEEW+yC3He3XIMylgRhNIm+X
	3WyiJooFnUh8bCuI4ha3bzFiwf3fjhi4yq9idPE3U1gqh2C2GQ29xk5xRwZLfyiXYsHP
	tp0YwNgKqojBHbvYsOqW3a492HFNEPDmb/M2LT75awu6NQcWqemAFpEZjdrH9ONrg72E
	16plaUeZWOlijzBOm9ypxqJcueXGlkeh5NSpOEDoJeuqW/ALNLPAVHIWfNbXR6MaqI6j
	vFxA==
X-Gm-Message-State: AElRT7G+E54LR2kaYNyViDQagV9u/Ha0lIGx+AtT/Ok/3eVvS089gA0B
	NEZVSzm2VmKyA3UOwaRUmF8rhw==
X-Google-Smtp-Source: AG47ELv6AQ0yaOp7rJ9tT5uzmR58bTwRvb1DlpweO/5kFSkkJP1FPINgt3cZ/jgUlJZ2UWFxWeykjw==
X-Received: by 10.107.63.131 with SMTP id m125mr41564738ioa.219.1522130890864; 
	Mon, 26 Mar 2018 23:08:10 -0700 (PDT)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	t24sm275493iob.41.2018.03.26.23.08.09 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 26 Mar 2018 23:08:09 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Subject: [GRUB PARTUUID PATCH V7 4/4] Update grub script template files
Date: Mon, 26 Mar 2018 23:07:59 -0700
Message-Id: <27d573da943ba8920e440fbc822b4b27dd681ecd.1522128915.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.16.3
In-Reply-To: <cover.1522128915.git.nvinson234@gmail.com>
References: <cover.1522128915.git.nvinson234@gmail.com>
In-Reply-To: <cover.1522128915.git.nvinson234@gmail.com>
References: <cover.1522128915.git.nvinson234@gmail.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4001:c06::241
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
X-List-Received-Date: Tue, 27 Mar 2018 06:08:14 -0000

Update grub-mkconfig.in and 10_linux.in to support grub-probe's new
partuuid target.  Update grub.texi documenation.

Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
---
 docs/grub.texi          |  9 +++++++++
 util/grub-mkconfig.in   |  3 +++
 util/grub.d/10_linux.in | 12 +++++++++---
 3 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 65b4bbeda..019ce5d03 100644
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
+filesystem by its filesystem UUID or device name is inappropriate.  However,
+this option is only supported in Linux kernel versions 2.6.37 (3.10 for systems
+using the MSDOS partition scheme) or newer.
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
2.16.3


