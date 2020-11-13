Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kdfgT-0000wo-Hf
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2020 15:28:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45140)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1kdfgS-0000vF-20
 for grub-devel@gnu.org; Fri, 13 Nov 2020 15:28:36 -0500
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f]:36935)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1kdfgM-0007vr-QU
 for grub-devel@gnu.org; Fri, 13 Nov 2020 15:28:35 -0500
Received: by mail-ed1-x52f.google.com with SMTP id cq7so12241201edb.4
 for <grub-devel@gnu.org>; Fri, 13 Nov 2020 12:28:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=E1UhokC9Yyq+AW4VplmoMMw69MIZy4t84Q6+Fw7F3sw=;
 b=EFY2AekAUcjE8j6HqvCqzOQNnJgHX1HQHwJF8rMEJvAaiWAZgkN1FGl3Hdc+GDpPxv
 H0xv4CI3HGFFU/SyKOEpZJVmxAE+2POtIS9mL/dbl9vXFvPzklI7lR/qBr2unVrDv0SC
 Da+bwstXxrS+JquajZxaLDtkIJj5sDwPE0/wf8Jau75pCbbmsygTaB4BcRoiMaNvyiUF
 VrZxByYOv5inmDu+8Y/a9U6glHtlzoV67pghyY/KIRDAtCXYPn4vlE3BRku/EN4T7261
 qs9vTUy387BFeEbe/Vk3cMp6tV+6in5+l+6AJsVASsl5xnw8a1QSuIKNJ788Lcw6SEXi
 Pw2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=E1UhokC9Yyq+AW4VplmoMMw69MIZy4t84Q6+Fw7F3sw=;
 b=C88KSyziv60IYvv/KIv53j6S5WlusfIBEf7pSWcaYkHHcsQvfOHobbTNek9ydYi2ry
 9j6C5DxTzDD12POF/g7ny3q1aN9BjdYbj9s0xtdnQGqDeqm8m+hySYiNoxnotNMKoLTH
 AAhAvyGsRHRJ/vFePkDw37b097llhV6f96rCQKnjqoUBNWHJlLHEPUIL/j1YDzBMl/DW
 KFq1G1eXT+CDAT91Q0PoGf932HWKPmLcPjom19/b3DXXEDYCZ+qeuk5Zrp9hJNC4pqnL
 ofL8puU/4AFOoUH8lXDce8O9LbhAYReA2eTl2Ixw107ILrUPGutOabdaJQcvtdcgbe2v
 O+ng==
X-Gm-Message-State: AOAM532e4kgyGQ/HKe0mF66XQwo+WusXqEFjhWsGdOBkB7T3NbXoVRLG
 EJajTtAA2HCX3OA4T1cYhQNSV/Hn5KdcxEP7IGpGFiOR36k=
X-Google-Smtp-Source: ABdhPJzulxaymdEGiuwcD+rHrDj9w8Lq+9/MwzOxtYsp1Ydy86ZuVWj5QxXpIRb+qaYxUqvH/Mn22Jo+VA/G2MMgnIg=
X-Received: by 2002:aa7:df89:: with SMTP id b9mr4493588edy.335.1605299308860; 
 Fri, 13 Nov 2020 12:28:28 -0800 (PST)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 13 Nov 2020 21:28:16 +0100
Message-ID: <CAEaD8JMSuuVVzmJS6Vb-R0xDe-7SPa7915SoaQzTwDjfZsfHmQ@mail.gmail.com>
Subject: [PATCH v5 2/2] Document new limitations on MBR gap support
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::52f;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x52f.google.com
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
X-List-Received-Date: Fri, 13 Nov 2020 20:28:36 -0000

From 4bd2f59773bec11ad7be1ced5b49edbf44d711f2 Mon Sep 17 00:00:00 2001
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

