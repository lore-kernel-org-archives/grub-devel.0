Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C783AE63CA5
	for <grub-devel@archiver.kernel.org>; Sun, 25 Jan 2026 13:12:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vjzu5-0002Iz-5E; Sun, 25 Jan 2026 08:11:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kalamatee@gmail.com>)
 id 1vjzBs-00075l-Na
 for grub-devel@gnu.org; Sun, 25 Jan 2026 07:26:07 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <kalamatee@gmail.com>)
 id 1vjzBn-0006wj-D2
 for grub-devel@gnu.org; Sun, 25 Jan 2026 07:26:04 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-48049955f7fso30011255e9.0
 for <grub-devel@gnu.org>; Sun, 25 Jan 2026 04:25:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1769343954; cv=none;
 d=google.com; s=arc-20240605;
 b=Ss85cixlErTvjjpTySgPivgr8eRI0yWL2srX0YInvqbmlVYzAD988IykmVJhjtCVxm
 hTdGhTbxHT5cRT/6ZxzMbLxAYv9ro2iJ5qzxz2mYYT76wGsImo4NlI40DH1iMEn+t1uD
 yUjzUsarD9du6xuFsxemAo4gGZz2jEd2AjJ1aVr8xi4pWgWHz0SnM/VhhM6CKH1susS8
 tLt8F+CppDTTfKeuJ0ufU9cV8HQzWEjvitU5XdnPPMNbBrnw75SbNbOsqjhj+MmQxgB7
 xqxp+oklGYgS+0NOy8iQRqdQoOHkTy8bRsc8lnpjroQeVKsgylGbwNeUN+Z/0C0pa5WN
 8I3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20240605; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=Ix2itoA0+Wis5vKoBOBFzWzd1SsypcfP+BYuzNKk4mI=;
 fh=dXb8IbwJZ84KrMp9q78qpPal19eqJPUE8LRa1cYSccw=;
 b=UgSMFGDI/kYg8wP6mbVN56jHqxxefydleqJhnBHJwdrSA/XMUWrCDM1qPJBfFqsSrI
 MuV5WDQJNiTnMmYVl2wMYBBtO/xjOexvgH+xtU/opIcU3BKfoMwxbr0f/ra19UBZRsFI
 HKcrMCbSCEM4erh+VRgxcdPixhpz4up0tb+SgVom+WIp0LYn7XlFjZuMZmLq77vOkxcn
 HaFoCSEp4fjsJKT/x0QkWnAMhGJdJJ25Jx42HO6vtFCiHDjYELXjjYbBn4x2PPZxxGRr
 KfeUtp0WzcHNR1TnzsFhuw3Z5D19mbVbvYZe4gBCRYyUxygCNxPq7elQV1YJLPvLkrHr
 J6lg==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1769343954; x=1769948754; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=Ix2itoA0+Wis5vKoBOBFzWzd1SsypcfP+BYuzNKk4mI=;
 b=nmkaPRdJBHNH4X7XUHzUp6mMQphIq2cqRg8qidhsRBobfAD4TakGAOET2pqNwlVOSH
 h/AE+/yo9m8+/bDlYSMANKGbveUo9NrvJaiYT6/+610TutL91pPTms1Sp/Zk0q8e5ITA
 o0SBc+suu1T6ZlI1LAtmXQC1aVLd7rJTYgvgkZT2aaMHFejPSXtvYLLtWWSFL6WrxmVc
 wD9U+GJtpuj786Ob2/YR6ogdtHptBEApPc6sKn7GmuUNZsq+MV4yTEW+Elgmjp5PJOmj
 xrpKHSqoOKKTVzzwya3wmXLCHEJMm+MfkYBv0ZDSk2rmi1HkZd2OoVuPsoUAnfCGshDk
 rROg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1769343954; x=1769948754;
 h=to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Ix2itoA0+Wis5vKoBOBFzWzd1SsypcfP+BYuzNKk4mI=;
 b=fnVMYy9OzM3lotFsiQd6EpjXMkBLQp80Iu0zZqXMYBaJI1hTQL/Yxp3dWkljjDyY1V
 ZsHx41/o5qFnh0GNhseiJ3bMt6ITVvJbfhGcSebiJ1B8kk8hx3gZFRILDFsYX7Xxsg9Y
 zneSPWxkXVzwaX8mam0MKrYDDuFQBJS14PX++TCJCImF9wCmJv9FtiCD0nv1JF9MBHBr
 ETZHTImBXJAk9fLrIMDdGcx4lzPjvfzB746ukvsJ7x0STUUVHALUsk7YOOcew4BhXb4J
 On3T2NLsXy77mptsU7D69cIYGzTW8bAYJSn6Rdpmw8JR3ok/GpOTidMlMcTzNCnvrPkQ
 HuzA==
X-Gm-Message-State: AOJu0YyAjisXQOb1CoQJDEfYwtxOzHWMbJVqUD1Tkrd5IYjtmSJj7oau
 KiEMhv34LCS6+7z2Np+MY4H7faGFDBO/I6IC5o0NgflfDKDlNhitUepq4rTI5FhC/Dbhd5/DbZE
 d9spXacTPM+5Zh+GTzwpC8GAARjmHCRRXErfs
X-Gm-Gg: AZuq6aJ+bfl+HNZf7kDoAjCVP0V/TKyUCWqyZE/ihdk3lZ9vJ7cw6G88tBSZ+O/MAOQ
 Y3/AVO41Q9xMyVqfSb3tR297Ypak9rTBmedUJahuP7tY6A9kC7OmN95sYxzoy7TZxj1U2yamAbv
 NewJU4FoD90IeYo6gpI9URQH6Ye28bZq+JC6tP1/hLUP0wbKWcZjAmmENxUHJvWXNBgcORiHg9B
 RfN1HiHe1uba1XS0iWevnKgn5Mg4U674Kmp49X4ku25ualR3z6kQ/T5ZQQ6PgdI7+SvvBVeM7qp
 cqXo3sc14RKxTfpiEygCJ8ibdmoYb868fGLCLPHYxUf/2ziFMA==
X-Received: by 2002:a05:600c:674a:b0:47d:3ffb:16c9 with SMTP id
 5b1f17b1804b1-4805cf5e6admr23731475e9.23.1769343953153; Sun, 25 Jan 2026
 04:25:53 -0800 (PST)
MIME-Version: 1.0
From: Kalamatee <kalamatee@gmail.com>
Date: Sun, 25 Jan 2026 12:25:42 +0000
X-Gm-Features: AZwV_Qhm3ubiSfK04Dxn0dOKrCU6ux8jb0Jsi88zuc4hf2CWqdK3gbzyXY_m8pY
Message-ID: <CAJWNc-5rp6tG5Zs_Az3FgbebC4s7wR8V47WSt7wGu-iHkw7=og@mail.gmail.com>
Subject: Problems compiling 2.xx for AROS.
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=kalamatee@gmail.com; helo=mail-wm1-x333.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 25 Jan 2026 08:11:21 -0500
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============1563790972223266554=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1563790972223266554==
Content-Type: multipart/alternative; boundary="000000000000d032a10649357d7e"

--000000000000d032a10649357d7e
Content-Type: text/plain; charset="UTF-8"

Hi Guys,

I have been looking to update our patches to newer Grub2 builds but am
seeing a bunch of regressions, and was wondering if they have been fixed.

# in Makefile.in, I have to now manually add " -lpthread" to _every_
xxx_LDADD line

diff -ruN grub-2.14/Makefile.in grub-2.14.aros/Makefile.in
--- grub-2.14/Makefile.in 2026-01-14 18:26:58.000000000 +0000
+++ grub-2.14.aros/Makefile.in 2026-01-14 18:26:54.000000000 +0000
@@ -3820,7 +3820,7 @@
 libgrubgcry_a_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_LIBRARY)
 grub_mkimage_SOURCES = grub-core/kern/emu/argp_common.c
grub-core/osdep/config.c grub-core/osdep/init.c util/config.c
util/grub-mkimage.c util/grub-mkimage32.c util/grub-mkimage64.c
util/mkimage.c util/resolve.c
 nodist_grub_mkimage_SOURCES =
-grub_mkimage_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBLZMA) $(LIBINTL) $(LIBDEVMAPPER)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM)
+grub_mkimage_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBLZMA) $(LIBINTL) $(LIBDEVMAPPER)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread
 grub_mkimage_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 grub_mkimage_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 grub_mkimage_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
@@ -3834,28 +3834,28 @@
 @COND_GRUB_PROTECT_TRUE@grub_protect_CCASFLAGS = $(AM_CCASFLAGS)
$(CCASFLAGS_PROGRAM)
 grub_mkrelpath_SOURCES = grub-core/kern/emu/argp_common.c
grub-core/osdep/init.c util/grub-mkrelpath.c
 nodist_grub_mkrelpath_SOURCES =
-grub_mkrelpath_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM)
+grub_mkrelpath_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread
 grub_mkrelpath_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 grub_mkrelpath_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 grub_mkrelpath_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
 grub_mkrelpath_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)
 grub_script_check_SOURCES = grub-core/kern/emu/argp_common.c
grub-core/osdep/init.c util/grub-script-check.c
 nodist_grub_script_check_SOURCES =
-grub_script_check_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS)
$(LIBNVPAIR) $(LIBGEOM)
+grub_script_check_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS)
$(LIBNVPAIR) $(LIBGEOM) -lpthread
 grub_script_check_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 grub_script_check_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 grub_script_check_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
 grub_script_check_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)
 grub_editenv_SOURCES = grub-core/osdep/compress.c grub-core/osdep/config.c
grub-core/osdep/init.c util/config.c util/editenv.c util/grub-editenv.c
util/grub-install-common.c util/grub-mkimage32.c util/grub-mkimage64.c
util/mkimage.c util/resolve.c
 nodist_grub_editenv_SOURCES =
