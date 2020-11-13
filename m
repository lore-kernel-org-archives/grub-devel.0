Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kdfVh-0005iE-RG
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2020 15:17:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:39992)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1kdfVd-0005hU-Qx
 for grub-devel@gnu.org; Fri, 13 Nov 2020 15:17:27 -0500
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630]:40179)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1kdfVb-0005ur-HB
 for grub-devel@gnu.org; Fri, 13 Nov 2020 15:17:25 -0500
Received: by mail-ej1-x630.google.com with SMTP id oq3so15419166ejb.7
 for <grub-devel@gnu.org>; Fri, 13 Nov 2020 12:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=PY2JRXQDEqKpbBEPpFf3iYwm1su157M7TbtimgBpgmU=;
 b=Iw4D3bj3z9vKLVYqE1adwgMgUPrJYAovmN61lgZW1xJuAlWlE0U0xCZg7Mq28YUNN8
 2Pf5/c5bmQy5VIO0/ugluNidyZHMNvUJpn8LyTdKzl/yLMSiAxBChpjxK7857Fyc5elW
 j8es19cbeUyfePTdBItFXFcY+p5qYDz/ZCKRXmtshzQYBbjmX4MqcOZy6hLe2OOgPgfz
 Q1yzZWk7Cfh86jWg4lyW3w1H/jnKzePo3NdOoFrhsEnVr7Lbx3BrCbVgk91NLCuO+DLi
 KuYQOxdQTuxDS/dftudvDAaROSkD+QsvQ0JSh5oz9IcBeV8LQvcoCyqt+6mwqAt9LDAR
 BRkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=PY2JRXQDEqKpbBEPpFf3iYwm1su157M7TbtimgBpgmU=;
 b=Eag2drPD6Lsdu8gwdJRiRAZH2uJfdTnJNHhj5l8YuP/uzly+bkU7g+TTjSi1q6k4XA
 eHOIkj7yt1V6RHLLueQq2gkgF2wWEFXUqXr4Mq92PTanKa19NtL+fgc2lwFrAf9n74yw
 urF8GcxPTOFz4X+ZXMOcscYKmCa+VbMNRmb31RR+jHCUZ/UsJ04lGb9spR0WR132v+g5
 S4G+Weh/fmVusMQXd4MLPUBpjm34hObDxk1tCNH8/UTwrEvCbdXsrrUYw8J0AY2SZ5I1
 eAM8aYv+yYCEPyWi5pBKrNmjla6aosqmW6rjqpEPHewddBWmDWN5FAMgIN1mEvUAZjsv
 +PVg==
X-Gm-Message-State: AOAM531Uip9R8fv0xCpgkcZ0MO3RK9huYs1khQz7ST0ExIY/MXDOHA4k
 zQ0S6+4mXnWnwzC7URAXPLYPmL42XBCH+Fue7/WqAXm1lMU=
X-Google-Smtp-Source: ABdhPJzhqi6SwGib7inzrdZRQ3sfF1OvYwzgMCTa3MjKl4srtWeuuHzi6Uhbm3ZHG7E4fyt643sRxsM9peIF27WJRlE=
X-Received: by 2002:a17:906:374b:: with SMTP id
 e11mr3593596ejc.339.1605298641272; 
 Fri, 13 Nov 2020 12:17:21 -0800 (PST)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 13 Nov 2020 21:17:10 +0100
Message-ID: <CAEaD8JNPiTjNHWquD34Eh4Oj=xROt30-BaQ5whydwPaWAU3wdg@mail.gmail.com>
Subject: [PATCH v4 2/2] Document new limitations on MBR gap support
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::630;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x630.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 13 Nov 2020 20:17:27 -0000

From 9adf27de26242ad662989e279729d3148e3ecab2 Mon Sep 17 00:00:00 2001
From: Vladimir Serbinenko <phcoder@gmail.com>
Date: Tue, 10 Nov 2020 20:23:56 +0100
Subject: [PATCH 2/2] Document new limitations on MBR gap support

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>
---
 docs/grub.texi | 43 ++++++++++++++++++++++++++++++++-----------
 1 file changed, 32 insertions(+), 11 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 37f7ce7da..d6ce0999f 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -829,25 +829,46 @@ four primary partitions and additional logical
partitions.  With this
 partition table format, there are two ways to install GRUB: it can be
 embedded in the area between the MBR and the first partition (called by
 various names, such as the "boot track", "MBR gap", or "embedding area", and
-which is usually at least 31 KiB), or the core image can be installed in a
+which is usually at least 1000 KiB), or the core image can be installed in a
 file system and a list of the blocks that make it up can be stored in the
 first sector of that partition.

-Each of these has different problems.  There is no way to reserve space in
+Modern tools usually leave MBR gap of at least 1023 KiB. This amount is
+sufficient to cover most configurations. Hence this value is recommended
+by the GRUB team.
+
+Historically many tools left only 31 KiB of space. This is not enough to
+parse reliably difficult structures like btrfs, zfs, raid or lvm, or to
+use difficult disk access methods like ahci. Hence GRUB will warn if attempted
+to install into small MBR gap except in a small number of configurations
+that were grandfathered. The grandfathered config must:
+
+* use biosdisk as disk access module for @file{/boot}
+* not use any additional partition maps to access @file{/boot}
+* @file{/boot} must be on one of following filesystems:
+   * AFFS, AFS, BFS, cpio, newc, odc, ext2/3/4, FAT, exFAT,
+   F2FS, HFS, uncompressed HFS+, ISO9660, JFS, Minix, Minix2, Minix3, NILFS2,
+   NTFS, REISERFS, ROMFS, SFS, tar, UDF, UFS1, UFS2, XFS
+
+MBR gap has few technical problems.  There is no way to reserve space in
 the embedding area with complete safety, and some proprietary software is
 known to use it to make it difficult for users to work around licensing
-restrictions; and systems are sometimes partitioned without leaving enough
-space before the first partition.  On the other hand, installing to a
-filesystem means that GRUB is vulnerable to its blocks being moved around by
-filesystem features such as tail packing, or even by aggressive fsck
-implementations, so this approach is quite fragile; and this approach can
-only be used if the @file{/boot} filesystem is on the same disk that the
-BIOS boots from, so that GRUB does not have to rely on guessing BIOS drive
-numbers.
+restrictions. GRUB works it around by detecting sectors by other software and
+avoiding them and protecting its own sectors using Reed-Solomon encoding.
+
+GRUB team recommends having MBR gap of at least 1000 KiB
+
+Should it be not possible GRUB has support for a fallback solution which is
+heavily recommended against. Installing to a filesystem means that GRUB is
+vulnerable to its blocks being moved around by filesystem features such as
+tail packing, or even by aggressive fsck implementations, so this approach
+is quite fragile; and this approach can only be used if the @file{/boot}
+filesystem is on the same disk that the BIOS boots from, so that GRUB does
+not have to rely on guessing BIOS drive numbers.

 The GRUB development team generally recommends embedding GRUB before the
 first partition, unless you have special requirements.  You must ensure that
-the first partition starts at least 31 KiB (63 sectors) from the start of
+the first partition starts at least 1000 KiB (2000 sectors) from the start of
 the disk; on modern disks, it is often a performance advantage to align
 partitions on larger boundaries anyway, so the first partition might start 1
 MiB from the start of the disk.
-- 
2.20.1

-- 
Regards
Vladimir 'phcoder' Serbinenko

