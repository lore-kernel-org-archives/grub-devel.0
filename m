Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d9wLj-0001IJ-W0
	for mharc-grub-devel@gnu.org; Sun, 14 May 2017 12:26:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45368)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1d9wLh-0001GM-GJ
	for grub-devel@gnu.org; Sun, 14 May 2017 12:26:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1d9wLg-0003cG-D4
	for grub-devel@gnu.org; Sun, 14 May 2017 12:26:25 -0400
Received: from mail-pf0-x244.google.com ([2607:f8b0:400e:c00::244]:35419)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1d9wLg-0003bc-8E
	for grub-devel@gnu.org; Sun, 14 May 2017 12:26:24 -0400
Received: by mail-pf0-x244.google.com with SMTP id u26so12768291pfd.2
	for <grub-devel@gnu.org>; Sun, 14 May 2017 09:26:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:in-reply-to:references
	:in-reply-to:references;
	bh=pk8hjM5Gx9A1LC3YyL1xsrnT0enTdOT9HND9XnUEJ2c=;
	b=T80dgLwp4D6dQugIR5x9BYHP5/PQnSkn+UKNyKdJlrYs4jYAhuBPSRHmucbMqkSERF
	XcJPg9+evLvVALxsvrtPyCL9PYefvZG6EC4upc8S17F9oUU4nMKEXC4pyYV42G5Uv0GD
	KWERSYGIAfAnas5s1eVU2+A7UB1A9bUUxULFXquCC8bFdLyZMo2vUocBWIR6DZv58MIs
	9R8YrXk3eOoFlTtWDVCRBLk7IrnmccI1bSG+0OV/CA5ZlzioMHz0ECDyFIPA2fqHk2sw
	43Voyd9dZQPeVvfTkg37fOjlFfUYO2BgejZUWFccacMneerivrde7ZcxDKnUwGgLCDYD
	zFow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references:in-reply-to:references;
	bh=pk8hjM5Gx9A1LC3YyL1xsrnT0enTdOT9HND9XnUEJ2c=;
	b=d1jpNyaalE/CdvokcmKOAQCULWoGxI5oUt3FCRyZlzjA59S0c4qzXrQR1+RikFRtbE
	1U1lUxjrchJxp/jRVyav9JiDPKq8+7P5Qa/c2y5FBOK1dL+XFIeQkD1KioK2sBphU4O1
	+RaCFewBpovIQJqK+epaLwVwCxuKvaqG5U0ZHhTjY6yo0FGH5HhBgqrIS4W70fQavhpJ
	4RbNMcRmuP7BCSo4qi9qspTImGqjgDZ3dtQowzJ5OOz0ZgUQbTOytVMuGmL5SRG5Gu0L
	gTMQX8/L8zNDRV4SklY5kS7pM0uVYZgGcJElGWMuiGoN0Sq9y7uZy1z0HAEZq23JGbNE
	vdmA==
X-Gm-Message-State: AODbwcCeF7vIBaV7rdRfJ/1PcpR7M48ItyrCIUpdKrC2vx9hUOrzvnIU
	id1iHCWtBI28q4PK
X-Received: by 10.84.194.165 with SMTP id h34mr2848153pld.65.1494779182916;
	Sun, 14 May 2017 09:26:22 -0700 (PDT)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	s18sm16060921pfi.16.2017.05.14.09.26.21
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 14 May 2017 09:26:21 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: skenton@ou.edu
Subject: [GRUB PARTUUID PATCH V4 3/3] Update grub script template files
Date: Sun, 14 May 2017 09:26:13 -0700
Message-Id: <223451a1c68c8e44b81b0d281cdfb85227aeb502.1494742247.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.13.0
In-Reply-To: <cover.1494742247.git.nvinson234@gmail.com>
References: <cover.1494742247.git.nvinson234@gmail.com>
In-Reply-To: <cover.1494742247.git.nvinson234@gmail.com>
References: <cover.1494742247.git.nvinson234@gmail.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c00::244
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
X-List-Received-Date: Sun, 14 May 2017 16:26:26 -0000

Update grub-mkconfig.in and 10_linux.in to support grub-probe's new
partuuid target.  Update grub.texi documenation.
---
 docs/grub.texi          | 13 +++++++++++++
 util/grub-mkconfig.in   |  3 +++
 util/grub.d/10_linux.in | 13 +++++++++++--
 3 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index e935af33e..289b202df 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -1405,6 +1405,19 @@ the Linux kernel, using a @samp{root=UUID=...} kernel parameter.  This is
 usually more reliable, but in some cases it may not be appropriate.  To
 disable the use of UUIDs, set this option to @samp{true}.
 