-grub_editenv_LDADD = $(LIBLZMA) libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS)
$(LIBNVPAIR) $(LIBGEOM)
+grub_editenv_LDADD = $(LIBLZMA) libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS)
$(LIBNVPAIR) $(LIBGEOM) -lpthread
 grub_editenv_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 grub_editenv_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 grub_editenv_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
 grub_editenv_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)
 grub_mkpasswd_pbkdf2_SOURCES = grub-core/kern/emu/argp_common.c
grub-core/osdep/init.c grub-core/osdep/random.c util/grub-mkpasswd-pbkdf2.c
 nodist_grub_mkpasswd_pbkdf2_SOURCES =
-grub_mkpasswd_pbkdf2_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS)
$(LIBNVPAIR) $(LIBGEOM)
+grub_mkpasswd_pbkdf2_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS)
$(LIBNVPAIR) $(LIBGEOM) -lpthread
 grub_mkpasswd_pbkdf2_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 grub_mkpasswd_pbkdf2_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 grub_mkpasswd_pbkdf2_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
@@ -3869,161 +3869,161 @@
 @COND_APPLE_LINKER_TRUE@grub_macho2img_CCASFLAGS = $(AM_CCASFLAGS)
$(CCASFLAGS_PROGRAM)
 grub_fstest_SOURCES = grub-core/disk/host.c grub-core/kern/emu/hostfs.c
grub-core/osdep/init.c util/grub-fstest.c
 nodist_grub_fstest_SOURCES = grub_fstest_init.c
-grub_fstest_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM)
+grub_fstest_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread
 grub_fstest_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 grub_fstest_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 grub_fstest_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
 grub_fstest_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)
 @COND_GRUB_MOUNT_TRUE@grub_mount_SOURCES = grub-core/disk/host.c
grub-core/kern/emu/hostfs.c grub-core/osdep/init.c util/grub-mount.c
 @COND_GRUB_MOUNT_TRUE@nodist_grub_mount_SOURCES = grub_fstest_init.c
-@COND_GRUB_MOUNT_TRUE@grub_mount_LDADD = libgrubmods.a libgrubkern.a
libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) $(FUSE_LIBS)
+@COND_GRUB_MOUNT_TRUE@grub_mount_LDADD = libgrubmods.a libgrubkern.a
libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) $(FUSE_LIBS) -lpthread
 @COND_GRUB_MOUNT_TRUE@grub_mount_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
$(FUSE_CFLAGS)
 @COND_GRUB_MOUNT_TRUE@grub_mount_LDFLAGS = $(AM_LDFLAGS)
$(LDFLAGS_PROGRAM)
 @COND_GRUB_MOUNT_TRUE@grub_mount_CPPFLAGS = $(AM_CPPFLAGS)
$(CPPFLAGS_PROGRAM)
 @COND_GRUB_MOUNT_TRUE@grub_mount_CCASFLAGS = $(AM_CCASFLAGS)
$(CCASFLAGS_PROGRAM)
 @COND_GRUB_MKFONT_TRUE@grub_mkfont_SOURCES =
grub-core/kern/emu/argp_common.c grub-core/osdep/init.c util/grub-mkfont.c
 @COND_GRUB_MKFONT_TRUE@nodist_grub_mkfont_SOURCES =
-@COND_GRUB_MKFONT_TRUE@grub_mkfont_LDADD = libgrubmods.a libgrubkern.a
libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(FREETYPE_LIBS) $(LIBINTL)
$(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM)
+@COND_GRUB_MKFONT_TRUE@grub_mkfont_LDADD = libgrubmods.a libgrubkern.a
libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(FREETYPE_LIBS) $(LIBINTL)
$(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread
 @COND_GRUB_MKFONT_TRUE@grub_mkfont_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
$(FREETYPE_CFLAGS)
 @COND_GRUB_MKFONT_TRUE@grub_mkfont_LDFLAGS = $(AM_LDFLAGS)
$(LDFLAGS_PROGRAM)
 @COND_GRUB_MKFONT_TRUE@grub_mkfont_CPPFLAGS = $(AM_CPPFLAGS)
$(CPPFLAGS_PROGRAM) -DGRUB_MKFONT=1
 @COND_GRUB_MKFONT_TRUE@grub_mkfont_CCASFLAGS = $(AM_CCASFLAGS)
$(CCASFLAGS_PROGRAM)
 grub_probe_SOURCES = grub-core/kern/emu/argp_common.c
grub-core/osdep/init.c grub-core/osdep/ofpath.c util/grub-probe.c
util/probe.c
 nodist_grub_probe_SOURCES =
-grub_probe_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM)
+grub_probe_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread
 grub_probe_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 grub_probe_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 grub_probe_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
 grub_probe_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)
 grub_bios_setup_SOURCES = grub-core/kern/emu/argp_common.c
grub-core/lib/reed_solomon.c grub-core/osdep/blocklist.c
grub-core/osdep/init.c util/grub-setup.c util/setup_bios.c
 nodist_grub_bios_setup_SOURCES =
-grub_bios_setup_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM)
+grub_bios_setup_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread
 grub_bios_setup_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 grub_bios_setup_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 grub_bios_setup_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
-DGRUB_SETUP_FUNC=grub_util_bios_setup
 grub_bios_setup_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)
 grub_sparc64_setup_SOURCES = grub-core/kern/emu/argp_common.c
grub-core/lib/reed_solomon.c grub-core/osdep/blocklist.c
grub-core/osdep/init.c grub-core/osdep/ofpath.c util/grub-setup.c
util/setup_sparc.c
 nodist_grub_sparc64_setup_SOURCES =
-grub_sparc64_setup_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM)
+grub_sparc64_setup_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread
 grub_sparc64_setup_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 grub_sparc64_setup_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 grub_sparc64_setup_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
-DGRUB_SETUP_FUNC=grub_util_sparc_setup
 grub_sparc64_setup_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)
 grub_ofpathname_SOURCES = grub-core/osdep/init.c grub-core/osdep/ofpath.c
util/ieee1275/grub-ofpathname.c
 nodist_grub_ofpathname_SOURCES =
-grub_ofpathname_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM)
+grub_ofpathname_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread
 grub_ofpathname_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 grub_ofpathname_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 grub_ofpathname_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
 grub_ofpathname_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)
 grub_mklayout_SOURCES = grub-core/kern/emu/argp_common.c
grub-core/osdep/init.c util/grub-mklayout.c
 nodist_grub_mklayout_SOURCES =
-grub_mklayout_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS)
$(LIBNVPAIR) $(LIBGEOM)
+grub_mklayout_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS)
$(LIBNVPAIR) $(LIBGEOM) -lpthread
 grub_mklayout_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 grub_mklayout_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 grub_mklayout_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
 grub_mklayout_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)
 grub_macbless_SOURCES = grub-core/kern/emu/argp_common.c
grub-core/osdep/init.c util/grub-macbless.c
 nodist_grub_macbless_SOURCES =
-grub_macbless_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM)
+grub_macbless_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread
 grub_macbless_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 grub_macbless_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 grub_macbless_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
 grub_macbless_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)
 @COND_HAVE_EXEC_TRUE@grub_mkrescue_SOURCES = grub-core/disk/host.c
grub-core/kern/emu/argp_common.c grub-core/kern/emu/hostfs.c
grub-core/lib/reed_solomon.c grub-core/osdep/blocklist.c
grub-core/osdep/compress.c grub-core/osdep/config.c grub-core/osdep/init.c
grub-core/osdep/ofpath.c grub-core/osdep/platform.c
grub-core/osdep/platform_unix.c grub-core/osdep/random.c util/config.c
util/editenv.c util/glue-efi.c util/grub-install-common.c
util/grub-mkimage32.c util/grub-mkimage64.c util/grub-mkrescue.c
util/mkimage.c util/render-label.c util/resolve.c util/setup_bios.c
util/setup_sparc.c
 @COND_HAVE_EXEC_TRUE@nodist_grub_mkrescue_SOURCES =
-@COND_HAVE_EXEC_TRUE@grub_mkrescue_LDADD = $(LIBLZMA) libgrubmods.a
libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL)
$(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM)
+@COND_HAVE_EXEC_TRUE@grub_mkrescue_LDADD = $(LIBLZMA) libgrubmods.a
libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL)
$(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread
 @COND_HAVE_EXEC_TRUE@grub_mkrescue_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 @COND_HAVE_EXEC_TRUE@grub_mkrescue_LDFLAGS = $(AM_LDFLAGS)
$(LDFLAGS_PROGRAM)
 @COND_HAVE_EXEC_TRUE@grub_mkrescue_CPPFLAGS = $(AM_CPPFLAGS)
$(CPPFLAGS_PROGRAM)
 @COND_HAVE_EXEC_TRUE@grub_mkrescue_CCASFLAGS = $(AM_CCASFLAGS)
$(CCASFLAGS_PROGRAM)
 grub_mkstandalone_SOURCES = grub-core/disk/host.c
grub-core/kern/emu/argp_common.c grub-core/kern/emu/hostfs.c
grub-core/lib/reed_solomon.c grub-core/osdep/blocklist.c
grub-core/osdep/compress.c grub-core/osdep/config.c grub-core/osdep/init.c
grub-core/osdep/ofpath.c grub-core/osdep/platform.c
grub-core/osdep/platform_unix.c grub-core/osdep/random.c util/config.c
util/editenv.c util/glue-efi.c util/grub-install-common.c
util/grub-mkimage32.c util/grub-mkimage64.c util/grub-mkstandalone.c
util/mkimage.c util/render-label.c util/resolve.c util/setup_bios.c
util/setup_sparc.c
 nodist_grub_mkstandalone_SOURCES =
-grub_mkstandalone_LDADD = $(LIBLZMA) libgrubmods.a libgrubkern.a
libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER)
$(LIBUTIL) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM)
+grub_mkstandalone_LDADD = $(LIBLZMA) libgrubmods.a libgrubkern.a
libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER)
$(LIBUTIL) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread
 grub_mkstandalone_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 grub_mkstandalone_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 grub_mkstandalone_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
 grub_mkstandalone_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)
 grub_install_SOURCES = grub-core/disk/host.c
grub-core/kern/emu/argp_common.c grub-core/kern/emu/hostfs.c
grub-core/lib/reed_solomon.c grub-core/osdep/blocklist.c
grub-core/osdep/compress.c grub-core/osdep/config.c grub-core/osdep/init.c
grub-core/osdep/ofpath.c grub-core/osdep/platform.c
grub-core/osdep/platform_unix.c grub-core/osdep/random.c util/config.c
util/editenv.c util/grub-install-common.c util/grub-install.c
util/grub-mkimage32.c util/grub-mkimage64.c util/mkimage.c util/probe.c
util/render-label.c util/resolve.c util/setup_bios.c util/setup_sparc.c
 nodist_grub_install_SOURCES =
-grub_install_LDADD = $(LIBLZMA) libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM)
+grub_install_LDADD = $(LIBLZMA) libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread
 grub_install_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 grub_install_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 grub_install_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
 grub_install_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)
 grub_mknetdir_SOURCES = grub-core/kern/emu/argp_common.c
grub-core/lib/reed_solomon.c grub-core/osdep/blocklist.c
grub-core/osdep/compress.c grub-core/osdep/config.c grub-core/osdep/init.c
grub-core/osdep/ofpath.c grub-core/osdep/platform.c
grub-core/osdep/platform_unix.c grub-core/osdep/random.c util/config.c
util/editenv.c util/grub-install-common.c util/grub-mkimage32.c
util/grub-mkimage64.c util/grub-mknetdir.c util/mkimage.c util/resolve.c
util/setup_bios.c util/setup_sparc.c
 nodist_grub_mknetdir_SOURCES =
-grub_mknetdir_LDADD = $(LIBLZMA) libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM)
+grub_mknetdir_LDADD = $(LIBLZMA) libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread
 grub_mknetdir_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 grub_mknetdir_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 grub_mknetdir_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
 grub_mknetdir_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)
 example_unit_test_SOURCES = grub-core/kern/list.c grub-core/kern/misc.c
grub-core/tests/lib/test.c tests/example_unit_test.c tests/lib/unit_test.c
 nodist_example_unit_test_SOURCES =
-example_unit_test_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR)
$(LIBGEOM)
+example_unit_test_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR)
$(LIBGEOM) -lpthread
 example_unit_test_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 example_unit_test_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 example_unit_test_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
 example_unit_test_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)
 printf_test_SOURCES = grub-core/kern/list.c grub-core/kern/misc.c
grub-core/tests/lib/test.c tests/lib/unit_test.c tests/printf_unit_test.c
 nodist_printf_test_SOURCES =
-printf_test_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR)
$(LIBGEOM)
+printf_test_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR)
$(LIBGEOM) -lpthread
 printf_test_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 printf_test_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 printf_test_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
 printf_test_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)
 date_test_SOURCES = grub-core/kern/list.c grub-core/kern/misc.c
grub-core/tests/lib/test.c tests/date_unit_test.c tests/lib/unit_test.c
 nodist_date_test_SOURCES =
-date_test_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR)
$(LIBGEOM)
+date_test_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR)
$(LIBGEOM) -lpthread
 date_test_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 date_test_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 date_test_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
 date_test_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)
 @COND_HAVE_CXX_TRUE@priority_queue_unit_test_SOURCES =
grub-core/kern/list.c grub-core/kern/misc.c grub-core/lib/priority_queue.c
grub-core/tests/lib/test.c tests/lib/unit_test.c
tests/priority_queue_unit_test.cc
 @COND_HAVE_CXX_TRUE@nodist_priority_queue_unit_test_SOURCES =
-@COND_HAVE_CXX_TRUE@priority_queue_unit_test_LDADD = libgrubmods.a
libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBDEVMAPPER)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM)
+@COND_HAVE_CXX_TRUE@priority_queue_unit_test_LDADD = libgrubmods.a
libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBDEVMAPPER)
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread
 @COND_HAVE_CXX_TRUE@priority_queue_unit_test_CFLAGS = $(AM_CFLAGS)
$(CFLAGS_PROGRAM)
 @COND_HAVE_CXX_TRUE@priority_queue_unit_test_LDFLAGS = $(AM_LDFLAGS)
$(LDFLAGS_PROGRAM)
 @COND_HAVE_CXX_TRUE@priority_queue_unit_test_CPPFLAGS = $(AM_CPPFLAGS)
$(CPPFLAGS_PROGRAM)
 @COND_HAVE_CXX_TRUE@priority_queue_unit_test_CCASFLAGS = $(AM_CCASFLAGS)
$(CCASFLAGS_PROGRAM)
 cmp_test_SOURCES = grub-core/kern/list.c grub-core/kern/misc.c
grub-core/tests/lib/test.c tests/cmp_unit_test.c tests/lib/unit_test.c
 nodist_cmp_test_SOURCES =
-cmp_test_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR)
$(LIBGEOM)
+cmp_test_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR)
$(LIBGEOM) -lpthread
 cmp_test_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 cmp_test_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 cmp_test_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
 cmp_test_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)
 grub_menulst2cfg_SOURCES = grub-core/lib/i386/pc/vesa_modes_table.c
grub-core/lib/legacy_parse.c grub-core/osdep/init.c util/grub-menulst2cfg.c
 nodist_grub_menulst2cfg_SOURCES =
-grub_menulst2cfg_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS)
$(LIBNVPAIR) $(LIBGEOM)
+grub_menulst2cfg_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS)
$(LIBNVPAIR) $(LIBGEOM) -lpthread
 grub_menulst2cfg_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 grub_menulst2cfg_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 grub_menulst2cfg_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
 grub_menulst2cfg_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)
 grub_syslinux2cfg_SOURCES = grub-core/disk/host.c
grub-core/kern/emu/argp_common.c grub-core/kern/emu/hostfs.c
grub-core/lib/getline.c grub-core/lib/syslinux_parse.c
grub-core/osdep/init.c util/grub-syslinux2cfg.c
 nodist_grub_syslinux2cfg_SOURCES =
-grub_syslinux2cfg_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS)
$(LIBNVPAIR) $(LIBGEOM)
+grub_syslinux2cfg_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS)
$(LIBNVPAIR) $(LIBGEOM) -lpthread
 grub_syslinux2cfg_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 grub_syslinux2cfg_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 grub_syslinux2cfg_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
 grub_syslinux2cfg_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)
 grub_glue_efi_SOURCES = grub-core/kern/emu/argp_common.c
grub-core/osdep/init.c util/glue-efi.c util/grub-glue-efi.c
 nodist_grub_glue_efi_SOURCES =
-grub_glue_efi_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS)
$(LIBNVPAIR) $(LIBGEOM)
+grub_glue_efi_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS)
$(LIBNVPAIR) $(LIBGEOM) -lpthread
 grub_glue_efi_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 grub_glue_efi_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 grub_glue_efi_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
 grub_glue_efi_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)
 grub_render_label_SOURCES = grub-core/disk/host.c
grub-core/kern/emu/argp_common.c grub-core/kern/emu/hostfs.c
grub-core/osdep/init.c util/grub-render-label.c util/render-label.c
 nodist_grub_render_label_SOURCES =
-grub_render_label_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS)
$(LIBNVPAIR) $(LIBGEOM)
+grub_render_label_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS)
$(LIBNVPAIR) $(LIBGEOM) -lpthread
 grub_render_label_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 grub_render_label_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 grub_render_label_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)
 grub_render_label_CCASFLAGS = $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)
 grub_file_SOURCES = grub-core/commands/file.c grub-core/commands/file32.c
grub-core/commands/file64.c grub-core/disk/host.c grub-core/io/offset.c
grub-core/kern/elf.c grub-core/kern/emu/hostfs.c
grub-core/loader/i386/xen_file.c grub-core/loader/i386/xen_file32.c
grub-core/loader/i386/xen_file64.c grub-core/loader/lzss.c
grub-core/loader/macho.c grub-core/loader/macho32.c
grub-core/loader/macho64.c grub-core/osdep/init.c util/grub-file.c
util/render-label.c
 nodist_grub_file_SOURCES =
-grub_file_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS)
$(LIBNVPAIR) $(LIBGEOM)
+grub_file_LDADD = libgrubmods.a libgrubkern.a libgrubgcry.a
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS)
$(LIBNVPAIR) $(LIBGEOM) -lpthread
 grub_file_CFLAGS = $(AM_CFLAGS) $(CFLAGS_PROGRAM)
 grub_file_LDFLAGS = $(AM_LDFLAGS) $(LDFLAGS_PROGRAM)
 grub_file_CPPFLAGS = $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM)

# gcrypt/grypt.h uses "size_t", not "grub_size_t", which conflicts under
AROS, with the definitions in crypt.h.