+@item GRUB_ENABLE_LINUX_PARTUUID
+Normally, when @command{grub-mkconfig} sets the @samp{root=UUID=...} kernel
+parameter, it selects a filesystem UUID.  This works well for Linux systems that
+boot using an initramfs as most implementations support mounting the root
+filesystem this way.  However for Linux systems that do not boot using an
+initramfs, @command{grub-mkconfig} defaults to setting the @samp{root=...}
+kernel parameter to the device name containing the root filesystem.  Setting
+this option to @samp{true} changes the behavior of @command{grub-mkconfig} so
+that it identifies the device containing the root filesystem by the partition
+UUID.  In order to use the @samp{root=PARTUUID=...} kernel parameter, the Linux
+kernel version must be at least 2.6.37 (3.10 for systems using the MSDOS
+partition scheme).
+
 @item GRUB_DISABLE_RECOVERY
 If this option is set to @samp{true}, disable the generation of recovery
 mode menu entries.
diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
index f8496d28b..30ead59e1 100644
--- a/util/grub-mkconfig.in
+++ b/util/grub-mkconfig.in
@@ -134,6 +134,7 @@ fi
 # Device containing our userland.  Typically used for root= parameter.
 GRUB_DEVICE="`${grub_probe} --target=device /`"
 GRUB_DEVICE_UUID="`${grub_probe} --device ${GRUB_DEVICE} --target=fs_uuid 2> /dev/null`" || true
+GRUB_DEVICE_PARTUUID="`${grub_probe} --device ${GRUB_DEVICE} --target=partuuid 2> /dev/null`" || true
 
 # Device containing our /boot partition.  Usually the same as GRUB_DEVICE.
 GRUB_DEVICE_BOOT="`${grub_probe} --target=device /boot`"
@@ -182,6 +183,7 @@ if [ "x${GRUB_ACTUAL_DEFAULT}" = "xsaved" ] ; then GRUB_ACTUAL_DEFAULT="`"${grub
 # override them.
 export GRUB_DEVICE \
   GRUB_DEVICE_UUID \
+  GRUB_DEVICE_PARTUUID \
   GRUB_DEVICE_BOOT \
   GRUB_DEVICE_BOOT_UUID \
   GRUB_FS \
@@ -215,6 +217,7 @@ export GRUB_DEFAULT \
   GRUB_TERMINAL_OUTPUT \
   GRUB_SERIAL_COMMAND \
   GRUB_DISABLE_LINUX_UUID \
+  GRUB_ENABLE_LINUX_PARTUUID \
   GRUB_DISABLE_RECOVERY \
   GRUB_VIDEO_BACKEND \
   GRUB_GFXMODE \
diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
index de9044c7f..71675fac6 100644
--- a/util/grub.d/10_linux.in
+++ b/util/grub.d/10_linux.in
@@ -220,8 +220,17 @@ while [ "x$list" != "x" ] ; do
     gettext_printf "Found initrd image: %s\n" "${dirname}/${initrd}" >&2
   elif test -z "${initramfs}" ; then
     # "UUID=" and "ZFS=" magic is parsed by initrd or initramfs.  Since there's
-    # no initrd or builtin initramfs, it can't work here.
-    linux_root_device_thisversion=${GRUB_DEVICE}
+    # no initrd or builtin initramfs, it can't work here.  However, if
+    # GRUB_DEVICE_PARTUUID is not empty we can use that here if
+    # GRUD_DISABLE_LINUX_UUID is not set to true and GRUB_ENABLE_LINUX_PARTUUID
+    # is set to true.
+    if [ "x${GRUB_DISABLE_LINUX_UUID}" != "xtrue" ] \
+        && [ "x${GRUB_DEVICE_PARTUUID}" != "x" ]    \
+        && [ "x${GRUB_ENABLE_LINUX_PARTUUID}" = "xtrue" ] ; then
+        linux_root_device_thisversion="PARTUUID=${GRUB_DEVICE_PARTUUID}"
+    else
+        linux_root_device_thisversion=${GRUB_DEVICE}
+    fi
   fi
 
   if [ "x$is_top_level" = xtrue ] && [ "x${GRUB_DISABLE_SUBMENU}" != xy ]; then
-- 
2.13.0