diff -ruN grub-2.14/include/grub/gcrypt/gcrypt.h
grub-2.14.aros/include/grub/gcrypt/gcrypt.h
--- grub-2.14/include/grub/gcrypt/gcrypt.h 2026-01-14 18:26:43.000000000
+0000
+++ grub-2.14.aros/include/grub/gcrypt/gcrypt.h 2026-01-25
09:25:25.119016341 +0000
@@ -2312,13 +2312,13 @@
 gpg_err_code_t _gcry_kdf_open (gcry_kdf_hd_t *hd, int algo, int subalgo,
                                const unsigned long *param,
                                unsigned int paramlen,
-                               const void *passphrase, size_t
passphraselen,
-                               const void *salt, size_t saltlen,
-                               const void *key, size_t keylen,
-                               const void *ad, size_t adlen);
+                               const void *passphrase, grub_size_t
passphraselen,
+                               const void *salt, grub_size_t saltlen,
+                               const void *key, grub_size_t keylen,
+                               const void *ad, grub_size_t adlen);
 gcry_err_code_t _gcry_kdf_compute (gcry_kdf_hd_t h,
                                    const struct gcry_kdf_thread_ops *ops);
-gpg_err_code_t _gcry_kdf_final (gcry_kdf_hd_t h, size_t resultlen, void
*result);
+gpg_err_code_t _gcry_kdf_final (gcry_kdf_hd_t h, grub_size_t resultlen,
void *result);
 void _gcry_kdf_close (gcry_kdf_hd_t h);

# in grub-core/osdep/basic/no_platform.c grub_install_register_efi needs
adjusted to return int, not void.

diff -ruN grub-2.14/grub-core/osdep/basic/no_platform.c
grub-2.14.aros/grub-core/osdep/basic/no_platform.c
--- grub-2.14/grub-core/osdep/basic/no_platform.c 2018-11-24
17:13:02.000000000 +0000
+++ grub-2.14.aros/grub-core/osdep/basic/no_platform.c 2026-01-14
18:26:54.000000000 +0000
@@ -30,12 +30,13 @@
   grub_util_error ("%s", _("no IEEE1275 routines are available for your
platform"));
 }

-void
+int
 grub_install_register_efi (grub_device_t efidir_grub_dev,
    const char *efifile_path,
    const char *efi_distributor)
 {
   grub_util_error ("%s", _("no EFI routines are available for your
platform"));
+  return 0;
 }

 void

# in grub-core/osdep/aros getroot.c, hostdisk.c and relpath.c include
<dos/filsystem.h> which isnt needed and does not exist.

diff -ruN grub-2.14/grub-core/osdep/aros/getroot.c
grub-2.14.aros/grub-core/osdep/aros/getroot.c
--- grub-2.14/grub-core/osdep/aros/getroot.c 2022-03-14 14:58:43.000000000
+0000
+++ grub-2.14.aros/grub-core/osdep/aros/getroot.c 2026-01-14
18:26:54.000000000 +0000
@@ -29,7 +29,6 @@

 #include <string.h>
 #include <dos/dos.h>
-#include <dos/filesystem.h>
 #include <dos/exall.h>
 #include <proto/dos.h>
 #include <proto/exec.h>
diff -ruN grub-2.14/grub-core/osdep/aros/hostdisk.c
grub-2.14.aros/grub-core/osdep/aros/hostdisk.c
--- grub-2.14/grub-core/osdep/aros/hostdisk.c 2026-01-08 18:11:49.000000000
+0000
+++ grub-2.14.aros/grub-core/osdep/aros/hostdisk.c 2026-01-14
18:26:54.000000000 +0000
@@ -45,7 +45,6 @@

 #include <string.h>
 #include <dos/dos.h>
-#include <dos/filesystem.h>
 #include <dos/exall.h>
 #include <proto/dos.h>
 #include <devices/hardblocks.h>
diff -ruN grub-2.14/grub-core/osdep/aros/relpath.c
grub-2.14.aros/grub-core/osdep/aros/relpath.c
--- grub-2.14/grub-core/osdep/aros/relpath.c 2018-11-24 17:13:02.000000000
+0000
+++ grub-2.14.aros/grub-core/osdep/aros/relpath.c 2026-01-14
18:26:54.000000000 +0000
@@ -29,7 +29,6 @@

 #include <string.h>
 #include <dos/dos.h>
-#include <dos/filesystem.h>
 #include <dos/exall.h>
 #include <proto/dos.h>
 #include <proto/exec.h>

# Under clang it fails checking if the linker accepts --image-base,0x400000

checking whether target compiler is working... yes
checking whether the linker accepts -Wl,--image-base,0x400000... yes
configure: error: ccache
/home/kalamatee/builds/AROS/pc-llvm-x86_64/bin/linux-x86_64/tools/crosstools/bin/clang
cannot link at address 0x2000
make[1]: *** [mmakefile:617:
/home/kalamatee/builds/AROS/pc-llvm-x86_64/bin/pc-x86_64/gen/arch/all-pc/boot/grub2-aros/grub/.configured]
Error 1

# With GCC grub-mkimage fails ...

Creating
/home/kalamatee/builds/AROS/pc-gcc15-x86_46/bin/pc-x86_64/AROS/efi/BOOT/grub...
../grub-mkimage: error: `./kernel.img' is miscompiled: its start address is
0x9054 instead of 0x9000: ld.gold bug?.
make[1]: *** [mmakefile:1449: grub2-pc-iso-setup] Error 1
make[1]: *** Waiting for unfinished jobs....

Any suggestions to fix this would be much appreciated.

--000000000000d032a10649357d7e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Guys,<div><br></div><div>I have been looking to update =
our patches to newer Grub2 builds but am seeing a bunch of regressions, and=
 was wondering if they have been fixed.<br><br># in Makefile.in, I have to =
now manually add &quot;=C2=A0-lpthread&quot; to _every_=C2=A0 xxx_LDADD lin=
e<br><br>diff -ruN grub-2.14/Makefile.in grub-2.14.aros/Makefile.in<br>--- =
grub-2.14/Makefile.in	2026-01-14 18:26:58.000000000 +0000<br>+++ grub-2.14.=
aros/Makefile.in	2026-01-14 18:26:54.000000000 +0000<br>@@ -3820,7 +3820,7 =
@@<br>=C2=A0libgrubgcry_a_CCASFLAGS =3D $(AM_CCASFLAGS) $(CCASFLAGS_LIBRARY=
)<br>=C2=A0grub_mkimage_SOURCES =3D grub-core/kern/emu/argp_common.c grub-c=
ore/osdep/config.c grub-core/osdep/init.c util/config.c util/grub-mkimage.c=
 util/grub-mkimage32.c util/grub-mkimage64.c util/mkimage.c util/resolve.c =
<br>=C2=A0nodist_grub_mkimage_SOURCES =3D <br>-grub_mkimage_LDADD =3D libgr=
ubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBLZM=
A) $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) <br>+grub_m=
kimage_LDADD =3D libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gn=
ulib/libgnu.a $(LIBLZMA) $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) =
$(LIBGEOM) -lpthread<br>=C2=A0grub_mkimage_CFLAGS =3D $(AM_CFLAGS) $(CFLAGS=
_PROGRAM) <br>=C2=A0grub_mkimage_LDFLAGS =3D $(AM_LDFLAGS) $(LDFLAGS_PROGRA=
M) <br>=C2=A0grub_mkimage_CPPFLAGS =3D $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM) <=
br>@@ -3834,28 +3834,28 @@<br>=C2=A0@COND_GRUB_PROTECT_TRUE@grub_protect_CC=
ASFLAGS =3D $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM) <br>=C2=A0grub_mkrelpath_S=
OURCES =3D grub-core/kern/emu/argp_common.c grub-core/osdep/init.c util/gru=
b-mkrelpath.c <br>=C2=A0nodist_grub_mkrelpath_SOURCES =3D <br>-grub_mkrelpa=
th_LDADD =3D libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gnulib=
/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR) $(LI=
BGEOM) <br>+grub_mkrelpath_LDADD =3D libgrubmods.a libgrubkern.a libgrubgcr=
y.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(L=
IBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread<br>=C2=A0grub_mkrelpath_CFLAGS =3D=
 $(AM_CFLAGS) $(CFLAGS_PROGRAM) <br>=C2=A0grub_mkrelpath_LDFLAGS =3D $(AM_L=
DFLAGS) $(LDFLAGS_PROGRAM) <br>=C2=A0grub_mkrelpath_CPPFLAGS =3D $(AM_CPPFL=
AGS) $(CPPFLAGS_PROGRAM) <br>=C2=A0grub_mkrelpath_CCASFLAGS =3D $(AM_CCASFL=
AGS) $(CCASFLAGS_PROGRAM) <br>=C2=A0grub_script_check_SOURCES =3D grub-core=
/kern/emu/argp_common.c grub-core/osdep/init.c util/grub-script-check.c <br=
>=C2=A0nodist_grub_script_check_SOURCES =3D <br>-grub_script_check_LDADD =
=3D libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a=
 $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) <br>+grub_scr=
ipt_check_LDADD =3D libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/lib=
/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEO=
M) -lpthread<br>=C2=A0grub_script_check_CFLAGS =3D $(AM_CFLAGS) $(CFLAGS_PR=
OGRAM) <br>=C2=A0grub_script_check_LDFLAGS =3D $(AM_LDFLAGS) $(LDFLAGS_PROG=
RAM) <br>=C2=A0grub_script_check_CPPFLAGS =3D $(AM_CPPFLAGS) $(CPPFLAGS_PRO=
GRAM) <br>=C2=A0grub_script_check_CCASFLAGS =3D $(AM_CCASFLAGS) $(CCASFLAGS=
_PROGRAM) <br>=C2=A0grub_editenv_SOURCES =3D grub-core/osdep/compress.c gru=
b-core/osdep/config.c grub-core/osdep/init.c util/config.c util/editenv.c u=
til/grub-editenv.c util/grub-install-common.c util/grub-mkimage32.c util/gr=
ub-mkimage64.c util/mkimage.c util/resolve.c <br>=C2=A0nodist_grub_editenv_=
SOURCES =3D <br>-grub_editenv_LDADD =3D $(LIBLZMA) libgrubmods.a libgrubker=
n.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) =
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) <br>+grub_editenv_LDADD =3D $(LIBLZMA) li=
bgrubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIB=
INTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread<br>=C2=A0=
grub_editenv_CFLAGS =3D $(AM_CFLAGS) $(CFLAGS_PROGRAM) <br>=C2=A0grub_edite=
nv_LDFLAGS =3D $(AM_LDFLAGS) $(LDFLAGS_PROGRAM) <br>=C2=A0grub_editenv_CPPF=
LAGS =3D $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM) <br>=C2=A0grub_editenv_CCASFLAG=
S =3D $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM) <br>=C2=A0grub_mkpasswd_pbkdf2_S=
OURCES =3D grub-core/kern/emu/argp_common.c grub-core/osdep/init.c grub-cor=
e/osdep/random.c util/grub-mkpasswd-pbkdf2.c <br>=C2=A0nodist_grub_mkpasswd=
_pbkdf2_SOURCES =3D <br>-grub_mkpasswd_pbkdf2_LDADD =3D libgrubmods.a libgr=
ubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAP=
PER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) <br>+grub_mkpasswd_pbkdf2_LDADD =3D =
libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(L=
IBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread<br>=C2=
=A0grub_mkpasswd_pbkdf2_CFLAGS =3D $(AM_CFLAGS) $(CFLAGS_PROGRAM) <br>=C2=
=A0grub_mkpasswd_pbkdf2_LDFLAGS =3D $(AM_LDFLAGS) $(LDFLAGS_PROGRAM) <br>=
=C2=A0grub_mkpasswd_pbkdf2_CPPFLAGS =3D $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM) =
<br>@@ -3869,161 +3869,161 @@<br>=C2=A0@COND_APPLE_LINKER_TRUE@grub_macho2i=
mg_CCASFLAGS =3D $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM) <br>=C2=A0grub_fstest=
_SOURCES =3D grub-core/disk/host.c grub-core/kern/emu/hostfs.c grub-core/os=
dep/init.c util/grub-fstest.c <br>=C2=A0nodist_grub_fstest_SOURCES =3D grub=
_fstest_init.c <br>-grub_fstest_LDADD =3D libgrubmods.a libgrubkern.a libgr=
ubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL=
) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) <br>+grub_fstest_LDADD =3D libgrubmods.=
a libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LI=
BDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread<br>=C2=
=A0grub_fstest_CFLAGS =3D $(AM_CFLAGS) $(CFLAGS_PROGRAM) <br>=C2=A0grub_fst=
est_LDFLAGS =3D $(AM_LDFLAGS) $(LDFLAGS_PROGRAM) <br>=C2=A0grub_fstest_CPPF=
LAGS =3D $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM) <br>=C2=A0grub_fstest_CCASFLAGS=
 =3D $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM) <br>=C2=A0@COND_GRUB_MOUNT_TRUE@g=
rub_mount_SOURCES =3D grub-core/disk/host.c grub-core/kern/emu/hostfs.c gru=
b-core/osdep/init.c util/grub-mount.c <br>=C2=A0@COND_GRUB_MOUNT_TRUE@nodis=
t_grub_mount_SOURCES =3D grub_fstest_init.c <br>-@COND_GRUB_MOUNT_TRUE@grub=
_mount_LDADD =3D libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gn=
ulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) =
$(FUSE_LIBS) <br>+@COND_GRUB_MOUNT_TRUE@grub_mount_LDADD =3D libgrubmods.a =
libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBD=
EVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) $(FUSE_LIBS) -lpthread<br>=C2=
=A0@COND_GRUB_MOUNT_TRUE@grub_mount_CFLAGS =3D $(AM_CFLAGS) $(CFLAGS_PROGRA=
M) $(FUSE_CFLAGS) <br>=C2=A0@COND_GRUB_MOUNT_TRUE@grub_mount_LDFLAGS =3D $(=
AM_LDFLAGS) $(LDFLAGS_PROGRAM) <br>=C2=A0@COND_GRUB_MOUNT_TRUE@grub_mount_C=
PPFLAGS =3D $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM) <br>=C2=A0@COND_GRUB_MOUNT_T=
RUE@grub_mount_CCASFLAGS =3D $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM) <br>=C2=
=A0@COND_GRUB_MKFONT_TRUE@grub_mkfont_SOURCES =3D grub-core/kern/emu/argp_c=
ommon.c grub-core/osdep/init.c util/grub-mkfont.c <br>=C2=A0@COND_GRUB_MKFO=
NT_TRUE@nodist_grub_mkfont_SOURCES =3D <br>-@COND_GRUB_MKFONT_TRUE@grub_mkf=
ont_LDADD =3D libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gnuli=
b/libgnu.a $(FREETYPE_LIBS) $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAI=
R) $(LIBGEOM) <br>+@COND_GRUB_MKFONT_TRUE@grub_mkfont_LDADD =3D libgrubmods=
.a libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(FREETYPE_LIB=
S) $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread<b=
r>=C2=A0@COND_GRUB_MKFONT_TRUE@grub_mkfont_CFLAGS =3D $(AM_CFLAGS) $(CFLAGS=
_PROGRAM) $(FREETYPE_CFLAGS) <br>=C2=A0@COND_GRUB_MKFONT_TRUE@grub_mkfont_L=
DFLAGS =3D $(AM_LDFLAGS) $(LDFLAGS_PROGRAM) <br>=C2=A0@COND_GRUB_MKFONT_TRU=
E@grub_mkfont_CPPFLAGS =3D $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM) -DGRUB_MKFONT=
=3D1 <br>=C2=A0@COND_GRUB_MKFONT_TRUE@grub_mkfont_CCASFLAGS =3D $(AM_CCASFL=
AGS) $(CCASFLAGS_PROGRAM) <br>=C2=A0grub_probe_SOURCES =3D grub-core/kern/e=
mu/argp_common.c grub-core/osdep/init.c grub-core/osdep/ofpath.c util/grub-=
probe.c util/probe.c <br>=C2=A0nodist_grub_probe_SOURCES =3D <br>-grub_prob=
e_LDADD =3D libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/=
libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR) $(LIB=
GEOM) <br>+grub_probe_LDADD =3D libgrubmods.a libgrubkern.a libgrubgcry.a g=
rub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS=
) $(LIBNVPAIR) $(LIBGEOM) -lpthread<br>=C2=A0grub_probe_CFLAGS =3D $(AM_CFL=
AGS) $(CFLAGS_PROGRAM) <br>=C2=A0grub_probe_LDFLAGS =3D $(AM_LDFLAGS) $(LDF=
LAGS_PROGRAM) <br>=C2=A0grub_probe_CPPFLAGS =3D $(AM_CPPFLAGS) $(CPPFLAGS_P=
ROGRAM) <br>=C2=A0grub_probe_CCASFLAGS =3D $(AM_CCASFLAGS) $(CCASFLAGS_PROG=
RAM) <br>=C2=A0grub_bios_setup_SOURCES =3D grub-core/kern/emu/argp_common.c=
 grub-core/lib/reed_solomon.c grub-core/osdep/blocklist.c grub-core/osdep/i=
nit.c util/grub-setup.c util/setup_bios.c <br>=C2=A0nodist_grub_bios_setup_=
SOURCES =3D <br>-grub_bios_setup_LDADD =3D libgrubmods.a libgrubkern.a libg=
rubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTI=
L) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) <br>+grub_bios_setup_LDADD =3D libgrub=
mods.a libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL)=
 $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread<br>=
=C2=A0grub_bios_setup_CFLAGS =3D $(AM_CFLAGS) $(CFLAGS_PROGRAM) <br>=C2=A0g=
rub_bios_setup_LDFLAGS =3D $(AM_LDFLAGS) $(LDFLAGS_PROGRAM) <br>=C2=A0grub_=
bios_setup_CPPFLAGS =3D $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM) -DGRUB_SETUP_FUN=
C=3Dgrub_util_bios_setup <br>=C2=A0grub_bios_setup_CCASFLAGS =3D $(AM_CCASF=
LAGS) $(CCASFLAGS_PROGRAM) <br>=C2=A0grub_sparc64_setup_SOURCES =3D grub-co=
re/kern/emu/argp_common.c grub-core/lib/reed_solomon.c grub-core/osdep/bloc=
klist.c grub-core/osdep/init.c grub-core/osdep/ofpath.c util/grub-setup.c u=
til/setup_sparc.c <br>=C2=A0nodist_grub_sparc64_setup_SOURCES =3D <br>-grub=
_sparc64_setup_LDADD =3D libgrubmods.a libgrubkern.a libgrubgcry.a grub-cor=
e/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIB=
NVPAIR) $(LIBGEOM) <br>+grub_sparc64_setup_LDADD =3D libgrubmods.a libgrubk=
ern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER=
) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread<br>=C2=A0grub_spar=
c64_setup_CFLAGS =3D $(AM_CFLAGS) $(CFLAGS_PROGRAM) <br>=C2=A0grub_sparc64_=
setup_LDFLAGS =3D $(AM_LDFLAGS) $(LDFLAGS_PROGRAM) <br>=C2=A0grub_sparc64_s=
etup_CPPFLAGS =3D $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM) -DGRUB_SETUP_FUNC=3Dgr=
ub_util_sparc_setup <br>=C2=A0grub_sparc64_setup_CCASFLAGS =3D $(AM_CCASFLA=
GS) $(CCASFLAGS_PROGRAM) <br>=C2=A0grub_ofpathname_SOURCES =3D grub-core/os=
dep/init.c grub-core/osdep/ofpath.c util/ieee1275/grub-ofpathname.c <br>=C2=
=A0nodist_grub_ofpathname_SOURCES =3D <br>-grub_ofpathname_LDADD =3D libgru=
bmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL=
) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) <br>+grub_of=
pathname_LDADD =3D libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/=
gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR=
) $(LIBGEOM) -lpthread<br>=C2=A0grub_ofpathname_CFLAGS =3D $(AM_CFLAGS) $(C=
FLAGS_PROGRAM) <br>=C2=A0grub_ofpathname_LDFLAGS =3D $(AM_LDFLAGS) $(LDFLAG=
S_PROGRAM) <br>=C2=A0grub_ofpathname_CPPFLAGS =3D $(AM_CPPFLAGS) $(CPPFLAGS=
_PROGRAM) <br>=C2=A0grub_ofpathname_CCASFLAGS =3D $(AM_CCASFLAGS) $(CCASFLA=
GS_PROGRAM) <br>=C2=A0grub_mklayout_SOURCES =3D grub-core/kern/emu/argp_com=
mon.c grub-core/osdep/init.c util/grub-mklayout.c <br>=C2=A0nodist_grub_mkl=
ayout_SOURCES =3D <br>-grub_mklayout_LDADD =3D libgrubmods.a libgrubkern.a =
libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LI=
BZFS) $(LIBNVPAIR) $(LIBGEOM) <br>+grub_mklayout_LDADD =3D libgrubmods.a li=
bgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEV=
MAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread<br>=C2=A0grub_mklayout_=
CFLAGS =3D $(AM_CFLAGS) $(CFLAGS_PROGRAM) <br>=C2=A0grub_mklayout_LDFLAGS =
=3D $(AM_LDFLAGS) $(LDFLAGS_PROGRAM) <br>=C2=A0grub_mklayout_CPPFLAGS =3D $=
(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM) <br>=C2=A0grub_mklayout_CCASFLAGS =3D $(A=
M_CCASFLAGS) $(CCASFLAGS_PROGRAM) <br>=C2=A0grub_macbless_SOURCES =3D grub-=
core/kern/emu/argp_common.c grub-core/osdep/init.c util/grub-macbless.c <br=
>=C2=A0nodist_grub_macbless_SOURCES =3D <br>-grub_macbless_LDADD =3D libgru=
bmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL=
) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) <br>+grub_ma=
cbless_LDADD =3D libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gn=
ulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR) =
$(LIBGEOM) -lpthread<br>=C2=A0grub_macbless_CFLAGS =3D $(AM_CFLAGS) $(CFLAG=
S_PROGRAM) <br>=C2=A0grub_macbless_LDFLAGS =3D $(AM_LDFLAGS) $(LDFLAGS_PROG=
RAM) <br>=C2=A0grub_macbless_CPPFLAGS =3D $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM=
) <br>=C2=A0grub_macbless_CCASFLAGS =3D $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM=
) <br>=C2=A0@COND_HAVE_EXEC_TRUE@grub_mkrescue_SOURCES =3D grub-core/disk/h=
ost.c grub-core/kern/emu/argp_common.c grub-core/kern/emu/hostfs.c grub-cor=
e/lib/reed_solomon.c grub-core/osdep/blocklist.c grub-core/osdep/compress.c=
 grub-core/osdep/config.c grub-core/osdep/init.c grub-core/osdep/ofpath.c g=
rub-core/osdep/platform.c grub-core/osdep/platform_unix.c grub-core/osdep/r=
andom.c util/config.c util/editenv.c util/glue-efi.c util/grub-install-comm=
on.c util/grub-mkimage32.c util/grub-mkimage64.c util/grub-mkrescue.c util/=
mkimage.c util/render-label.c util/resolve.c util/setup_bios.c util/setup_s=
parc.c <br>=C2=A0@COND_HAVE_EXEC_TRUE@nodist_grub_mkrescue_SOURCES =3D <br>=
-@COND_HAVE_EXEC_TRUE@grub_mkrescue_LDADD =3D $(LIBLZMA) libgrubmods.a libg=
rubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMA=
PPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) <br>+@COND_HAVE_EXEC_TRU=
E@grub_mkrescue_LDADD =3D $(LIBLZMA) libgrubmods.a libgrubkern.a libgrubgcr=
y.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(L=
IBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread<br>=C2=A0@COND_HAVE_EXEC_TRUE@grub=
_mkrescue_CFLAGS =3D $(AM_CFLAGS) $(CFLAGS_PROGRAM) <br>=C2=A0@COND_HAVE_EX=
EC_TRUE@grub_mkrescue_LDFLAGS =3D $(AM_LDFLAGS) $(LDFLAGS_PROGRAM) <br>=C2=
=A0@COND_HAVE_EXEC_TRUE@grub_mkrescue_CPPFLAGS =3D $(AM_CPPFLAGS) $(CPPFLAG=
S_PROGRAM) <br>=C2=A0@COND_HAVE_EXEC_TRUE@grub_mkrescue_CCASFLAGS =3D $(AM_=
CCASFLAGS) $(CCASFLAGS_PROGRAM) <br>=C2=A0grub_mkstandalone_SOURCES =3D gru=
b-core/disk/host.c grub-core/kern/emu/argp_common.c grub-core/kern/emu/host=
fs.c grub-core/lib/reed_solomon.c grub-core/osdep/blocklist.c grub-core/osd=
ep/compress.c grub-core/osdep/config.c grub-core/osdep/init.c grub-core/osd=
ep/ofpath.c grub-core/osdep/platform.c grub-core/osdep/platform_unix.c grub=
-core/osdep/random.c util/config.c util/editenv.c util/glue-efi.c util/grub=
-install-common.c util/grub-mkimage32.c util/grub-mkimage64.c util/grub-mks=
tandalone.c util/mkimage.c util/render-label.c util/resolve.c util/setup_bi=
os.c util/setup_sparc.c <br>=C2=A0nodist_grub_mkstandalone_SOURCES =3D <br>=
-grub_mkstandalone_LDADD =3D $(LIBLZMA) libgrubmods.a libgrubkern.a libgrub=
gcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) =
$(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) <br>+grub_mkstandalone_LDADD =3D $(LIBLZM=
A) libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a =
$(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lp=
thread<br>=C2=A0grub_mkstandalone_CFLAGS =3D $(AM_CFLAGS) $(CFLAGS_PROGRAM)=
 <br>=C2=A0grub_mkstandalone_LDFLAGS =3D $(AM_LDFLAGS) $(LDFLAGS_PROGRAM) <=
br>=C2=A0grub_mkstandalone_CPPFLAGS =3D $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM) =
<br>=C2=A0grub_mkstandalone_CCASFLAGS =3D $(AM_CCASFLAGS) $(CCASFLAGS_PROGR=
AM) <br>=C2=A0grub_install_SOURCES =3D grub-core/disk/host.c grub-core/kern=
/emu/argp_common.c grub-core/kern/emu/hostfs.c grub-core/lib/reed_solomon.c=
 grub-core/osdep/blocklist.c grub-core/osdep/compress.c grub-core/osdep/con=
fig.c grub-core/osdep/init.c grub-core/osdep/ofpath.c grub-core/osdep/platf=
orm.c grub-core/osdep/platform_unix.c grub-core/osdep/random.c util/config.=
c util/editenv.c util/grub-install-common.c util/grub-install.c util/grub-m=
kimage32.c util/grub-mkimage64.c util/mkimage.c util/probe.c util/render-la=
bel.c util/resolve.c util/setup_bios.c util/setup_sparc.c <br>=C2=A0nodist_=
grub_install_SOURCES =3D <br>-grub_install_LDADD =3D $(LIBLZMA) libgrubmods=
.a libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(L=
IBDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) <br>+grub_install=
_LDADD =3D $(LIBLZMA) libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/l=
ib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVP=
AIR) $(LIBGEOM) -lpthread<br>=C2=A0grub_install_CFLAGS =3D $(AM_CFLAGS) $(C=
FLAGS_PROGRAM) <br>=C2=A0grub_install_LDFLAGS =3D $(AM_LDFLAGS) $(LDFLAGS_P=
ROGRAM) <br>=C2=A0grub_install_CPPFLAGS =3D $(AM_CPPFLAGS) $(CPPFLAGS_PROGR=
AM) <br>=C2=A0grub_install_CCASFLAGS =3D $(AM_CCASFLAGS) $(CCASFLAGS_PROGRA=
M) <br>=C2=A0grub_mknetdir_SOURCES =3D grub-core/kern/emu/argp_common.c gru=
b-core/lib/reed_solomon.c grub-core/osdep/blocklist.c grub-core/osdep/compr=
ess.c grub-core/osdep/config.c grub-core/osdep/init.c grub-core/osdep/ofpat=
h.c grub-core/osdep/platform.c grub-core/osdep/platform_unix.c grub-core/os=
dep/random.c util/config.c util/editenv.c util/grub-install-common.c util/g=
rub-mkimage32.c util/grub-mkimage64.c util/grub-mknetdir.c util/mkimage.c u=
til/resolve.c util/setup_bios.c util/setup_sparc.c <br>=C2=A0nodist_grub_mk=
netdir_SOURCES =3D <br>-grub_mknetdir_LDADD =3D $(LIBLZMA) libgrubmods.a li=
bgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEV=
MAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) <br>+grub_mknetdir_LDA=
DD =3D $(LIBLZMA) libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/g=
nulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBUTIL) $(LIBZFS) $(LIBNVPAIR)=
 $(LIBGEOM) -lpthread<br>=C2=A0grub_mknetdir_CFLAGS =3D $(AM_CFLAGS) $(CFLA=
GS_PROGRAM) <br>=C2=A0grub_mknetdir_LDFLAGS =3D $(AM_LDFLAGS) $(LDFLAGS_PRO=
GRAM) <br>=C2=A0grub_mknetdir_CPPFLAGS =3D $(AM_CPPFLAGS) $(CPPFLAGS_PROGRA=
M) <br>=C2=A0grub_mknetdir_CCASFLAGS =3D $(AM_CCASFLAGS) $(CCASFLAGS_PROGRA=
M) <br>=C2=A0example_unit_test_SOURCES =3D grub-core/kern/list.c grub-core/=
kern/misc.c grub-core/tests/lib/test.c tests/example_unit_test.c tests/lib/=
unit_test.c <br>=C2=A0nodist_example_unit_test_SOURCES =3D <br>-example_uni=
t_test_LDADD =3D libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gn=
ulib/libgnu.a $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) <br>+exampl=
e_unit_test_LDADD =3D libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/l=
ib/gnulib/libgnu.a $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthr=
ead<br>=C2=A0example_unit_test_CFLAGS =3D $(AM_CFLAGS) $(CFLAGS_PROGRAM) <b=
r>=C2=A0example_unit_test_LDFLAGS =3D $(AM_LDFLAGS) $(LDFLAGS_PROGRAM) <br>=
=C2=A0example_unit_test_CPPFLAGS =3D $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM) <br=
>=C2=A0example_unit_test_CCASFLAGS =3D $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM)=
 <br>=C2=A0printf_test_SOURCES =3D grub-core/kern/list.c grub-core/kern/mis=
c.c grub-core/tests/lib/test.c tests/lib/unit_test.c tests/printf_unit_test=
.c <br>=C2=A0nodist_printf_test_SOURCES =3D <br>-printf_test_LDADD =3D libg=
rubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBDE=
VMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) <br>+printf_test_LDADD =3D libgr=
ubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBDEV=
MAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread<br>=C2=A0printf_test_CF=
LAGS =3D $(AM_CFLAGS) $(CFLAGS_PROGRAM) <br>=C2=A0printf_test_LDFLAGS =3D $=
(AM_LDFLAGS) $(LDFLAGS_PROGRAM) <br>=C2=A0printf_test_CPPFLAGS =3D $(AM_CPP=
FLAGS) $(CPPFLAGS_PROGRAM) <br>=C2=A0printf_test_CCASFLAGS =3D $(AM_CCASFLA=
GS) $(CCASFLAGS_PROGRAM) <br>=C2=A0date_test_SOURCES =3D grub-core/kern/lis=
t.c grub-core/kern/misc.c grub-core/tests/lib/test.c tests/date_unit_test.c=
 tests/lib/unit_test.c <br>=C2=A0nodist_date_test_SOURCES =3D <br>-date_tes=
t_LDADD =3D libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/=
libgnu.a $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) <br>+date_test_L=
DADD =3D libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/lib=
gnu.a $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread<br>=C2=A0=
date_test_CFLAGS =3D $(AM_CFLAGS) $(CFLAGS_PROGRAM) <br>=C2=A0date_test_LDF=
LAGS =3D $(AM_LDFLAGS) $(LDFLAGS_PROGRAM) <br>=C2=A0date_test_CPPFLAGS =3D =
$(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM) <br>=C2=A0date_test_CCASFLAGS =3D $(AM_C=
CASFLAGS) $(CCASFLAGS_PROGRAM) <br>=C2=A0@COND_HAVE_CXX_TRUE@priority_queue=
_unit_test_SOURCES =3D grub-core/kern/list.c grub-core/kern/misc.c grub-cor=
e/lib/priority_queue.c grub-core/tests/lib/test.c tests/lib/unit_test.c tes=
ts/priority_queue_unit_test.cc <br>=C2=A0@COND_HAVE_CXX_TRUE@nodist_priorit=
y_queue_unit_test_SOURCES =3D <br>-@COND_HAVE_CXX_TRUE@priority_queue_unit_=
test_LDADD =3D libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gnul=
ib/libgnu.a $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) <br>+@COND_HA=
VE_CXX_TRUE@priority_queue_unit_test_LDADD =3D libgrubmods.a libgrubkern.a =
libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBDEVMAPPER) $(LIBZFS) $(LIB=
NVPAIR) $(LIBGEOM) -lpthread<br>=C2=A0@COND_HAVE_CXX_TRUE@priority_queue_un=
it_test_CFLAGS =3D $(AM_CFLAGS) $(CFLAGS_PROGRAM) <br>=C2=A0@COND_HAVE_CXX_=
TRUE@priority_queue_unit_test_LDFLAGS =3D $(AM_LDFLAGS) $(LDFLAGS_PROGRAM) =
<br>=C2=A0@COND_HAVE_CXX_TRUE@priority_queue_unit_test_CPPFLAGS =3D $(AM_CP=
PFLAGS) $(CPPFLAGS_PROGRAM) <br>=C2=A0@COND_HAVE_CXX_TRUE@priority_queue_un=
it_test_CCASFLAGS =3D $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM) <br>=C2=A0cmp_te=
st_SOURCES =3D grub-core/kern/list.c grub-core/kern/misc.c grub-core/tests/=
lib/test.c tests/cmp_unit_test.c tests/lib/unit_test.c <br>=C2=A0nodist_cmp=
_test_SOURCES =3D <br>-cmp_test_LDADD =3D libgrubmods.a libgrubkern.a libgr=
ubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAI=
R) $(LIBGEOM) <br>+cmp_test_LDADD =3D libgrubmods.a libgrubkern.a libgrubgc=
ry.a grub-core/lib/gnulib/libgnu.a $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $=
(LIBGEOM) -lpthread<br>=C2=A0cmp_test_CFLAGS =3D $(AM_CFLAGS) $(CFLAGS_PROG=
RAM) <br>=C2=A0cmp_test_LDFLAGS =3D $(AM_LDFLAGS) $(LDFLAGS_PROGRAM) <br>=
=C2=A0cmp_test_CPPFLAGS =3D $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM) <br>=C2=A0cm=
p_test_CCASFLAGS =3D $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM) <br>=C2=A0grub_me=
nulst2cfg_SOURCES =3D grub-core/lib/i386/pc/vesa_modes_table.c grub-core/li=
b/legacy_parse.c grub-core/osdep/init.c util/grub-menulst2cfg.c <br>=C2=A0n=
odist_grub_menulst2cfg_SOURCES =3D <br>-grub_menulst2cfg_LDADD =3D libgrubm=
ods.a libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) =
$(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) <br>+grub_menulst2cfg_LDA=
DD =3D libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgn=
u.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread<=
br>=C2=A0grub_menulst2cfg_CFLAGS =3D $(AM_CFLAGS) $(CFLAGS_PROGRAM) <br>=C2=
=A0grub_menulst2cfg_LDFLAGS =3D $(AM_LDFLAGS) $(LDFLAGS_PROGRAM) <br>=C2=A0=
grub_menulst2cfg_CPPFLAGS =3D $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM) <br>=C2=A0=
grub_menulst2cfg_CCASFLAGS =3D $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM) <br>=C2=
=A0grub_syslinux2cfg_SOURCES =3D grub-core/disk/host.c grub-core/kern/emu/a=
rgp_common.c grub-core/kern/emu/hostfs.c grub-core/lib/getline.c grub-core/=
lib/syslinux_parse.c grub-core/osdep/init.c util/grub-syslinux2cfg.c <br>=
=C2=A0nodist_grub_syslinux2cfg_SOURCES =3D <br>-grub_syslinux2cfg_LDADD =3D=
 libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(=
LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) <br>+grub_syslin=
ux2cfg_LDADD =3D libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gn=
ulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) =
-lpthread<br>=C2=A0grub_syslinux2cfg_CFLAGS =3D $(AM_CFLAGS) $(CFLAGS_PROGR=
AM) <br>=C2=A0grub_syslinux2cfg_LDFLAGS =3D $(AM_LDFLAGS) $(LDFLAGS_PROGRAM=
) <br>=C2=A0grub_syslinux2cfg_CPPFLAGS =3D $(AM_CPPFLAGS) $(CPPFLAGS_PROGRA=
M) <br>=C2=A0grub_syslinux2cfg_CCASFLAGS =3D $(AM_CCASFLAGS) $(CCASFLAGS_PR=
OGRAM) <br>=C2=A0grub_glue_efi_SOURCES =3D grub-core/kern/emu/argp_common.c=
 grub-core/osdep/init.c util/glue-efi.c util/grub-glue-efi.c <br>=C2=A0nodi=
st_grub_glue_efi_SOURCES =3D <br>-grub_glue_efi_LDADD =3D libgrubmods.a lib=
grubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVM=
APPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) <br>+grub_glue_efi_LDADD =3D libgr=
ubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINT=
L) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lpthread<br>=C2=A0gru=
b_glue_efi_CFLAGS =3D $(AM_CFLAGS) $(CFLAGS_PROGRAM) <br>=C2=A0grub_glue_ef=
i_LDFLAGS =3D $(AM_LDFLAGS) $(LDFLAGS_PROGRAM) <br>=C2=A0grub_glue_efi_CPPF=
LAGS =3D $(AM_CPPFLAGS) $(CPPFLAGS_PROGRAM) <br>=C2=A0grub_glue_efi_CCASFLA=
GS =3D $(AM_CCASFLAGS) $(CCASFLAGS_PROGRAM) <br>=C2=A0grub_render_label_SOU=
RCES =3D grub-core/disk/host.c grub-core/kern/emu/argp_common.c grub-core/k=
ern/emu/hostfs.c grub-core/osdep/init.c util/grub-render-label.c util/rende=
r-label.c <br>=C2=A0nodist_grub_render_label_SOURCES =3D <br>-grub_render_l=
abel_LDADD =3D libgrubmods.a libgrubkern.a libgrubgcry.a grub-core/lib/gnul=
ib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) <b=
r>+grub_render_label_LDADD =3D libgrubmods.a libgrubkern.a libgrubgcry.a gr=
ub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAI=
R) $(LIBGEOM) -lpthread<br>=C2=A0grub_render_label_CFLAGS =3D $(AM_CFLAGS) =
$(CFLAGS_PROGRAM) <br>=C2=A0grub_render_label_LDFLAGS =3D $(AM_LDFLAGS) $(L=
DFLAGS_PROGRAM) <br>=C2=A0grub_render_label_CPPFLAGS =3D $(AM_CPPFLAGS) $(C=
PPFLAGS_PROGRAM) <br>=C2=A0grub_render_label_CCASFLAGS =3D $(AM_CCASFLAGS) =
$(CCASFLAGS_PROGRAM) <br>=C2=A0grub_file_SOURCES =3D grub-core/commands/fil=
e.c grub-core/commands/file32.c grub-core/commands/file64.c grub-core/disk/=
host.c grub-core/io/offset.c grub-core/kern/elf.c grub-core/kern/emu/hostfs=
.c grub-core/loader/i386/xen_file.c grub-core/loader/i386/xen_file32.c grub=
-core/loader/i386/xen_file64.c grub-core/loader/lzss.c grub-core/loader/mac=
ho.c grub-core/loader/macho32.c grub-core/loader/macho64.c grub-core/osdep/=
init.c util/grub-file.c util/render-label.c <br>=C2=A0nodist_grub_file_SOUR=
CES =3D <br>-grub_file_LDADD =3D libgrubmods.a libgrubkern.a libgrubgcry.a =
grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVP=
AIR) $(LIBGEOM) <br>+grub_file_LDADD =3D libgrubmods.a libgrubkern.a libgru=
bgcry.a grub-core/lib/gnulib/libgnu.a $(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) =
$(LIBNVPAIR) $(LIBGEOM) -lpthread<br>=C2=A0grub_file_CFLAGS =3D $(AM_CFLAGS=
) $(CFLAGS_PROGRAM) <br>=C2=A0grub_file_LDFLAGS =3D $(AM_LDFLAGS) $(LDFLAGS=
_PROGRAM) <br>=C2=A0grub_file_CPPFLAGS =3D $(AM_CPPFLAGS) $(CPPFLAGS_PROGRA=
M)=C2=A0<br><br># gcrypt/grypt.h uses &quot;size_t&quot;, not &quot;grub_si=
ze_t&quot;, which conflicts under AROS, with the definitions in crypt.h.<br=
><br>diff -ruN grub-2.14/include/grub/gcrypt/gcrypt.h grub-2.14.aros/includ=
e/grub/gcrypt/gcrypt.h<br>--- grub-2.14/include/grub/gcrypt/gcrypt.h	2026-0=
1-14 18:26:43.000000000 +0000<br>+++ grub-2.14.aros/include/grub/gcrypt/gcr=
ypt.h	2026-01-25 09:25:25.119016341 +0000<br>@@ -2312,13 +2312,13 @@<br>=C2=
=A0gpg_err_code_t _gcry_kdf_open (gcry_kdf_hd_t *hd, int algo, int subalgo,=
<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const unsigned long *param,<br>=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 unsigned int paramlen,<br>- =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 const void *passphrase, size_t passphraselen,<br>-=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const void *salt, size_t saltlen,<br>- =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 const void *key, size_t keylen,<br>- =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 const void *ad, size_t adlen);<br>+ =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 const void *passphrase, grub_size_t passphraselen,<br>+ =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 const void *salt, grub_size_t saltlen,<br>+ =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 const void *key, grub_size_t keylen,<br>+ =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 const void *ad, grub_size_t adlen);<br>=C2=A0gc=
ry_err_code_t _gcry_kdf_compute (gcry_kdf_hd_t h,<br>=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const struct gcry_kdf_thread_ops *ops);<br>=
-gpg_err_code_t _gcry_kdf_final (gcry_kdf_hd_t h, size_t resultlen, void *r=
esult);<br>+gpg_err_code_t _gcry_kdf_final (gcry_kdf_hd_t h, grub_size_t re=
sultlen, void *result);<br>=C2=A0void _gcry_kdf_close (gcry_kdf_hd_t h);<br=
>=C2=A0<br># in=C2=A0grub-core/osdep/basic/no_platform.c=C2=A0grub_install_=
register_efi needs adjusted to return int, not void.<br><br>diff -ruN grub-=
2.14/grub-core/osdep/basic/no_platform.c grub-2.14.aros/grub-core/osdep/bas=
ic/no_platform.c<br>--- grub-2.14/grub-core/osdep/basic/no_platform.c	2018-=
11-24 17:13:02.000000000 +0000<br>+++ grub-2.14.aros/grub-core/osdep/basic/=
no_platform.c	2026-01-14 18:26:54.000000000 +0000<br>@@ -30,12 +30,13 @@<br=
>=C2=A0 =C2=A0grub_util_error (&quot;%s&quot;, _(&quot;no IEEE1275 routines=
 are available for your platform&quot;));<br>=C2=A0}<br>=C2=A0<br>-void<br>=
+int<br>=C2=A0grub_install_register_efi (grub_device_t efidir_grub_dev,<br>=
=C2=A0			 =C2=A0 const char *efifile_path,<br>=C2=A0			 =C2=A0 const char *=
efi_distributor)<br>=C2=A0{<br>=C2=A0 =C2=A0grub_util_error (&quot;%s&quot;=
, _(&quot;no EFI routines are available for your platform&quot;));<br>+ =C2=
=A0return 0;<br>=C2=A0}<br>=C2=A0<br>=C2=A0void<br><br># in grub-core/osdep=
/aros getroot.c, hostdisk.c and relpath.c include &lt;dos/filsystem.h&gt; w=
hich isnt needed and does not exist.<br><br>diff -ruN grub-2.14/grub-core/o=
sdep/aros/getroot.c grub-2.14.aros/grub-core/osdep/aros/getroot.c<br>--- gr=
ub-2.14/grub-core/osdep/aros/getroot.c	2022-03-14 14:58:43.000000000 +0000<=
br>+++ grub-2.14.aros/grub-core/osdep/aros/getroot.c	2026-01-14 18:26:54.00=
0000000 +0000<br>@@ -29,7 +29,6 @@<br>=C2=A0<br>=C2=A0#include &lt;string.h=
&gt;<br>=C2=A0#include &lt;dos/dos.h&gt;<br>-#include &lt;dos/filesystem.h&=
gt;<br>=C2=A0#include &lt;dos/exall.h&gt;<br>=C2=A0#include &lt;proto/dos.h=
&gt;<br>=C2=A0#include &lt;proto/exec.h&gt;<br>diff -ruN grub-2.14/grub-cor=
e/osdep/aros/hostdisk.c grub-2.14.aros/grub-core/osdep/aros/hostdisk.c<br>-=
-- grub-2.14/grub-core/osdep/aros/hostdisk.c	2026-01-08 18:11:49.000000000 =
+0000<br>+++ grub-2.14.aros/grub-core/osdep/aros/hostdisk.c	2026-01-14 18:2=
6:54.000000000 +0000<br>@@ -45,7 +45,6 @@<br>=C2=A0<br>=C2=A0#include &lt;s=
tring.h&gt;<br>=C2=A0#include &lt;dos/dos.h&gt;<br>-#include &lt;dos/filesy=
stem.h&gt;<br>=C2=A0#include &lt;dos/exall.h&gt;<br>=C2=A0#include &lt;prot=
o/dos.h&gt;<br>=C2=A0#include &lt;devices/hardblocks.h&gt;<br>diff -ruN gru=
b-2.14/grub-core/osdep/aros/relpath.c grub-2.14.aros/grub-core/osdep/aros/r=
elpath.c<br>--- grub-2.14/grub-core/osdep/aros/relpath.c	2018-11-24 17:13:0=
2.000000000 +0000<br>+++ grub-2.14.aros/grub-core/osdep/aros/relpath.c	2026=
-01-14 18:26:54.000000000 +0000<br>@@ -29,7 +29,6 @@<br>=C2=A0<br>=C2=A0#in=
clude &lt;string.h&gt;<br>=C2=A0#include &lt;dos/dos.h&gt;<br>-#include &lt=
;dos/filesystem.h&gt;<br>=C2=A0#include &lt;dos/exall.h&gt;<br>=C2=A0#inclu=
de &lt;proto/dos.h&gt;<br>=C2=A0#include &lt;proto/exec.h&gt;<br><br># Unde=
r clang it fails checking if the linker accepts --image-base,0x400000<br><b=
r>checking whether target compiler is working... yes<br>checking whether th=
e linker accepts -Wl,--image-base,0x400000... yes<br>configure: error: ccac=
he /home/kalamatee/builds/AROS/pc-llvm-x86_64/bin/linux-x86_64/tools/crosst=
ools/bin/clang cannot link at address 0x2000<br>make[1]: *** [mmakefile:617=
: /home/kalamatee/builds/AROS/pc-llvm-x86_64/bin/pc-x86_64/gen/arch/all-pc/=
boot/grub2-aros/grub/.configured] Error 1<br><br># With GCC grub-mkimage fa=
ils ...<br><br>Creating /home/kalamatee/builds/AROS/pc-gcc15-x86_46/bin/pc-=
x86_64/AROS/efi/BOOT/grub...<br>../grub-mkimage: error: `./kernel.img&#39; =
is miscompiled: its start address is 0x9054 instead of 0x9000: ld.gold bug?=
.<br>make[1]: *** [mmakefile:1449: grub2-pc-iso-setup] Error 1<br>make[1]: =
*** Waiting for unfinished jobs....<br><br>Any suggestions to fix this woul=
d be much appreciated.<br><br><br><br></div></div>

--000000000000d032a10649357d7e--


--===============1563790972223266554==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1563790972223266554==--

