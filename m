Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8A81AC4345F
	for <grub-devel@archiver.kernel.org>; Sun, 28 Apr 2024 10:48:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s124J-0000ri-59; Sun, 28 Apr 2024 06:47:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s124C-0000r2-HW
 for grub-devel@gnu.org; Sun, 28 Apr 2024 06:47:33 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s1246-0004sL-6o
 for grub-devel@gnu.org; Sun, 28 Apr 2024 06:47:32 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-2dd6c160eaaso43796191fa.1
 for <grub-devel@gnu.org>; Sun, 28 Apr 2024 03:47:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1714301241; x=1714906041; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=clwr1+tewYU1P4Tx0Ws+9STq6rzXBXNfcHseGCl76h4=;
 b=lc3SAiEUJ2WX61l1/enHKieW7R0Qed4ZhSP3jW5m/dna7NjDzPeGPo0379CMmYZcu6
 cLlwCM87LkGn8Nxh2+Mb+uRVP5omc7RY1Beh8C0SwHF+8l3f2Y0MaBugygv1Mow+1BY6
 hHstd8g8L19dM9R2sUhBCApZl+wdvcSvpuYJQiZMjN4X4/aNub5H1nOCFZmtkhZBgZC6
 bBPewZF30BoKU6Jxfp0Vd32FvpQX6/oiIg+69behlcLDRj4Qx1NR0A6JuExWu2P9huuW
 ygfh14w4AEx0dSqoNNZDQlDYconVh30MCS27lAuWNkt5IJR+Qw42VZkEYm5J8AUTaLA5
 QCpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714301241; x=1714906041;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=clwr1+tewYU1P4Tx0Ws+9STq6rzXBXNfcHseGCl76h4=;
 b=Vz2ZC5LzdDVjKw2B8s3GaXu/GQkZvTf5VBehZ7bQiFUZiYPb9kgBP2UssdQN5/U0Mq
 xwd3D/LC14iikyJ5A2GagiK165gBB9t3JShvAt01UuPbKTiAKUEjQIfUY6OX243SDEsb
 mBcCDBBXiBfqLK0ZpYIU4/VuM9I7fuqjN3SUwIfvduz1nkivNHKGbO2AN3eXzSKvSzlO
 rtTofrTDSPukS2pt/9sqprAjUxdEvi6WuRSI6VSdjSMjtoOPZLH77jOmWM2xzZ5jaTIc
 ABfMK5S3DemR1PtjkaNran0UkEWpNXukUpJ7QgdD1PmhdVdSi1mO9rAcRmOsXvwyOVmt
 Ah8g==
X-Gm-Message-State: AOJu0YzyfWQPEXn+JnHNVW3jA6osepSfJ+1E5zOff/1vWi3OdWA9S1oo
 /VF2R0q6dUMHIR5wyL0eD+37ktnRCOd0cKolDDQDEr6XEDGad79R+oKbKFZpMjiUdaQE2NnMPwx
 DRKwqTDlZ77BS5je+ulGyMvcc59TMkmdNTRc=
X-Google-Smtp-Source: AGHT+IFXb6yfibziago0NwEQhe+ONkSQMehuH3nGIvQwdGYoll0AnnVuWkEayoa/nH0VTABw1SF5denPpfXfp+O/Lik=
X-Received: by 2002:a2e:b987:0:b0:2dd:66ea:5fbd with SMTP id
 p7-20020a2eb987000000b002dd66ea5fbdmr4629360ljp.44.1714301240445; Sun, 28 Apr
 2024 03:47:20 -0700 (PDT)
MIME-Version: 1.0
References: <20240424093019.1865982-1-zhaoyifan@sjtu.edu.cn>
 <20240424093019.1865982-2-zhaoyifan@sjtu.edu.cn>
In-Reply-To: <20240424093019.1865982-2-zhaoyifan@sjtu.edu.cn>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 28 Apr 2024 15:47:10 +0500
Message-ID: <CAEaD8JORUTo2Y6AoH2GKW0cA0e8iPUywE49O5YRwx6hE8f-UyQ@mail.gmail.com>
Subject: Re: [PATCH v8 1/2] fs/erofs: Add support for EROFS
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::232;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x232.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============6919067514484042025=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6919067514484042025==
Content-Type: multipart/alternative; boundary="0000000000007991d4061725dc23"

--0000000000007991d4061725dc23
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Not a full review. Please don't put new functions like strnlen into kernel
of they are useful only to one module. Kernel size is restricted to a
different degree on some platforms

Le mer. 24 avr. 2024, 14:31, Yifan Zhao <zhaoyifan@sjtu.edu.cn> a =C3=A9cri=
t :

> EROFS [1] is a lightweight read-only filesystem designed for performance
> which has already been shipped in most Linux distributions as well as
> widely
> used in several scenarios, such as Android system partitions, container
> images, and rootfs for embedded devices.
>
> This patch brings EROFS uncompressed support. Now, it's possible to boot
> directly through GRUB with an EROFS rootfs.
>
> EROFS compressed files will be supported later since it has more work to
> polish.
>
> [1] https://erofs.docs.kernel.org
>
> Signed-off-by: Yifan Zhao <zhaoyifan@sjtu.edu.cn>
> ---
>  INSTALL                     |   8 +-
>  Makefile.util.def           |   1 +
>  docs/grub.texi              |   3 +-
>  grub-core/Makefile.core.def |   5 +
>  grub-core/fs/erofs.c        | 984 ++++++++++++++++++++++++++++++++++++
>  grub-core/kern/misc.c       |  14 +
>  include/grub/misc.h         |   1 +
>  7 files changed, 1011 insertions(+), 5 deletions(-)
>  create mode 100644 grub-core/fs/erofs.c
>
> diff --git a/INSTALL b/INSTALL
> index 8d9207c84..84030c9f4 100644
> --- a/INSTALL
> +++ b/INSTALL
> @@ -77,15 +77,15 @@ Prerequisites for make-check:
>
>  * If running a Linux kernel the following modules must be loaded:
>    - fuse, loop
> -  - btrfs, ext4, f2fs, fat, hfs, hfsplus, jfs, mac-roman, minix, nilfs2,
> +  - btrfs, erofs, ext4, f2fs, fat, hfs, hfsplus, jfs, mac-roman, minix,
> nilfs2,
>      reiserfs, udf, xfs
>    - On newer kernels, the exfat kernel modules may be used instead of th=
e
>      exfat FUSE filesystem
>  * The following are Debian named packages required mostly for the full
>    suite of filesystem testing (but some are needed by other tests as
> well):
> -  - btrfs-progs, dosfstools, e2fsprogs, exfat-utils, f2fs-tools, genromf=
s,
> -    hfsprogs, jfsutils, nilfs-tools, ntfs-3g, reiserfsprogs,
> squashfs-tools,
> -    reiserfsprogs, udftools, xfsprogs, zfs-fuse
> +  - btrfs-progs, dosfstools, e2fsprogs, erofs-utils, exfat-utils,
> f2fs-tools,
> +    genromfs, hfsprogs, jfsutils, nilfs-tools, ntfs-3g, reiserfsprogs,
> +    squashfs-tools, reiserfsprogs, udftools, xfsprogs, zfs-fuse
>    - exfat-fuse, if not using the exfat kernel module
>    - gzip, lzop, xz-utils
>    - attr, cpio, g++, gawk, parted, recode, tar, util-linux
> diff --git a/Makefile.util.def b/Makefile.util.def
> index 9432365a9..8d3bc107f 100644
> --- a/Makefile.util.def
> +++ b/Makefile.util.def
> @@ -98,6 +98,7 @@ library =3D {
>    common =3D grub-core/fs/cpio_be.c;
>    common =3D grub-core/fs/odc.c;
>    common =3D grub-core/fs/newc.c;
> +  common =3D grub-core/fs/erofs.c;
>    common =3D grub-core/fs/ext2.c;
>    common =3D grub-core/fs/fat.c;
>    common =3D grub-core/fs/exfat.c;
> diff --git a/docs/grub.texi b/docs/grub.texi
> index a225f9a88..396f711df 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -353,6 +353,7 @@ blocklist notation. The currently supported filesyste=
m
> types are @dfn{Amiga
>  Fast FileSystem (AFFS)}, @dfn{AtheOS fs}, @dfn{BeFS},
>  @dfn{BtrFS} (including raid0, raid1, raid10, gzip and lzo),
>  @dfn{cpio} (little- and big-endian bin, odc and newc variants),
> +@dfn{EROFS} (only uncompressed support for now),
>  @dfn{Linux ext2/ext3/ext4}, @dfn{DOS FAT12/FAT16/FAT32},
>  @dfn{exFAT}, @dfn{F2FS}, @dfn{HFS}, @dfn{HFS+},
>  @dfn{ISO9660} (including Joliet, Rock-ridge and multi-chunk files),
> @@ -6267,7 +6268,7 @@ assumed to be encoded in UTF-8.
>  NTFS, JFS, UDF, HFS+, exFAT, long filenames in FAT, Joliet part of
>  ISO9660 are treated as UTF-16 as per specification. AFS and BFS are read
>  as UTF-8, again according to specification. BtrFS, cpio, tar, squash4,
> minix,
> -minix2, minix3, ROMFS, ReiserFS, XFS, ext2, ext3, ext4, FAT (short names=
),
> +minix2, minix3, ROMFS, ReiserFS, XFS, EROFS, ext2, ext3, ext4, FAT (shor=
t
> names),
>  F2FS, RockRidge part of ISO9660, nilfs2, UFS1, UFS2 and ZFS are assumed
>  to be UTF-8. This might be false on systems configured with legacy chars=
et
>  but as long as the charset used is superset of ASCII you should be able =
to
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 007ff628e..8b4dbcd66 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -1442,6 +1442,11 @@ module =3D {
>    common =3D fs/odc.c;
>  };
>
> +module =3D {
> +  name =3D erofs;
> +  common =3D fs/erofs.c;
> +};
> +
>  module =3D {
>    name =3D ext2;
>    common =3D fs/ext2.c;
> diff --git a/grub-core/fs/erofs.c b/grub-core/fs/erofs.c
> new file mode 100644
> index 000000000..13f92e71a
> --- /dev/null
> +++ b/grub-core/fs/erofs.c
> @@ -0,0 +1,984 @@
> +/* erofs.c - Enhanced Read-Only File System */
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2024 Free Software Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#include <grub/disk.h>
> +#include <grub/dl.h>
> +#include <grub/err.h>
> +#include <grub/file.h>
> +#include <grub/fs.h>
> +#include <grub/fshelp.h>
> +#include <grub/misc.h>
> +#include <grub/mm.h>
> +#include <grub/safemath.h>
> +#include <grub/types.h>
> +
> +GRUB_MOD_LICENSE ("GPLv3+");
> +
> +#define EROFS_SUPER_OFFSET     1024
> +#define EROFS_MAGIC            0xE0F5E1E2
> +#define EROFS_ISLOTBITS                5
> +
> +#define EROFS_FEATURE_INCOMPAT_CHUNKED_FILE    0x00000004
> +#define EROFS_ALL_FEATURE_INCOMPAT
>  EROFS_FEATURE_INCOMPAT_CHUNKED_FILE
> +
> +struct grub_erofs_super
> +{
> +  grub_uint32_t magic;
> +  grub_uint32_t checksum;
> +  grub_uint32_t feature_compat;
> +  grub_uint8_t log2_blksz;
> +  grub_uint8_t sb_extslots;
> +
> +  grub_uint16_t root_nid;
> +  grub_uint64_t inos;
> +
> +  grub_uint64_t build_time;
> +  grub_uint32_t build_time_nsec;
> +  grub_uint32_t blocks;
> +  grub_uint32_t meta_blkaddr;
> +  grub_uint32_t xattr_blkaddr;
> +  grub_packed_guid_t uuid;
> +  grub_uint8_t volume_name[16];
> +  grub_uint32_t feature_incompat;
> +
> +  union
> +  {
> +    grub_uint16_t available_compr_algs;
> +    grub_uint16_t lz4_max_distance;
> +  } GRUB_PACKED u1;
> +
> +  grub_uint16_t extra_devices;
> +  grub_uint16_t devt_slotoff;
> +  grub_uint8_t log2_dirblksz;
> +  grub_uint8_t xattr_prefix_count;
> +  grub_uint32_t xattr_prefix_start;
> +  grub_uint64_t packed_nid;
> +  grub_uint8_t reserved2[24];
> +} GRUB_PACKED;
> +
> +#define EROFS_INODE_LAYOUT_COMPACT     0
> +#define EROFS_INODE_LAYOUT_EXTENDED    1
> +
> +#define EROFS_INODE_FLAT_PLAIN         0
> +#define EROFS_INODE_COMPRESSED_FULL    1
> +#define EROFS_INODE_FLAT_INLINE                2
> +#define EROFS_INODE_COMPRESSED_COMPACT 3
> +#define EROFS_INODE_CHUNK_BASED                4
> +
> +#define EROFS_I_VERSION_MASKS          0x01
> +#define EROFS_I_DATALAYOUT_MASKS       0x07
> +
> +#define EROFS_I_VERSION_BIT    0
> +#define EROFS_I_DATALAYOUT_BIT 1
> +
> +struct grub_erofs_inode_chunk_info
> +{
> +  grub_uint16_t format;
> +  grub_uint16_t reserved;
> +} GRUB_PACKED;
> +
> +#define EROFS_CHUNK_FORMAT_BLKBITS_MASK        0x001F
> +#define EROFS_CHUNK_FORMAT_INDEXES     0x0020
> +
> +#define EROFS_BLOCK_MAP_ENTRY_SIZE     4
> +#define EROFS_MAP_MAPPED               0x02
> +
> +#define EROFS_NULL_ADDR                        1
> +#define EROFS_NAME_LEN                 255
> +#define EROFS_MIN_LOG2_BLOCK_SIZE      9
> +#define EROFS_MAX_LOG2_BLOCK_SIZE      16
> +
> +struct grub_erofs_inode_chunk_index
> +{
> +  grub_uint16_t advise;
> +  grub_uint16_t device_id;
> +  grub_uint32_t blkaddr;
> +};
> +
> +union grub_erofs_inode_i_u
> +{
> +  grub_uint32_t compressed_blocks;
> +  grub_uint32_t raw_blkaddr;
> +
> +  grub_uint32_t rdev;
> +
> +  struct grub_erofs_inode_chunk_info c;
> +};
> +
> +struct grub_erofs_inode_compact
> +{
> +  grub_uint16_t i_format;
> +
> +  grub_uint16_t i_xattr_icount;
> +  grub_uint16_t i_mode;
> +  grub_uint16_t i_nlink;
> +  grub_uint32_t i_size;
> +  grub_uint32_t i_reserved;
> +
> +  union grub_erofs_inode_i_u i_u;
> +
> +  grub_uint32_t i_ino;
> +  grub_uint16_t i_uid;
> +  grub_uint16_t i_gid;
> +  grub_uint32_t i_reserved2;
> +} GRUB_PACKED;
> +
> +struct grub_erofs_inode_extended
> +{
> +  grub_uint16_t i_format;
> +
> +  grub_uint16_t i_xattr_icount;
> +  grub_uint16_t i_mode;
> +  grub_uint16_t i_reserved;
> +  grub_uint64_t i_size;
> +
> +  union grub_erofs_inode_i_u i_u;
> +
> +  grub_uint32_t i_ino;
> +
> +  grub_uint32_t i_uid;
> +  grub_uint32_t i_gid;
> +  grub_uint64_t i_mtime;
> +  grub_uint32_t i_mtime_nsec;
> +  grub_uint32_t i_nlink;
> +  grub_uint8_t i_reserved2[16];
> +} GRUB_PACKED;
> +
> +#define EROFS_FT_UNKNOWN       0
> +#define EROFS_FT_REG_FILE      1
> +#define EROFS_FT_DIR           2
> +#define EROFS_FT_CHRDEV                3
> +#define EROFS_FT_BLKDEV                4
> +#define EROFS_FT_FIFO          5
> +#define EROFS_FT_SOCK          6
> +#define EROFS_FT_SYMLINK       7
> +
> +struct grub_erofs_dirent
> +{
> +  grub_uint64_t nid;
> +  grub_uint16_t nameoff;
> +  grub_uint8_t file_type;
> +  grub_uint8_t reserved;
> +} GRUB_PACKED;
> +
> +struct grub_erofs_map_blocks
> +{
> +  grub_uint64_t m_pa;    /* physical address */
> +  grub_uint64_t m_la;    /* logical address */
> +  grub_uint64_t m_plen;  /* physical length */
> +  grub_uint64_t m_llen;  /* logical length */
> +  grub_uint32_t m_flags;
> +};
> +
> +struct grub_erofs_xattr_ibody_header
> +{
> +  grub_uint32_t h_reserved;
> +  grub_uint8_t h_shared_count;
> +  grub_uint8_t h_reserved2[7];
> +  grub_uint32_t h_shared_xattrs[0];
> +};
> +
> +struct grub_fshelp_node
> +{
> +  struct grub_erofs_data *data;
> +  struct grub_erofs_inode_extended inode;
> +
> +  grub_uint64_t ino;
> +  grub_uint8_t inode_type;
> +  grub_uint8_t inode_datalayout;
> +
> +  /* if the inode has been read into memory? */
> +  bool inode_loaded;
> +};
> +
> +struct grub_erofs_data
> +{
> +  grub_disk_t disk;
> +  struct grub_erofs_super sb;
> +
> +  struct grub_fshelp_node inode;
> +};
> +
> +#define erofs_blocksz(data) (((grub_uint32_t) 1) << data->sb.log2_blksz)
> +
> +static grub_uint64_t
> +erofs_iloc (grub_fshelp_node_t node)
> +{
> +  struct grub_erofs_super *sb =3D &node->data->sb;
> +
> +  return (grub_le_to_cpu32 (sb->meta_blkaddr) << sb->log2_blksz) +
> (node->ino << EROFS_ISLOTBITS);
> +}
> +
> +static grub_err_t
> +erofs_read_inode (struct grub_erofs_data *data, grub_fshelp_node_t node)
> +{
> +  struct grub_erofs_inode_compact *dic;
> +  grub_err_t err;
> +  grub_uint16_t i_format;
> +  grub_uint64_t addr =3D erofs_iloc (node);
> +
> +  dic =3D (struct grub_erofs_inode_compact *) &node->inode;
> +
> +  err =3D grub_disk_read (data->disk, addr >> GRUB_DISK_SECTOR_BITS,
> +                       addr & (GRUB_DISK_SECTOR_SIZE - 1),
> +                       sizeof (struct grub_erofs_inode_compact), dic);
> +  if (err !=3D GRUB_ERR_NONE)
> +    return err;
> +
> +  i_format =3D grub_le_to_cpu16 (dic->i_format);
> +  node->inode_type =3D (i_format >> EROFS_I_VERSION_BIT) &
> EROFS_I_VERSION_MASKS;
> +  node->inode_datalayout =3D (i_format >> EROFS_I_DATALAYOUT_BIT) &
> EROFS_I_DATALAYOUT_MASKS;
> +
> +  switch (node->inode_type)
> +    {
> +    case EROFS_INODE_LAYOUT_EXTENDED:
> +      addr +=3D sizeof (struct grub_erofs_inode_compact);
> +      err =3D grub_disk_read (
> +         data->disk, addr >> GRUB_DISK_SECTOR_BITS,
> +         addr & (GRUB_DISK_SECTOR_SIZE - 1),
> +         sizeof (struct grub_erofs_inode_extended) - sizeof (struct
> grub_erofs_inode_compact),
> +         (grub_uint8_t *) dic + sizeof (struct grub_erofs_inode_compact)=
);
> +      if (err !=3D GRUB_ERR_NONE)
> +       return err;
> +      break;
> +    case EROFS_INODE_LAYOUT_COMPACT:
> +      break;
> +    default:
> +      return grub_error (GRUB_ERR_BAD_FS, "invalid type %u @ inode %"
> PRIuGRUB_UINT64_T,
> +                        node->inode_type, node->ino);
> +    }
> +
> +  node->inode_loaded =3D true;
> +
> +  return 0;
> +}
> +
> +static grub_uint64_t
> +erofs_inode_size (grub_fshelp_node_t node)
> +{
> +  return node->inode_type =3D=3D EROFS_INODE_LAYOUT_COMPACT
> +            ? sizeof (struct grub_erofs_inode_compact)
> +            : sizeof (struct grub_erofs_inode_extended);
> +}
> +
> +static grub_uint64_t
> +erofs_inode_file_size (grub_fshelp_node_t node)
> +{
> +  struct grub_erofs_inode_compact *dic =3D (struct grub_erofs_inode_comp=
act
> *) &node->inode;
> +
> +  return node->inode_type =3D=3D EROFS_INODE_LAYOUT_COMPACT
> +            ? grub_le_to_cpu32 (dic->i_size)
> +            : grub_le_to_cpu64 (node->inode.i_size);
> +}
> +
> +static grub_uint32_t
> +erofs_inode_xattr_ibody_size (grub_fshelp_node_t node)
> +{
> +  grub_uint16_t cnt =3D grub_le_to_cpu16 (node->inode.i_xattr_icount);
> +
> +  if (cnt =3D=3D 0)
> +    return 0;
> +
> +  return sizeof (struct grub_erofs_xattr_ibody_header) + ((cnt - 1) *
> sizeof (grub_uint32_t));
> +}
> +
> +static grub_uint64_t
> +erofs_inode_mtime (grub_fshelp_node_t node)
> +{
> +  return node->inode_type =3D=3D EROFS_INODE_LAYOUT_COMPACT
> +            ? grub_le_to_cpu64 (node->data->sb.build_time)
> +            : grub_le_to_cpu64 (node->inode.i_mtime);
> +}
> +
> +static grub_err_t
> +erofs_map_blocks_flatmode (grub_fshelp_node_t node,
> +                          struct grub_erofs_map_blocks *map)
> +{
> +  grub_uint64_t nblocks, lastblk, file_size;
> +  bool tailendpacking =3D (node->inode_datalayout =3D=3D
> EROFS_INODE_FLAT_INLINE);
> +  grub_uint32_t blocksz =3D erofs_blocksz (node->data);
> +
> +  file_size =3D erofs_inode_file_size (node);
> +  nblocks =3D (file_size + blocksz - 1) >> node->data->sb.log2_blksz;
> +  lastblk =3D nblocks - tailendpacking;
> +
> +  map->m_flags =3D EROFS_MAP_MAPPED;
> +
> +  if (map->m_la < (lastblk * blocksz))
> +    {
> +      if (grub_mul (grub_le_to_cpu32 (node->inode.i_u.raw_blkaddr),
> blocksz, &map->m_pa) ||
> +         grub_add (map->m_pa, map->m_la, &map->m_pa))
> +       return GRUB_ERR_OUT_OF_RANGE;
> +      if (grub_sub (lastblk * blocksz, map->m_la, &map->m_plen))
> +       return GRUB_ERR_OUT_OF_RANGE;
> +    }
> +  else if (tailendpacking)
> +    {
> +      if (grub_add (erofs_iloc (node), erofs_inode_size (node),
> &map->m_pa) ||
> +         grub_add (map->m_pa, erofs_inode_xattr_ibody_size (node),
> &map->m_pa) ||
> +         grub_add (map->m_pa, map->m_la % blocksz, &map->m_pa))
> +       return GRUB_ERR_OUT_OF_RANGE;
> +      if (grub_sub (file_size, map->m_la, &map->m_plen))
> +       return GRUB_ERR_OUT_OF_RANGE;
> +
> +      if (((map->m_pa % blocksz) + map->m_plen) > blocksz)
> +       return grub_error (
> +           GRUB_ERR_BAD_FS,
> +           "inline data cross block boundary @ inode %" PRIuGRUB_UINT64_=
T,
> +           node->ino);
> +    }
> +  else
> +    return grub_error (GRUB_ERR_BAD_FS,
> +                      "invalid map->m_la=3D%" PRIuGRUB_UINT64_T
> +                      " @ inode %" PRIuGRUB_UINT64_T,
> +                      map->m_la, node->ino);
> +
> +  map->m_llen =3D map->m_plen;
> +  return GRUB_ERR_NONE;
> +}
> +
> +static grub_err_t
> +erofs_map_blocks_chunkmode (grub_fshelp_node_t node,
> +                           struct grub_erofs_map_blocks *map)
> +{
> +  grub_uint16_t chunk_format =3D grub_le_to_cpu16
> (node->inode.i_u.c.format);
> +  grub_uint64_t unit, pos, chunknr;
> +  grub_uint8_t chunkbits;
> +  grub_err_t err;
> +
> +  if (chunk_format & EROFS_CHUNK_FORMAT_INDEXES)
> +    unit =3D sizeof (struct grub_erofs_inode_chunk_index);
> +  else
> +    unit =3D EROFS_BLOCK_MAP_ENTRY_SIZE;
> +
> +  chunkbits =3D node->data->sb.log2_blksz + (chunk_format &
> EROFS_CHUNK_FORMAT_BLKBITS_MASK);
> +  if (chunkbits > 64)
> +    return grub_error (GRUB_ERR_BAD_FS, "invalid chunkbits %u @ inode %"
> PRIuGRUB_UINT64_T,
> +                      chunkbits, node->ino);
> +
> +  chunknr =3D map->m_la >> chunkbits;
> +
> +  if (grub_add (erofs_iloc (node), erofs_inode_size (node), &pos) ||
> +      grub_add (pos, erofs_inode_xattr_ibody_size (node), &pos))
> +    return GRUB_ERR_OUT_OF_RANGE;
> +  pos =3D ALIGN_UP (pos, unit);
> +  if (grub_add (pos, chunknr * unit, &pos))
> +    return GRUB_ERR_OUT_OF_RANGE;
> +
> +  map->m_la =3D chunknr << chunkbits;
> +
> +  if (grub_sub (erofs_inode_file_size (node), map->m_la, &map->m_plen))
> +    return GRUB_ERR_OUT_OF_RANGE;
> +  map->m_plen =3D grub_min (((grub_uint64_t) 1) << chunkbits,
> +                         ALIGN_UP (map->m_plen, erofs_blocksz
> (node->data)));
> +
> +  if (chunk_format & EROFS_CHUNK_FORMAT_INDEXES)
> +    {
> +      struct grub_erofs_inode_chunk_index idx;
> +      grub_uint32_t blkaddr;
> +
> +      err =3D grub_disk_read (node->data->disk, pos >>
> GRUB_DISK_SECTOR_BITS,
> +                           pos & (GRUB_DISK_SECTOR_SIZE - 1), unit, &idx=
);
> +      if (err !=3D GRUB_ERR_NONE)
> +       return err;
> +
> +      blkaddr =3D grub_le_to_cpu32 (idx.blkaddr);
> +
> +      if (blkaddr =3D=3D (grub_uint32_t) EROFS_NULL_ADDR)
> +       {
> +         map->m_pa =3D 0;
> +         map->m_flags =3D 0;
> +       }
> +      else
> +       {
> +         map->m_pa =3D blkaddr << node->data->sb.log2_blksz;
> +         map->m_flags =3D EROFS_MAP_MAPPED;
> +       }
> +    }
> +  else
> +    {
> +      grub_uint32_t blkaddr_le, blkaddr;
> +
> +      err =3D grub_disk_read (node->data->disk, pos >>
> GRUB_DISK_SECTOR_BITS,
> +                           pos & (GRUB_DISK_SECTOR_SIZE - 1), unit,
> &blkaddr_le);
> +      if (err !=3D GRUB_ERR_NONE)
> +       return err;
> +
> +      blkaddr =3D grub_le_to_cpu32 (blkaddr_le);
> +      if (blkaddr =3D=3D (grub_uint32_t) EROFS_NULL_ADDR)
> +       {
> +         map->m_pa =3D 0;
> +         map->m_flags =3D 0;
> +       }
> +      else
> +       {
> +         map->m_pa =3D blkaddr << node->data->sb.log2_blksz;
> +         map->m_flags =3D EROFS_MAP_MAPPED;
> +       }
> +    }
> +
> +  map->m_llen =3D map->m_plen;
> +  return GRUB_ERR_NONE;
> +}
> +
> +static grub_err_t
> +erofs_map_blocks (grub_fshelp_node_t node, struct grub_erofs_map_blocks
> *map)
> +{
> +  if (map->m_la >=3D erofs_inode_file_size (node))
> +    {
> +      map->m_llen =3D map->m_plen =3D 0;
> +      map->m_pa =3D 0;
> +      map->m_flags =3D 0;
> +      return GRUB_ERR_NONE;
> +    }
> +
> +  if (node->inode_datalayout !=3D EROFS_INODE_CHUNK_BASED)
> +    return erofs_map_blocks_flatmode (node, map);
> +  else
> +    return erofs_map_blocks_chunkmode (node, map);
> +}
> +
> +static grub_err_t
> +erofs_read_raw_data (grub_fshelp_node_t node, grub_uint8_t *buf,
> grub_uint64_t size,
> +                    grub_uint64_t offset, grub_uint64_t *bytes)
> +{
> +  struct grub_erofs_map_blocks map =3D {0};
> +  grub_uint64_t cur;
> +  grub_err_t err;
> +
> +  if (bytes)
> +    *bytes =3D 0;
> +
> +  if (!node->inode_loaded)
> +    {
> +      err =3D erofs_read_inode (node->data, node);
> +      if (err !=3D GRUB_ERR_NONE)
> +       return err;
> +    }
> +
> +  cur =3D offset;
> +  while (cur < offset + size)
> +    {
> +      grub_uint8_t *const estart =3D buf + cur - offset;
> +      grub_uint64_t eend, moff =3D 0;
> +
> +      map.m_la =3D cur;
> +      err =3D erofs_map_blocks (node, &map);
> +      if (err !=3D GRUB_ERR_NONE)
> +       return err;
> +
> +      eend =3D grub_min (offset + size, map.m_la + map.m_llen);
> +      if (!(map.m_flags & EROFS_MAP_MAPPED))
> +       {
> +         if (!map.m_llen)
> +           {
> +             /* reached EOF */
> +             grub_memset (estart, 0, offset + size - cur);
> +             cur =3D offset + size;
> +             continue;
> +           }
> +
> +         /* Hole */
> +         grub_memset (estart, 0, eend - cur);
> +         if (bytes)
> +           *bytes +=3D eend - cur;
> +         cur =3D eend;
> +         continue;
> +       }
> +
> +      if (cur > map.m_la)
> +       {
> +         moff =3D cur - map.m_la;
> +         map.m_la =3D cur;
> +       }
> +
> +      err =3D grub_disk_read (node->data->disk,
> +                           (map.m_pa + moff) >> GRUB_DISK_SECTOR_BITS,
> +                           (map.m_pa + moff) & (GRUB_DISK_SECTOR_SIZE -
> 1),
> +                           eend - map.m_la, estart);
> +      if (err !=3D GRUB_ERR_NONE)
> +       return err;
> +
> +      if (bytes)
> +       *bytes +=3D eend - map.m_la;
> +
> +      cur =3D eend;
> +    }
> +
> +  return GRUB_ERR_NONE;
> +}
> +
> +static int
> +erofs_iterate_dir (grub_fshelp_node_t dir, grub_fshelp_iterate_dir_hook_=
t
> hook,
> +                  void *hook_data)
> +{
> +  grub_uint64_t offset =3D 0, file_size;
> +  grub_uint32_t blocksz =3D erofs_blocksz (dir->data);
> +  grub_uint8_t *buf;
> +  grub_err_t err;
> +
> +  if (!dir->inode_loaded)
> +    {
> +      err =3D erofs_read_inode (dir->data, dir);
> +      if (err !=3D GRUB_ERR_NONE)
> +       return 0;
> +    }
> +
> +  file_size =3D erofs_inode_file_size (dir);
> +  buf =3D grub_malloc (blocksz);
> +  if (!buf)
> +    {
> +      grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory");
> +      return 0;
> +    }
> +
> +  while (offset < file_size)
> +    {
> +      grub_uint64_t maxsize =3D grub_min (blocksz, file_size - offset);
> +      struct grub_erofs_dirent *de =3D (void *) buf, *end;
> +      grub_uint16_t nameoff;
> +
> +      err =3D erofs_read_raw_data (dir, buf, maxsize, offset, NULL);
> +      if (err !=3D GRUB_ERR_NONE)
> +       goto not_found;
> +
> +      nameoff =3D grub_le_to_cpu16 (de->nameoff);
> +      if (nameoff < sizeof (struct grub_erofs_dirent) || nameoff >=3D
> maxsize)
> +       {
> +         grub_error (GRUB_ERR_BAD_FS,
> +                     "invalid nameoff %u @ inode %" PRIuGRUB_UINT64_T,
> +                     nameoff, dir->ino);
> +         goto not_found;
> +       }
> +
> +      end =3D (struct grub_erofs_dirent *) ((grub_uint8_t *) de + nameof=
f);
> +      while (de < end)
> +       {
> +         struct grub_fshelp_node *fdiro;
> +         enum grub_fshelp_filetype type;
> +         char filename[EROFS_NAME_LEN + 1];
> +         grub_size_t de_namelen;
> +         const char *de_name;
> +
> +         fdiro =3D grub_malloc (sizeof (struct grub_fshelp_node));
> +         if (!fdiro)
> +           {
> +             grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory");
> +             goto not_found;
> +           }
> +
> +         fdiro->data =3D dir->data;
> +         fdiro->ino =3D grub_le_to_cpu64 (de->nid);
> +         fdiro->inode_loaded =3D false;
> +
> +         nameoff =3D grub_le_to_cpu16 (de->nameoff);
> +         if (nameoff < sizeof (struct grub_erofs_dirent) || nameoff >=3D
> maxsize)
> +           {
> +             grub_error (GRUB_ERR_BAD_FS,
> +                         "invalid nameoff %u @ inode %" PRIuGRUB_UINT64_=
T,
> +                         nameoff, dir->ino);
> +             grub_free (fdiro);
> +             goto not_found;
> +           }
> +
> +         de_name =3D (char *) buf + nameoff;
> +         if (de + 1 >=3D end)
> +           de_namelen =3D grub_strnlen (de_name, maxsize - nameoff);
> +         else
> +           de_namelen =3D grub_le_to_cpu16 (de[1].nameoff) - nameoff;
> +
> +         if (nameoff + de_namelen > maxsize || de_namelen >
> EROFS_NAME_LEN)
> +           {
> +             grub_error (GRUB_ERR_BAD_FS,
> +                         "invalid de_namelen %" PRIuGRUB_SIZE
> +                         " @ inode %" PRIuGRUB_UINT64_T,
> +                         de_namelen, dir->ino);
> +             grub_free (fdiro);
> +             goto not_found;
> +           }
> +
> +         grub_memcpy (filename, de_name, de_namelen);
> +         filename[de_namelen] =3D '\0';
> +
> +         switch (grub_le_to_cpu16 (de->file_type))
> +           {
> +           case EROFS_FT_REG_FILE:
> +           case EROFS_FT_BLKDEV:
> +           case EROFS_FT_CHRDEV:
> +           case EROFS_FT_FIFO:
> +           case EROFS_FT_SOCK:
> +             type =3D GRUB_FSHELP_REG;
> +             break;
> +           case EROFS_FT_DIR:
> +             type =3D GRUB_FSHELP_DIR;
> +             break;
> +           case EROFS_FT_SYMLINK:
> +             type =3D GRUB_FSHELP_SYMLINK;
> +             break;
> +           case EROFS_FT_UNKNOWN:
> +           default:
> +             type =3D GRUB_FSHELP_UNKNOWN;
> +           }
> +
> +         if (hook (filename, type, fdiro, hook_data))
> +           {
> +             grub_free (buf);
> +             return 1;
> +           }
> +
> +         ++de;
> +       }
> +
> +      offset +=3D maxsize;
> +    }
> +
> + not_found:
> +  grub_free (buf);
> +  return 0;
> +}
> +
> +static char *
> +erofs_read_symlink (grub_fshelp_node_t node)
> +{
> +  char *symlink;
> +  grub_size_t sz;
> +  grub_err_t err;
> +
> +  if (!node->inode_loaded)
> +    {
> +      err =3D erofs_read_inode (node->data, node);
> +      if (err !=3D GRUB_ERR_NONE)
> +       return NULL;
> +    }
> +
> +  if (grub_add (erofs_inode_file_size (node), 1, &sz))
> +    {
> +      grub_error (GRUB_ERR_OUT_OF_RANGE, N_ ("overflow is detected"));
> +      return NULL;
> +    }
> +
> +  symlink =3D grub_malloc (sz);
> +  if (!symlink)
> +    return NULL;
> +
> +  err =3D erofs_read_raw_data (node, (grub_uint8_t *) symlink, sz - 1, 0=
,
> NULL);
> +  if (err !=3D GRUB_ERR_NONE)
> +    {
> +      grub_free (symlink);
> +      return NULL;
> +    }
> +
> +  symlink[sz - 1] =3D '\0';
> +  return symlink;
> +}
> +
> +static struct grub_erofs_data *
> +erofs_mount (grub_disk_t disk, bool read_root)
> +{
> +  struct grub_erofs_super sb;
> +  grub_err_t err;
> +  struct grub_erofs_data *data;
> +  grub_uint32_t feature;
> +
> +  err =3D grub_disk_read (disk, EROFS_SUPER_OFFSET >>
> GRUB_DISK_SECTOR_BITS, 0,
> +                       sizeof (sb), &sb);
> +  if (grub_errno =3D=3D GRUB_ERR_OUT_OF_RANGE)
> +    grub_error (GRUB_ERR_BAD_FS, "not a valid erofs filesystem");
> +  if (err !=3D GRUB_ERR_NONE)
> +    return NULL;
> +  if (sb.magic !=3D grub_cpu_to_le32_compile_time (EROFS_MAGIC) ||
> +      grub_le_to_cpu32 (sb.log2_blksz) < EROFS_MIN_LOG2_BLOCK_SIZE ||
> +      grub_le_to_cpu32 (sb.log2_blksz) > EROFS_MAX_LOG2_BLOCK_SIZE)
> +    {
> +      grub_error (GRUB_ERR_BAD_FS, "not a valid erofs filesystem");
> +      return NULL;
> +    }
> +
> +  feature =3D grub_le_to_cpu32 (sb.feature_incompat);
> +  if (feature & ~EROFS_ALL_FEATURE_INCOMPAT)
> +    {
> +      grub_error (GRUB_ERR_BAD_FS, "unsupported features: 0x%x",
> +                 feature & ~EROFS_ALL_FEATURE_INCOMPAT);
> +      return NULL;
> +    }
> +
> +  data =3D grub_malloc (sizeof (*data));
> +  if (!data)
> +    {
> +      grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory");
> +      return NULL;
> +    }
> +
> +  data->disk =3D disk;
> +  data->sb =3D sb;
> +
> +  if (read_root)
> +    {
> +      data->inode.data =3D data;
> +      data->inode.ino =3D grub_le_to_cpu16 (sb.root_nid);
> +      err =3D erofs_read_inode (data, &data->inode);
> +      if (err !=3D GRUB_ERR_NONE)
> +       {
> +         grub_free (data);
> +         return NULL;
> +       }
> +    }
> +
> +  return data;
> +}
> +
> +/* Context for grub_erofs_dir. */
> +struct grub_erofs_dir_ctx
> +{
> +  grub_fs_dir_hook_t hook;
> +  void *hook_data;
> +  struct grub_erofs_data *data;
> +};
> +
> +/* Helper for grub_erofs_dir. */
> +static int
> +erofs_dir_iter (const char *filename, enum grub_fshelp_filetype filetype=
,
> +               grub_fshelp_node_t node, void *data)
> +{
> +  struct grub_erofs_dir_ctx *ctx =3D data;
> +  struct grub_dirhook_info info =3D {0};
> +
> +  if (!node->inode_loaded)
> +    {
> +      erofs_read_inode (ctx->data, node);
> +      grub_errno =3D GRUB_ERR_NONE;
> +    }
> +
> +  if (node->inode_loaded)
> +    {
> +      info.mtimeset =3D 1;
> +      info.mtime =3D erofs_inode_mtime (node);
> +    }
> +
> +  info.dir =3D ((filetype & GRUB_FSHELP_TYPE_MASK) =3D=3D GRUB_FSHELP_DI=
R);
> +  grub_free (node);
> +  return ctx->hook (filename, &info, ctx->hook_data);
> +}
> +
> +static grub_err_t
> +grub_erofs_dir (grub_device_t device, const char *path,
> grub_fs_dir_hook_t hook,
> +               void *hook_data)
> +{
> +  grub_fshelp_node_t fdiro =3D NULL;
> +  grub_err_t err;
> +  struct grub_erofs_dir_ctx ctx =3D {
> +      .hook =3D hook,
> +      .hook_data =3D hook_data
> +  };
> +
> +  ctx.data =3D erofs_mount (device->disk, true);
> +  if (!ctx.data)
> +    goto fail;
> +
> +  err =3D grub_fshelp_find_file (path, &ctx.data->inode, &fdiro,
> erofs_iterate_dir,
> +                              erofs_read_symlink, GRUB_FSHELP_DIR);
> +  if (err !=3D GRUB_ERR_NONE)
> +    goto fail;
> +
> +  erofs_iterate_dir (fdiro, erofs_dir_iter, &ctx);
> +
> + fail:
> +  if (fdiro !=3D &ctx.data->inode)
> +    grub_free (fdiro);
> +  grub_free (ctx.data);
> +
> +  return grub_errno;
> +}
> +
> +static grub_err_t
> +grub_erofs_open (grub_file_t file, const char *name)
> +{
> +  struct grub_erofs_data *data;
> +  struct grub_fshelp_node *fdiro =3D NULL;
> +  grub_err_t err;
> +
> +  data =3D erofs_mount (file->device->disk, true);
> +  if (!data)
> +    {
> +      err =3D grub_errno;
> +      goto fail;
> +    }
> +
> +  err =3D grub_fshelp_find_file (name, &data->inode, &fdiro,
> erofs_iterate_dir,
> +                              erofs_read_symlink, GRUB_FSHELP_REG);
> +  if (err !=3D GRUB_ERR_NONE)
> +    goto fail;
> +
> +  if (!fdiro->inode_loaded)
> +    {
> +      err =3D erofs_read_inode (data, fdiro);
> +      if (err !=3D GRUB_ERR_NONE)
> +       goto fail;
> +    }
> +
> +  grub_memcpy (&data->inode, fdiro, sizeof (*fdiro));
> +  grub_free (fdiro);
> +
> +  file->data =3D data;
> +  file->size =3D erofs_inode_file_size (&data->inode);
> +
> +  return GRUB_ERR_NONE;
> +
> + fail:
> +  if (fdiro !=3D &data->inode)
> +    grub_free (fdiro);
> +  grub_free (data);
> +
> +  return err;
> +}
> +
> +static grub_ssize_t
> +grub_erofs_read (grub_file_t file, char *buf, grub_size_t len)
> +{
> +  struct grub_erofs_data *data =3D file->data;
> +  struct grub_fshelp_node *inode =3D &data->inode;
> +  grub_off_t off =3D file->offset;
> +  grub_uint64_t ret =3D 0, file_size;
> +  grub_err_t err;
> +
> +  if (!inode->inode_loaded)
> +    {
> +      err =3D erofs_read_inode (data, inode);
> +      if (err !=3D GRUB_ERR_NONE)
> +       {
> +         grub_error (GRUB_ERR_IO, "cannot read @ inode %"
> PRIuGRUB_UINT64_T, inode->ino);
> +         return -1;
> +       }
> +    }
> +
> +  file_size =3D erofs_inode_file_size (inode);
> +
> +  if (off > file_size)
> +    {
> +      grub_error (GRUB_ERR_IO, "read past EOF @ inode %"
> PRIuGRUB_UINT64_T, inode->ino);
> +      return -1;
> +    }
> +  if (off =3D=3D file_size)
> +    return 0;
> +
> +  if (off + len > file_size)
> +    len =3D file_size - off;
> +
> +  err =3D erofs_read_raw_data (inode, (grub_uint8_t *) buf, len, off, &r=
et);
> +  if (err !=3D GRUB_ERR_NONE)
> +    {
> +      grub_error (GRUB_ERR_IO, "cannot read file @ inode %"
> PRIuGRUB_UINT64_T, inode->ino);
> +      return -1;
> +    }
> +
> +  return ret;
> +}
> +
> +static grub_err_t
> +grub_erofs_close (grub_file_t file)
> +{
> +  grub_free (file->data);
> +
> +  return GRUB_ERR_NONE;
> +}
> +
> +static grub_err_t
> +grub_erofs_uuid (grub_device_t device, char **uuid)
> +{
> +  struct grub_erofs_data *data;
> +
> +  data =3D erofs_mount (device->disk, false);
> +  if (!data)
> +    {
> +      *uuid =3D NULL;
> +      return grub_errno;
> +    }
> +
> +  *uuid =3D grub_xasprintf ("%pG", &data->sb.uuid);
> +
> +  grub_free (data);
> +
> +  return GRUB_ERR_NONE;
> +}
> +
> +static grub_err_t
> +grub_erofs_label (grub_device_t device, char **label)
> +{
> +  struct grub_erofs_data *data;
> +
> +  data =3D erofs_mount (device->disk, false);
> +  if (!data)
> +    {
> +      *label =3D NULL;
> +      return grub_errno;
> +    }
> +
> +  *label =3D grub_strndup ((char *) data->sb.volume_name, sizeof
> (data->sb.volume_name));
> +  if (!*label)
> +    return grub_errno;
> +
> +  grub_free (data);
> +
> +  return GRUB_ERR_NONE;
> +}
> +
> +static grub_err_t
> +grub_erofs_mtime (grub_device_t device, grub_int64_t *tm)
> +{
> +  struct grub_erofs_data *data;
> +
> +  data =3D erofs_mount (device->disk, false);
> +  if (!data)
> +    {
> +      *tm =3D 0;
> +      return grub_errno;
> +    }
> +
> +  *tm =3D grub_le_to_cpu64 (data->sb.build_time);
> +
> +  grub_free (data);
> +
> +  return GRUB_ERR_NONE;
> +}
> +
> +static struct grub_fs grub_erofs_fs =3D {
> +    .name =3D "erofs",
> +    .fs_dir =3D grub_erofs_dir,
> +    .fs_open =3D grub_erofs_open,
> +    .fs_read =3D grub_erofs_read,
> +    .fs_close =3D grub_erofs_close,
> +    .fs_uuid =3D grub_erofs_uuid,
> +    .fs_label =3D grub_erofs_label,
> +    .fs_mtime =3D grub_erofs_mtime,
> +#ifdef GRUB_UTIL
> +    .reserved_first_sector =3D 1,
> +    .blocklist_install =3D 0,
> +#endif
> +    .next =3D 0,
> +};
> +
> +GRUB_MOD_INIT (erofs)
> +{
> +  grub_fs_register (&grub_erofs_fs);
> +}
> +
> +GRUB_MOD_FINI (erofs)
> +{
> +  grub_fs_unregister (&grub_erofs_fs);
> +}
> \ No newline at end of file
> diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
> index 7cee5d75c..67240d64d 100644
> --- a/grub-core/kern/misc.c
> +++ b/grub-core/kern/misc.c
> @@ -594,6 +594,20 @@ grub_strlen (const char *s)
>    return p - s;
>  }
>
> +grub_size_t
> +grub_strnlen (const char *s, grub_size_t n)
> +{
> +  const char *p =3D s;
> +
> +  if (n =3D=3D 0)
> +    return 0;
> +
> +  while (n-- && *p)
> +    p++;
> +
> +  return p - s;
> +}
> +
>  static inline void
>  grub_reverse (char *str)
>  {
> diff --git a/include/grub/misc.h b/include/grub/misc.h
> index 1b35a167f..eb4aa55c1 100644
> --- a/include/grub/misc.h
> +++ b/include/grub/misc.h
> @@ -335,6 +335,7 @@ char *EXPORT_FUNC(grub_strdup) (const char *s)
> WARN_UNUSED_RESULT;
>  char *EXPORT_FUNC(grub_strndup) (const char *s, grub_size_t n)
> WARN_UNUSED_RESULT;
>  void *EXPORT_FUNC(grub_memset) (void *s, int c, grub_size_t n);
>  grub_size_t EXPORT_FUNC(grub_strlen) (const char *s) WARN_UNUSED_RESULT;
> +grub_size_t EXPORT_FUNC(grub_strnlen) (const char *s, grub_size_t n)
> WARN_UNUSED_RESULT;
>
>  /* Replace all `ch' characters of `input' with `with' and copy the
>     result into `output'; return EOS address of `output'. */
> --
> 2.44.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000007991d4061725dc23
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Not a full review. Please don&#39;t put new functions lik=
e strnlen into kernel of they are useful only to one module. Kernel size is=
 restricted to a different degree on some platforms=C2=A0</div><br><div cla=
ss=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le mer. 24 avr. 20=
24, 14:31, Yifan Zhao &lt;<a href=3D"mailto:zhaoyifan@sjtu.edu.cn">zhaoyifa=
n@sjtu.edu.cn</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex">EROFS [1] is a lightweight read-only filesystem designed for perform=
ance<br>
which has already been shipped in most Linux distributions as well as widel=
y<br>
used in several scenarios, such as Android system partitions, container<br>
images, and rootfs for embedded devices.<br>
<br>
This patch brings EROFS uncompressed support. Now, it&#39;s possible to boo=
t<br>
directly through GRUB with an EROFS rootfs.<br>
<br>
EROFS compressed files will be supported later since it has more work to<br=
>
polish.<br>
<br>
[1] <a href=3D"https://erofs.docs.kernel.org" rel=3D"noreferrer noreferrer"=
 target=3D"_blank">https://erofs.docs.kernel.org</a><br>
<br>
Signed-off-by: Yifan Zhao &lt;<a href=3D"mailto:zhaoyifan@sjtu.edu.cn" targ=
et=3D"_blank" rel=3D"noreferrer">zhaoyifan@sjtu.edu.cn</a>&gt;<br>
---<br>
=C2=A0INSTALL=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0|=C2=A0 =C2=A08 +-<br>
=C2=A0Makefile.util.def=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=
=A01 +<br>
=C2=A0docs/grub.texi=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=
=A0 =C2=A03 +-<br>
=C2=A0grub-core/Makefile.core.def |=C2=A0 =C2=A05 +<br>
=C2=A0grub-core/fs/erofs.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 | 984 +++++++++++++++=
+++++++++++++++++++++<br>
=C2=A0grub-core/kern/misc.c=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 14 +<br>
=C2=A0include/grub/misc.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A01 =
+<br>
=C2=A07 files changed, 1011 insertions(+), 5 deletions(-)<br>
=C2=A0create mode 100644 grub-core/fs/erofs.c<br>
<br>
diff --git a/INSTALL b/INSTALL<br>
index 8d9207c84..84030c9f4 100644<br>
--- a/INSTALL<br>
+++ b/INSTALL<br>
@@ -77,15 +77,15 @@ Prerequisites for make-check:<br>
<br>
=C2=A0* If running a Linux kernel the following modules must be loaded:<br>
=C2=A0 =C2=A0- fuse, loop<br>
-=C2=A0 - btrfs, ext4, f2fs, fat, hfs, hfsplus, jfs, mac-roman, minix, nilf=
s2,<br>
+=C2=A0 - btrfs, erofs, ext4, f2fs, fat, hfs, hfsplus, jfs, mac-roman, mini=
x, nilfs2,<br>
=C2=A0 =C2=A0 =C2=A0reiserfs, udf, xfs<br>
=C2=A0 =C2=A0- On newer kernels, the exfat kernel modules may be used inste=
ad of the<br>
=C2=A0 =C2=A0 =C2=A0exfat FUSE filesystem<br>
=C2=A0* The following are Debian named packages required mostly for the ful=
l<br>
=C2=A0 =C2=A0suite of filesystem testing (but some are needed by other test=
s as well):<br>
-=C2=A0 - btrfs-progs, dosfstools, e2fsprogs, exfat-utils, f2fs-tools, genr=
omfs,<br>
-=C2=A0 =C2=A0 hfsprogs, jfsutils, nilfs-tools, ntfs-3g, reiserfsprogs, squ=
ashfs-tools,<br>
-=C2=A0 =C2=A0 reiserfsprogs, udftools, xfsprogs, zfs-fuse<br>
+=C2=A0 - btrfs-progs, dosfstools, e2fsprogs, erofs-utils, exfat-utils, f2f=
s-tools,<br>
+=C2=A0 =C2=A0 genromfs, hfsprogs, jfsutils, nilfs-tools, ntfs-3g, reiserfs=
progs,<br>
+=C2=A0 =C2=A0 squashfs-tools, reiserfsprogs, udftools, xfsprogs, zfs-fuse<=
br>
=C2=A0 =C2=A0- exfat-fuse, if not using the exfat kernel module<br>
=C2=A0 =C2=A0- gzip, lzop, xz-utils<br>
=C2=A0 =C2=A0- attr, cpio, g++, gawk, parted, recode, tar, util-linux<br>
diff --git a/Makefile.util.def b/Makefile.util.def<br>
index 9432365a9..8d3bc107f 100644<br>
--- a/Makefile.util.def<br>
+++ b/Makefile.util.def<br>
@@ -98,6 +98,7 @@ library =3D {<br>
=C2=A0 =C2=A0common =3D grub-core/fs/cpio_be.c;<br>
=C2=A0 =C2=A0common =3D grub-core/fs/odc.c;<br>
=C2=A0 =C2=A0common =3D grub-core/fs/newc.c;<br>
+=C2=A0 common =3D grub-core/fs/erofs.c;<br>
=C2=A0 =C2=A0common =3D grub-core/fs/ext2.c;<br>
=C2=A0 =C2=A0common =3D grub-core/fs/fat.c;<br>
=C2=A0 =C2=A0common =3D grub-core/fs/exfat.c;<br>
diff --git a/docs/grub.texi b/docs/grub.texi<br>
index a225f9a88..396f711df 100644<br>
--- a/docs/grub.texi<br>
+++ b/docs/grub.texi<br>
@@ -353,6 +353,7 @@ blocklist notation. The currently supported filesystem =
types are @dfn{Amiga<br>
=C2=A0Fast FileSystem (AFFS)}, @dfn{AtheOS fs}, @dfn{BeFS},<br>
=C2=A0@dfn{BtrFS} (including raid0, raid1, raid10, gzip and lzo),<br>
=C2=A0@dfn{cpio} (little- and big-endian bin, odc and newc variants),<br>
+@dfn{EROFS} (only uncompressed support for now),<br>
=C2=A0@dfn{Linux ext2/ext3/ext4}, @dfn{DOS FAT12/FAT16/FAT32},<br>
=C2=A0@dfn{exFAT}, @dfn{F2FS}, @dfn{HFS}, @dfn{HFS+},<br>
=C2=A0@dfn{ISO9660} (including Joliet, Rock-ridge and multi-chunk files),<b=
r>
@@ -6267,7 +6268,7 @@ assumed to be encoded in UTF-8.<br>
=C2=A0NTFS, JFS, UDF, HFS+, exFAT, long filenames in FAT, Joliet part of<br=
>
=C2=A0ISO9660 are treated as UTF-16 as per specification. AFS and BFS are r=
ead<br>
=C2=A0as UTF-8, again according to specification. BtrFS, cpio, tar, squash4=
, minix,<br>
-minix2, minix3, ROMFS, ReiserFS, XFS, ext2, ext3, ext4, FAT (short names),=
<br>
+minix2, minix3, ROMFS, ReiserFS, XFS, EROFS, ext2, ext3, ext4, FAT (short =
names),<br>
=C2=A0F2FS, RockRidge part of ISO9660, nilfs2, UFS1, UFS2 and ZFS are assum=
ed<br>
=C2=A0to be UTF-8. This might be false on systems configured with legacy ch=
arset<br>
=C2=A0but as long as the charset used is superset of ASCII you should be ab=
le to<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index 007ff628e..8b4dbcd66 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -1442,6 +1442,11 @@ module =3D {<br>
=C2=A0 =C2=A0common =3D fs/odc.c;<br>
=C2=A0};<br>
<br>
+module =3D {<br>
+=C2=A0 name =3D erofs;<br>
+=C2=A0 common =3D fs/erofs.c;<br>
+};<br>
+<br>
=C2=A0module =3D {<br>
=C2=A0 =C2=A0name =3D ext2;<br>
=C2=A0 =C2=A0common =3D fs/ext2.c;<br>
diff --git a/grub-core/fs/erofs.c b/grub-core/fs/erofs.c<br>
new file mode 100644<br>
index 000000000..13f92e71a<br>
--- /dev/null<br>
+++ b/grub-core/fs/erofs.c<br>
@@ -0,0 +1,984 @@<br>
+/* erofs.c - Enhanced Read-Only File System */<br>
+/*<br>
+ *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
+ *=C2=A0 Copyright (C) 2024 Free Software Foundation, Inc.<br>
+ *<br>
+ *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
+ *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
+ *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
+ *=C2=A0 (at your option) any later version.<br>
+ *<br>
+ *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
+ *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
+ *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
+ *=C2=A0 GNU General Public License for more details.<br>
+ *<br>
+ *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
+ *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.g=
nu.org/licenses/</a>&gt;.<br>
+ */<br>
+<br>
+#include &lt;grub/disk.h&gt;<br>
+#include &lt;grub/dl.h&gt;<br>
+#include &lt;grub/err.h&gt;<br>
+#include &lt;grub/file.h&gt;<br>
+#include &lt;grub/fs.h&gt;<br>
+#include &lt;grub/fshelp.h&gt;<br>
+#include &lt;grub/misc.h&gt;<br>
+#include &lt;grub/mm.h&gt;<br>
+#include &lt;grub/safemath.h&gt;<br>
+#include &lt;grub/types.h&gt;<br>
+<br>
+GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
+<br>
+#define EROFS_SUPER_OFFSET=C2=A0 =C2=A0 =C2=A01024<br>
+#define EROFS_MAGIC=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0xE0F5E1E2<br=
>
+#define EROFS_ISLOTBITS=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 5<br>
+<br>
+#define EROFS_FEATURE_INCOMPAT_CHUNKED_FILE=C2=A0 =C2=A0 0x00000004<br>
+#define EROFS_ALL_FEATURE_INCOMPAT=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0EROFS_FEATURE_INCOMPAT_CHUNKED_FILE<br>
+<br>
+struct grub_erofs_super<br>
+{<br>
+=C2=A0 grub_uint32_t magic;<br>
+=C2=A0 grub_uint32_t checksum;<br>
+=C2=A0 grub_uint32_t feature_compat;<br>
+=C2=A0 grub_uint8_t log2_blksz;<br>
+=C2=A0 grub_uint8_t sb_extslots;<br>
+<br>
+=C2=A0 grub_uint16_t root_nid;<br>
+=C2=A0 grub_uint64_t inos;<br>
+<br>
+=C2=A0 grub_uint64_t build_time;<br>
+=C2=A0 grub_uint32_t build_time_nsec;<br>
+=C2=A0 grub_uint32_t blocks;<br>
+=C2=A0 grub_uint32_t meta_blkaddr;<br>
+=C2=A0 grub_uint32_t xattr_blkaddr;<br>
+=C2=A0 grub_packed_guid_t uuid;<br>
+=C2=A0 grub_uint8_t volume_name[16];<br>
+=C2=A0 grub_uint32_t feature_incompat;<br>
+<br>
+=C2=A0 union<br>
+=C2=A0 {<br>
+=C2=A0 =C2=A0 grub_uint16_t available_compr_algs;<br>
+=C2=A0 =C2=A0 grub_uint16_t lz4_max_distance;<br>
+=C2=A0 } GRUB_PACKED u1;<br>
+<br>
+=C2=A0 grub_uint16_t extra_devices;<br>
+=C2=A0 grub_uint16_t devt_slotoff;<br>
+=C2=A0 grub_uint8_t log2_dirblksz;<br>
+=C2=A0 grub_uint8_t xattr_prefix_count;<br>
+=C2=A0 grub_uint32_t xattr_prefix_start;<br>
+=C2=A0 grub_uint64_t packed_nid;<br>
+=C2=A0 grub_uint8_t reserved2[24];<br>
+} GRUB_PACKED;<br>
+<br>
+#define EROFS_INODE_LAYOUT_COMPACT=C2=A0 =C2=A0 =C2=A00<br>
+#define EROFS_INODE_LAYOUT_EXTENDED=C2=A0 =C2=A0 1<br>
+<br>
+#define EROFS_INODE_FLAT_PLAIN=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00<br>
+#define EROFS_INODE_COMPRESSED_FULL=C2=A0 =C2=A0 1<br>
+#define EROFS_INODE_FLAT_INLINE=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 2<br>
+#define EROFS_INODE_COMPRESSED_COMPACT 3<br>
+#define EROFS_INODE_CHUNK_BASED=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 4<br>
+<br>
+#define EROFS_I_VERSION_MASKS=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0x01<br>
+#define EROFS_I_DATALAYOUT_MASKS=C2=A0 =C2=A0 =C2=A0 =C2=A00x07<br>
+<br>
+#define EROFS_I_VERSION_BIT=C2=A0 =C2=A0 0<br>
+#define EROFS_I_DATALAYOUT_BIT 1<br>
+<br>
+struct grub_erofs_inode_chunk_info<br>
+{<br>
+=C2=A0 grub_uint16_t format;<br>
+=C2=A0 grub_uint16_t reserved;<br>
+} GRUB_PACKED;<br>
+<br>
+#define EROFS_CHUNK_FORMAT_BLKBITS_MASK=C2=A0 =C2=A0 =C2=A0 =C2=A0 0x001F<=
br>
+#define EROFS_CHUNK_FORMAT_INDEXES=C2=A0 =C2=A0 =C2=A00x0020<br>
+<br>
+#define EROFS_BLOCK_MAP_ENTRY_SIZE=C2=A0 =C2=A0 =C2=A04<br>
+#define EROFS_MAP_MAPPED=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A00x02<br>
+<br>
+#define EROFS_NULL_ADDR=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 1<br>
+#define EROFS_NAME_LEN=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0255<br>
+#define EROFS_MIN_LOG2_BLOCK_SIZE=C2=A0 =C2=A0 =C2=A0 9<br>
+#define EROFS_MAX_LOG2_BLOCK_SIZE=C2=A0 =C2=A0 =C2=A0 16<br>
+<br>
+struct grub_erofs_inode_chunk_index<br>
+{<br>
+=C2=A0 grub_uint16_t advise;<br>
+=C2=A0 grub_uint16_t device_id;<br>
+=C2=A0 grub_uint32_t blkaddr;<br>
+};<br>
+<br>
+union grub_erofs_inode_i_u<br>
+{<br>
+=C2=A0 grub_uint32_t compressed_blocks;<br>
+=C2=A0 grub_uint32_t raw_blkaddr;<br>
+<br>
+=C2=A0 grub_uint32_t rdev;<br>
+<br>
+=C2=A0 struct grub_erofs_inode_chunk_info c;<br>
+};<br>
+<br>
+struct grub_erofs_inode_compact<br>
+{<br>
+=C2=A0 grub_uint16_t i_format;<br>
+<br>
+=C2=A0 grub_uint16_t i_xattr_icount;<br>
+=C2=A0 grub_uint16_t i_mode;<br>
+=C2=A0 grub_uint16_t i_nlink;<br>
+=C2=A0 grub_uint32_t i_size;<br>
+=C2=A0 grub_uint32_t i_reserved;<br>
+<br>
+=C2=A0 union grub_erofs_inode_i_u i_u;<br>
+<br>
+=C2=A0 grub_uint32_t i_ino;<br>
+=C2=A0 grub_uint16_t i_uid;<br>
+=C2=A0 grub_uint16_t i_gid;<br>
+=C2=A0 grub_uint32_t i_reserved2;<br>
+} GRUB_PACKED;<br>
+<br>
+struct grub_erofs_inode_extended<br>
+{<br>
+=C2=A0 grub_uint16_t i_format;<br>
+<br>
+=C2=A0 grub_uint16_t i_xattr_icount;<br>
+=C2=A0 grub_uint16_t i_mode;<br>
+=C2=A0 grub_uint16_t i_reserved;<br>
+=C2=A0 grub_uint64_t i_size;<br>
+<br>
+=C2=A0 union grub_erofs_inode_i_u i_u;<br>
+<br>
+=C2=A0 grub_uint32_t i_ino;<br>
+<br>
+=C2=A0 grub_uint32_t i_uid;<br>
+=C2=A0 grub_uint32_t i_gid;<br>
+=C2=A0 grub_uint64_t i_mtime;<br>
+=C2=A0 grub_uint32_t i_mtime_nsec;<br>
+=C2=A0 grub_uint32_t i_nlink;<br>
+=C2=A0 grub_uint8_t i_reserved2[16];<br>
+} GRUB_PACKED;<br>
+<br>
+#define EROFS_FT_UNKNOWN=C2=A0 =C2=A0 =C2=A0 =C2=A00<br>
+#define EROFS_FT_REG_FILE=C2=A0 =C2=A0 =C2=A0 1<br>
+#define EROFS_FT_DIR=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A02<br>
+#define EROFS_FT_CHRDEV=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 3<br>
+#define EROFS_FT_BLKDEV=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 4<br>
+#define EROFS_FT_FIFO=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 5<br>
+#define EROFS_FT_SOCK=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 6<br>
+#define EROFS_FT_SYMLINK=C2=A0 =C2=A0 =C2=A0 =C2=A07<br>
+<br>
+struct grub_erofs_dirent<br>
+{<br>
+=C2=A0 grub_uint64_t nid;<br>
+=C2=A0 grub_uint16_t nameoff;<br>
+=C2=A0 grub_uint8_t file_type;<br>
+=C2=A0 grub_uint8_t reserved;<br>
+} GRUB_PACKED;<br>
+<br>
+struct grub_erofs_map_blocks<br>
+{<br>
+=C2=A0 grub_uint64_t m_pa;=C2=A0 =C2=A0 /* physical address */<br>
+=C2=A0 grub_uint64_t m_la;=C2=A0 =C2=A0 /* logical address */<br>
+=C2=A0 grub_uint64_t m_plen;=C2=A0 /* physical length */<br>
+=C2=A0 grub_uint64_t m_llen;=C2=A0 /* logical length */<br>
+=C2=A0 grub_uint32_t m_flags;<br>
+};<br>
+<br>
+struct grub_erofs_xattr_ibody_header<br>
+{<br>
+=C2=A0 grub_uint32_t h_reserved;<br>
+=C2=A0 grub_uint8_t h_shared_count;<br>
+=C2=A0 grub_uint8_t h_reserved2[7];<br>
+=C2=A0 grub_uint32_t h_shared_xattrs[0];<br>
+};<br>
+<br>
+struct grub_fshelp_node<br>
+{<br>
+=C2=A0 struct grub_erofs_data *data;<br>
+=C2=A0 struct grub_erofs_inode_extended inode;<br>
+<br>
+=C2=A0 grub_uint64_t ino;<br>
+=C2=A0 grub_uint8_t inode_type;<br>
+=C2=A0 grub_uint8_t inode_datalayout;<br>
+<br>
+=C2=A0 /* if the inode has been read into memory? */<br>
+=C2=A0 bool inode_loaded;<br>
+};<br>
+<br>
+struct grub_erofs_data<br>
+{<br>
+=C2=A0 grub_disk_t disk;<br>
+=C2=A0 struct grub_erofs_super sb;<br>
+<br>
+=C2=A0 struct grub_fshelp_node inode;<br>
+};<br>
+<br>
+#define erofs_blocksz(data) (((grub_uint32_t) 1) &lt;&lt; data-&gt;sb.log2=
_blksz)<br>
+<br>
+static grub_uint64_t<br>
+erofs_iloc (grub_fshelp_node_t node)<br>
+{<br>
+=C2=A0 struct grub_erofs_super *sb =3D &amp;node-&gt;data-&gt;sb;<br>
+<br>
+=C2=A0 return (grub_le_to_cpu32 (sb-&gt;meta_blkaddr) &lt;&lt; sb-&gt;log2=
_blksz) + (node-&gt;ino &lt;&lt; EROFS_ISLOTBITS);<br>
+}<br>
+<br>
+static grub_err_t<br>
+erofs_read_inode (struct grub_erofs_data *data, grub_fshelp_node_t node)<b=
r>
+{<br>
+=C2=A0 struct grub_erofs_inode_compact *dic;<br>
+=C2=A0 grub_err_t err;<br>
+=C2=A0 grub_uint16_t i_format;<br>
+=C2=A0 grub_uint64_t addr =3D erofs_iloc (node);<br>
+<br>
+=C2=A0 dic =3D (struct grub_erofs_inode_compact *) &amp;node-&gt;inode;<br=
>
+<br>
+=C2=A0 err =3D grub_disk_read (data-&gt;disk, addr &gt;&gt; GRUB_DISK_SECT=
OR_BITS,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0addr &amp; (GRUB_DISK_SECTOR_SIZE - 1),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0sizeof (struct grub_erofs_inode_compact), dic);<br>
+=C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 return err;<br>
+<br>
+=C2=A0 i_format =3D grub_le_to_cpu16 (dic-&gt;i_format);<br>
+=C2=A0 node-&gt;inode_type =3D (i_format &gt;&gt; EROFS_I_VERSION_BIT) &am=
p; EROFS_I_VERSION_MASKS;<br>
+=C2=A0 node-&gt;inode_datalayout =3D (i_format &gt;&gt; EROFS_I_DATALAYOUT=
_BIT) &amp; EROFS_I_DATALAYOUT_MASKS;<br>
+<br>
+=C2=A0 switch (node-&gt;inode_type)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 case EROFS_INODE_LAYOUT_EXTENDED:<br>
+=C2=A0 =C2=A0 =C2=A0 addr +=3D sizeof (struct grub_erofs_inode_compact);<b=
r>
+=C2=A0 =C2=A0 =C2=A0 err =3D grub_disk_read (<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0data-&gt;disk, addr &gt;&gt; GRUB_DISK_S=
ECTOR_BITS,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0addr &amp; (GRUB_DISK_SECTOR_SIZE - 1),<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sizeof (struct grub_erofs_inode_extended=
) - sizeof (struct grub_erofs_inode_compact),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(grub_uint8_t *) dic + sizeof (struct gr=
ub_erofs_inode_compact));<br>
+=C2=A0 =C2=A0 =C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
+=C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 case EROFS_INODE_LAYOUT_COMPACT:<br>
+=C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 default:<br>
+=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_FS, &quot;invalid typ=
e %u @ inode %&quot; PRIuGRUB_UINT64_T,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 node-&gt;inode_type, node-&gt;ino);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 node-&gt;inode_loaded =3D true;<br>
+<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+static grub_uint64_t<br>
+erofs_inode_size (grub_fshelp_node_t node)<br>
+{<br>
+=C2=A0 return node-&gt;inode_type =3D=3D EROFS_INODE_LAYOUT_COMPACT<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ? sizeof (struct grub_erofs_inod=
e_compact)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 : sizeof (struct grub_erofs_inod=
e_extended);<br>
+}<br>
+<br>
+static grub_uint64_t<br>
+erofs_inode_file_size (grub_fshelp_node_t node)<br>
+{<br>
+=C2=A0 struct grub_erofs_inode_compact *dic =3D (struct grub_erofs_inode_c=
ompact *) &amp;node-&gt;inode;<br>
+<br>
+=C2=A0 return node-&gt;inode_type =3D=3D EROFS_INODE_LAYOUT_COMPACT<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ? grub_le_to_cpu32 (dic-&gt;i_si=
ze)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 : grub_le_to_cpu64 (node-&gt;ino=
de.i_size);<br>
+}<br>
+<br>
+static grub_uint32_t<br>
+erofs_inode_xattr_ibody_size (grub_fshelp_node_t node)<br>
+{<br>
+=C2=A0 grub_uint16_t cnt =3D grub_le_to_cpu16 (node-&gt;inode.i_xattr_icou=
nt);<br>
+<br>
+=C2=A0 if (cnt =3D=3D 0)<br>
+=C2=A0 =C2=A0 return 0;<br>
+<br>
+=C2=A0 return sizeof (struct grub_erofs_xattr_ibody_header) + ((cnt - 1) *=
 sizeof (grub_uint32_t));<br>
+}<br>
+<br>
+static grub_uint64_t<br>
+erofs_inode_mtime (grub_fshelp_node_t node)<br>
+{<br>
+=C2=A0 return node-&gt;inode_type =3D=3D EROFS_INODE_LAYOUT_COMPACT<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ? grub_le_to_cpu64 (node-&gt;dat=
a-&gt;sb.build_time)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 : grub_le_to_cpu64 (node-&gt;ino=
de.i_mtime);<br>
+}<br>
+<br>
+static grub_err_t<br>
+erofs_map_blocks_flatmode (grub_fshelp_node_t node,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 struct grub_erofs_map_blocks *map)<br>
+{<br>
+=C2=A0 grub_uint64_t nblocks, lastblk, file_size;<br>
+=C2=A0 bool tailendpacking =3D (node-&gt;inode_datalayout =3D=3D EROFS_INO=
DE_FLAT_INLINE);<br>
+=C2=A0 grub_uint32_t blocksz =3D erofs_blocksz (node-&gt;data);<br>
+<br>
+=C2=A0 file_size =3D erofs_inode_file_size (node);<br>
+=C2=A0 nblocks =3D (file_size + blocksz - 1) &gt;&gt; node-&gt;data-&gt;sb=
.log2_blksz;<br>
+=C2=A0 lastblk =3D nblocks - tailendpacking;<br>
+<br>
+=C2=A0 map-&gt;m_flags =3D EROFS_MAP_MAPPED;<br>
+<br>
+=C2=A0 if (map-&gt;m_la &lt; (lastblk * blocksz))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_mul (grub_le_to_cpu32 (node-&gt;inode.i_u.ra=
w_blkaddr), blocksz, &amp;map-&gt;m_pa) ||<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_add (map-&gt;m_pa, map-&gt;m_la, &a=
mp;map-&gt;m_pa))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_OUT_OF_RANGE;<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_sub (lastblk * blocksz, map-&gt;m_la, &amp;m=
ap-&gt;m_plen))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_OUT_OF_RANGE;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 else if (tailendpacking)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_add (erofs_iloc (node), erofs_inode_size (no=
de), &amp;map-&gt;m_pa) ||<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_add (map-&gt;m_pa, erofs_inode_xatt=
r_ibody_size (node), &amp;map-&gt;m_pa) ||<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_add (map-&gt;m_pa, map-&gt;m_la % b=
locksz, &amp;map-&gt;m_pa))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_OUT_OF_RANGE;<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_sub (file_size, map-&gt;m_la, &amp;map-&gt;m=
_plen))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_OUT_OF_RANGE;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (((map-&gt;m_pa % blocksz) + map-&gt;m_plen) &gt; =
blocksz)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_ERR_BAD_FS,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;inline data cross block bou=
ndary @ inode %&quot; PRIuGRUB_UINT64_T,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0node-&gt;ino);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_FS,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &quot;invalid map-&gt;m_la=3D%&quot; PRIuGRUB_UINT64_T<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &quot; @ inode %&quot; PRIuGRUB_UINT64_T,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 map-&gt;m_la, node-&gt;ino);<br>
+<br>
+=C2=A0 map-&gt;m_llen =3D map-&gt;m_plen;<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static grub_err_t<br>
+erofs_map_blocks_chunkmode (grub_fshelp_node_t node,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0struct grub_erofs_map_blocks *map)<br>
+{<br>
+=C2=A0 grub_uint16_t chunk_format =3D grub_le_to_cpu16 (node-&gt;inode.i_u=
.c.format);<br>
+=C2=A0 grub_uint64_t unit, pos, chunknr;<br>
+=C2=A0 grub_uint8_t chunkbits;<br>
+=C2=A0 grub_err_t err;<br>
+<br>
+=C2=A0 if (chunk_format &amp; EROFS_CHUNK_FORMAT_INDEXES)<br>
+=C2=A0 =C2=A0 unit =3D sizeof (struct grub_erofs_inode_chunk_index);<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 unit =3D EROFS_BLOCK_MAP_ENTRY_SIZE;<br>
+<br>
+=C2=A0 chunkbits =3D node-&gt;data-&gt;sb.log2_blksz + (chunk_format &amp;=
 EROFS_CHUNK_FORMAT_BLKBITS_MASK);<br>
+=C2=A0 if (chunkbits &gt; 64)<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_FS, &quot;invalid chunkbits =
%u @ inode %&quot; PRIuGRUB_UINT64_T,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 chunkbits, node-&gt;ino);<br>
+<br>
+=C2=A0 chunknr =3D map-&gt;m_la &gt;&gt; chunkbits;<br>
+<br>
+=C2=A0 if (grub_add (erofs_iloc (node), erofs_inode_size (node), &amp;pos)=
 ||<br>
+=C2=A0 =C2=A0 =C2=A0 grub_add (pos, erofs_inode_xattr_ibody_size (node), &=
amp;pos))<br>
+=C2=A0 =C2=A0 return GRUB_ERR_OUT_OF_RANGE;<br>
+=C2=A0 pos =3D ALIGN_UP (pos, unit);<br>
+=C2=A0 if (grub_add (pos, chunknr * unit, &amp;pos))<br>
+=C2=A0 =C2=A0 return GRUB_ERR_OUT_OF_RANGE;<br>
+<br>
+=C2=A0 map-&gt;m_la =3D chunknr &lt;&lt; chunkbits;<br>
+<br>
+=C2=A0 if (grub_sub (erofs_inode_file_size (node), map-&gt;m_la, &amp;map-=
&gt;m_plen))<br>
+=C2=A0 =C2=A0 return GRUB_ERR_OUT_OF_RANGE;<br>
+=C2=A0 map-&gt;m_plen =3D grub_min (((grub_uint64_t) 1) &lt;&lt; chunkbits=
,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0ALIGN_UP (map-&gt;m_plen, erofs_blocksz (node-&gt;data)));=
<br>
+<br>
+=C2=A0 if (chunk_format &amp; EROFS_CHUNK_FORMAT_INDEXES)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 struct grub_erofs_inode_chunk_index idx;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint32_t blkaddr;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D grub_disk_read (node-&gt;data-&gt;disk, pos &=
gt;&gt; GRUB_DISK_SECTOR_BITS,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0pos &amp; (GRUB_DISK_SECTOR_SIZE - 1), unit, &amp;i=
dx);<br>
+=C2=A0 =C2=A0 =C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 blkaddr =3D grub_le_to_cpu32 (idx.blkaddr);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (blkaddr =3D=3D (grub_uint32_t) EROFS_NULL_ADDR)<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0map-&gt;m_pa =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0map-&gt;m_flags =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0map-&gt;m_pa =3D blkaddr &lt;&lt; node-&=
gt;data-&gt;sb.log2_blksz;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0map-&gt;m_flags =3D EROFS_MAP_MAPPED;<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint32_t blkaddr_le, blkaddr;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D grub_disk_read (node-&gt;data-&gt;disk, pos &=
gt;&gt; GRUB_DISK_SECTOR_BITS,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0pos &amp; (GRUB_DISK_SECTOR_SIZE - 1), unit, &amp;b=
lkaddr_le);<br>
+=C2=A0 =C2=A0 =C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 blkaddr =3D grub_le_to_cpu32 (blkaddr_le);<br>
+=C2=A0 =C2=A0 =C2=A0 if (blkaddr =3D=3D (grub_uint32_t) EROFS_NULL_ADDR)<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0map-&gt;m_pa =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0map-&gt;m_flags =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0map-&gt;m_pa =3D blkaddr &lt;&lt; node-&=
gt;data-&gt;sb.log2_blksz;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0map-&gt;m_flags =3D EROFS_MAP_MAPPED;<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 map-&gt;m_llen =3D map-&gt;m_plen;<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static grub_err_t<br>
+erofs_map_blocks (grub_fshelp_node_t node, struct grub_erofs_map_blocks *m=
ap)<br>
+{<br>
+=C2=A0 if (map-&gt;m_la &gt;=3D erofs_inode_file_size (node))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 map-&gt;m_llen =3D map-&gt;m_plen =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 map-&gt;m_pa =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 map-&gt;m_flags =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (node-&gt;inode_datalayout !=3D EROFS_INODE_CHUNK_BASED)<br>
+=C2=A0 =C2=A0 return erofs_map_blocks_flatmode (node, map);<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 return erofs_map_blocks_chunkmode (node, map);<br>
+}<br>
+<br>
+static grub_err_t<br>
+erofs_read_raw_data (grub_fshelp_node_t node, grub_uint8_t *buf, grub_uint=
64_t size,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub=
_uint64_t offset, grub_uint64_t *bytes)<br>
+{<br>
+=C2=A0 struct grub_erofs_map_blocks map =3D {0};<br>
+=C2=A0 grub_uint64_t cur;<br>
+=C2=A0 grub_err_t err;<br>
+<br>
+=C2=A0 if (bytes)<br>
+=C2=A0 =C2=A0 *bytes =3D 0;<br>
+<br>
+=C2=A0 if (!node-&gt;inode_loaded)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D erofs_read_inode (node-&gt;data, node);<br>
+=C2=A0 =C2=A0 =C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 cur =3D offset;<br>
+=C2=A0 while (cur &lt; offset + size)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint8_t *const estart =3D buf + cur - offset;<br=
>
+=C2=A0 =C2=A0 =C2=A0 grub_uint64_t eend, moff =3D 0;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 map.m_la =3D cur;<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D erofs_map_blocks (node, &amp;map);<br>
+=C2=A0 =C2=A0 =C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 eend =3D grub_min (offset + size, map.m_la + map.m_ll=
en);<br>
+=C2=A0 =C2=A0 =C2=A0 if (!(map.m_flags &amp; EROFS_MAP_MAPPED))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!map.m_llen)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* reached EOF */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_memset (estart, 0, of=
fset + size - cur);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cur =3D offset + size;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Hole */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_memset (estart, 0, eend - cur);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (bytes)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*bytes +=3D eend - cur;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cur =3D eend;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (cur &gt; map.m_la)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0moff =3D cur - map.m_la;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0map.m_la =3D cur;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D grub_disk_read (node-&gt;data-&gt;disk,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0(map.m_pa + moff) &gt;&gt; GRUB_DISK_SECTOR_BITS,<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0(map.m_pa + moff) &amp; (GRUB_DISK_SECTOR_SIZE - 1)=
,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0eend - map.m_la, estart);<br>
+=C2=A0 =C2=A0 =C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (bytes)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0*bytes +=3D eend - map.m_la;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 cur =3D eend;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static int<br>
+erofs_iterate_dir (grub_fshelp_node_t dir, grub_fshelp_iterate_dir_hook_t =
hook,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 void *hook_=
data)<br>
+{<br>
+=C2=A0 grub_uint64_t offset =3D 0, file_size;<br>
+=C2=A0 grub_uint32_t blocksz =3D erofs_blocksz (dir-&gt;data);<br>
+=C2=A0 grub_uint8_t *buf;<br>
+=C2=A0 grub_err_t err;<br>
+<br>
+=C2=A0 if (!dir-&gt;inode_loaded)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D erofs_read_inode (dir-&gt;data, dir);<br>
+=C2=A0 =C2=A0 =C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 file_size =3D erofs_inode_file_size (dir);<br>
+=C2=A0 buf =3D grub_malloc (blocksz);<br>
+=C2=A0 if (!buf)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_OUT_OF_MEMORY, &quot;out of memo=
ry&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 return 0;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 while (offset &lt; file_size)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint64_t maxsize =3D grub_min (blocksz, file_siz=
e - offset);<br>
+=C2=A0 =C2=A0 =C2=A0 struct grub_erofs_dirent *de =3D (void *) buf, *end;<=
br>
+=C2=A0 =C2=A0 =C2=A0 grub_uint16_t nameoff;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D erofs_read_raw_data (dir, buf, maxsize, offse=
t, NULL);<br>
+=C2=A0 =C2=A0 =C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0goto not_found;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 nameoff =3D grub_le_to_cpu16 (de-&gt;nameoff);<br>
+=C2=A0 =C2=A0 =C2=A0 if (nameoff &lt; sizeof (struct grub_erofs_dirent) ||=
 nameoff &gt;=3D maxsize)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_FS,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0&quot;invalid nameoff %u @ inode %&quot; PRIuGRUB_UINT64_T,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0nameoff, dir-&gt;ino);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto not_found;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 end =3D (struct grub_erofs_dirent *) ((grub_uint8_t *=
) de + nameoff);<br>
+=C2=A0 =C2=A0 =C2=A0 while (de &lt; end)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_fshelp_node *fdiro;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0enum grub_fshelp_filetype type;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char filename[EROFS_NAME_LEN + 1];<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_size_t de_namelen;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *de_name;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fdiro =3D grub_malloc (sizeof (struct gr=
ub_fshelp_node));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!fdiro)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_OUT_O=
F_MEMORY, &quot;out of memory&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto not_found;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fdiro-&gt;data =3D dir-&gt;data;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fdiro-&gt;ino =3D grub_le_to_cpu64 (de-&=
gt;nid);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fdiro-&gt;inode_loaded =3D false;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0nameoff =3D grub_le_to_cpu16 (de-&gt;nam=
eoff);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (nameoff &lt; sizeof (struct grub_ero=
fs_dirent) || nameoff &gt;=3D maxsize)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_F=
S,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&quot;invalid nameoff %u @ inode %&quot; PRIuGRUB_UINT64_T=
,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0nameoff, dir-&gt;ino);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (fdiro);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto not_found;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0de_name =3D (char *) buf + nameoff;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (de + 1 &gt;=3D end)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0de_namelen =3D grub_strnlen (de_n=
ame, maxsize - nameoff);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0de_namelen =3D grub_le_to_cpu16 (=
de[1].nameoff) - nameoff;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (nameoff + de_namelen &gt; maxsize ||=
 de_namelen &gt; EROFS_NAME_LEN)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_F=
S,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&quot;invalid de_namelen %&quot; PRIuGRUB_SIZE<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&quot; @ inode %&quot; PRIuGRUB_UINT64_T,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0de_namelen, dir-&gt;ino);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (fdiro);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto not_found;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_memcpy (filename, de_name, de_namel=
en);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0filename[de_namelen] =3D &#39;\0&#39;;<b=
r>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0switch (grub_le_to_cpu16 (de-&gt;file_ty=
pe))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case EROFS_FT_REG_FILE:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case EROFS_FT_BLKDEV:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case EROFS_FT_CHRDEV:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case EROFS_FT_FIFO:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case EROFS_FT_SOCK:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0type =3D GRUB_FSHELP_REG;<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case EROFS_FT_DIR:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0type =3D GRUB_FSHELP_DIR;<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case EROFS_FT_SYMLINK:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0type =3D GRUB_FSHELP_SYMLI=
NK;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case EROFS_FT_UNKNOWN:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0default:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0type =3D GRUB_FSHELP_UNKNO=
WN;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (hook (filename, type, fdiro, hook_da=
ta))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (buf);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0++de;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 offset +=3D maxsize;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+ not_found:<br>
+=C2=A0 grub_free (buf);<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+static char *<br>
+erofs_read_symlink (grub_fshelp_node_t node)<br>
+{<br>
+=C2=A0 char *symlink;<br>
+=C2=A0 grub_size_t sz;<br>
+=C2=A0 grub_err_t err;<br>
+<br>
+=C2=A0 if (!node-&gt;inode_loaded)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D erofs_read_inode (node-&gt;data, node);<br>
+=C2=A0 =C2=A0 =C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return NULL;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (grub_add (erofs_inode_file_size (node), 1, &amp;sz))<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_OUT_OF_RANGE, N_ (&quot;overflow=
 is detected&quot;));<br>
+=C2=A0 =C2=A0 =C2=A0 return NULL;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 symlink =3D grub_malloc (sz);<br>
+=C2=A0 if (!symlink)<br>
+=C2=A0 =C2=A0 return NULL;<br>
+<br>
+=C2=A0 err =3D erofs_read_raw_data (node, (grub_uint8_t *) symlink, sz - 1=
, 0, NULL);<br>
+=C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (symlink);<br>
+=C2=A0 =C2=A0 =C2=A0 return NULL;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 symlink[sz - 1] =3D &#39;\0&#39;;<br>
+=C2=A0 return symlink;<br>
+}<br>
+<br>
+static struct grub_erofs_data *<br>
+erofs_mount (grub_disk_t disk, bool read_root)<br>
+{<br>
+=C2=A0 struct grub_erofs_super sb;<br>
+=C2=A0 grub_err_t err;<br>
+=C2=A0 struct grub_erofs_data *data;<br>
+=C2=A0 grub_uint32_t feature;<br>
+<br>
+=C2=A0 err =3D grub_disk_read (disk, EROFS_SUPER_OFFSET &gt;&gt; GRUB_DISK=
_SECTOR_BITS, 0,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0sizeof (sb), &amp;sb);<br>
+=C2=A0 if (grub_errno =3D=3D GRUB_ERR_OUT_OF_RANGE)<br>
+=C2=A0 =C2=A0 grub_error (GRUB_ERR_BAD_FS, &quot;not a valid erofs filesys=
tem&quot;);<br>
+=C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 return NULL;<br>
+=C2=A0 if (sb.magic !=3D grub_cpu_to_le32_compile_time (EROFS_MAGIC) ||<br=
>
+=C2=A0 =C2=A0 =C2=A0 grub_le_to_cpu32 (sb.log2_blksz) &lt; EROFS_MIN_LOG2_=
BLOCK_SIZE ||<br>
+=C2=A0 =C2=A0 =C2=A0 grub_le_to_cpu32 (sb.log2_blksz) &gt; EROFS_MAX_LOG2_=
BLOCK_SIZE)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_BAD_FS, &quot;not a valid erofs =
filesystem&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 return NULL;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 feature =3D grub_le_to_cpu32 (sb.feature_incompat);<br>
+=C2=A0 if (feature &amp; ~EROFS_ALL_FEATURE_INCOMPAT)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_BAD_FS, &quot;unsupported featur=
es: 0x%x&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0feature &amp=
; ~EROFS_ALL_FEATURE_INCOMPAT);<br>
+=C2=A0 =C2=A0 =C2=A0 return NULL;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 data =3D grub_malloc (sizeof (*data));<br>
+=C2=A0 if (!data)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_OUT_OF_MEMORY, &quot;out of memo=
ry&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 return NULL;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 data-&gt;disk =3D disk;<br>
+=C2=A0 data-&gt;sb =3D sb;<br>
+<br>
+=C2=A0 if (read_root)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 data-&gt;inode.data =3D data;<br>
+=C2=A0 =C2=A0 =C2=A0 data-&gt;inode.ino =3D grub_le_to_cpu16 (sb.root_nid)=
;<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D erofs_read_inode (data, &amp;data-&gt;inode);=
<br>
+=C2=A0 =C2=A0 =C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (data);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return data;<br>
+}<br>
+<br>
+/* Context for grub_erofs_dir. */<br>
+struct grub_erofs_dir_ctx<br>
+{<br>
+=C2=A0 grub_fs_dir_hook_t hook;<br>
+=C2=A0 void *hook_data;<br>
+=C2=A0 struct grub_erofs_data *data;<br>
+};<br>
+<br>
+/* Helper for grub_erofs_dir. */<br>
+static int<br>
+erofs_dir_iter (const char *filename, enum grub_fshelp_filetype filetype,<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_fshelp_node_t =
node, void *data)<br>
+{<br>
+=C2=A0 struct grub_erofs_dir_ctx *ctx =3D data;<br>
+=C2=A0 struct grub_dirhook_info info =3D {0};<br>
+<br>
+=C2=A0 if (!node-&gt;inode_loaded)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 erofs_read_inode (ctx-&gt;data, node);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (node-&gt;inode_loaded)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 info.mtimeset =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 info.mtime =3D erofs_inode_mtime (node);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 info.dir =3D ((filetype &amp; GRUB_FSHELP_TYPE_MASK) =3D=3D GRUB_FS=
HELP_DIR);<br>
+=C2=A0 grub_free (node);<br>
+=C2=A0 return ctx-&gt;hook (filename, &amp;info, ctx-&gt;hook_data);<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_erofs_dir (grub_device_t device, const char *path, grub_fs_dir_hook_t=
 hook,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0void *hook_data)<br=
>
+{<br>
+=C2=A0 grub_fshelp_node_t fdiro =3D NULL;<br>
+=C2=A0 grub_err_t err;<br>
+=C2=A0 struct grub_erofs_dir_ctx ctx =3D {<br>
+=C2=A0 =C2=A0 =C2=A0 .hook =3D hook,<br>
+=C2=A0 =C2=A0 =C2=A0 .hook_data =3D hook_data<br>
+=C2=A0 };<br>
+<br>
+=C2=A0 ctx.data =3D erofs_mount (device-&gt;disk, true);<br>
+=C2=A0 if (!ctx.data)<br>
+=C2=A0 =C2=A0 goto fail;<br>
+<br>
+=C2=A0 err =3D grub_fshelp_find_file (path, &amp;ctx.data-&gt;inode, &amp;=
fdiro, erofs_iterate_dir,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 erofs_read_symlink, GRUB_FSHELP_DIR);<br>
+=C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 goto fail;<br>
+<br>
+=C2=A0 erofs_iterate_dir (fdiro, erofs_dir_iter, &amp;ctx);<br>
+<br>
+ fail:<br>
+=C2=A0 if (fdiro !=3D &amp;ctx.data-&gt;inode)<br>
+=C2=A0 =C2=A0 grub_free (fdiro);<br>
+=C2=A0 grub_free (ctx.data);<br>
+<br>
+=C2=A0 return grub_errno;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_erofs_open (grub_file_t file, const char *name)<br>
+{<br>
+=C2=A0 struct grub_erofs_data *data;<br>
+=C2=A0 struct grub_fshelp_node *fdiro =3D NULL;<br>
+=C2=A0 grub_err_t err;<br>
+<br>
+=C2=A0 data =3D erofs_mount (file-&gt;device-&gt;disk, true);<br>
+=C2=A0 if (!data)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D grub_errno;<br>
+=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 err =3D grub_fshelp_find_file (name, &amp;data-&gt;inode, &amp;fdir=
o, erofs_iterate_dir,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 erofs_read_symlink, GRUB_FSHELP_REG);<br>
+=C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 goto fail;<br>
+<br>
+=C2=A0 if (!fdiro-&gt;inode_loaded)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D erofs_read_inode (data, fdiro);<br>
+=C2=A0 =C2=A0 =C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0goto fail;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 grub_memcpy (&amp;data-&gt;inode, fdiro, sizeof (*fdiro));<br>
+=C2=A0 grub_free (fdiro);<br>
+<br>
+=C2=A0 file-&gt;data =3D data;<br>
+=C2=A0 file-&gt;size =3D erofs_inode_file_size (&amp;data-&gt;inode);<br>
+<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+<br>
+ fail:<br>
+=C2=A0 if (fdiro !=3D &amp;data-&gt;inode)<br>
+=C2=A0 =C2=A0 grub_free (fdiro);<br>
+=C2=A0 grub_free (data);<br>
+<br>
+=C2=A0 return err;<br>
+}<br>
+<br>
+static grub_ssize_t<br>
+grub_erofs_read (grub_file_t file, char *buf, grub_size_t len)<br>
+{<br>
+=C2=A0 struct grub_erofs_data *data =3D file-&gt;data;<br>
+=C2=A0 struct grub_fshelp_node *inode =3D &amp;data-&gt;inode;<br>
+=C2=A0 grub_off_t off =3D file-&gt;offset;<br>
+=C2=A0 grub_uint64_t ret =3D 0, file_size;<br>
+=C2=A0 grub_err_t err;<br>
+<br>
+=C2=A0 if (!inode-&gt;inode_loaded)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 err =3D erofs_read_inode (data, inode);<br>
+=C2=A0 =C2=A0 =C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_IO, &quot;cannot re=
ad @ inode %&quot; PRIuGRUB_UINT64_T, inode-&gt;ino);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return -1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 file_size =3D erofs_inode_file_size (inode);<br>
+<br>
+=C2=A0 if (off &gt; file_size)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_IO, &quot;read past EOF @ inode =
%&quot; PRIuGRUB_UINT64_T, inode-&gt;ino);<br>
+=C2=A0 =C2=A0 =C2=A0 return -1;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 if (off =3D=3D file_size)<br>
+=C2=A0 =C2=A0 return 0;<br>
+<br>
+=C2=A0 if (off + len &gt; file_size)<br>
+=C2=A0 =C2=A0 len =3D file_size - off;<br>
+<br>
+=C2=A0 err =3D erofs_read_raw_data (inode, (grub_uint8_t *) buf, len, off,=
 &amp;ret);<br>
+=C2=A0 if (err !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_IO, &quot;cannot read file @ ino=
de %&quot; PRIuGRUB_UINT64_T, inode-&gt;ino);<br>
+=C2=A0 =C2=A0 =C2=A0 return -1;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return ret;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_erofs_close (grub_file_t file)<br>
+{<br>
+=C2=A0 grub_free (file-&gt;data);<br>
+<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_erofs_uuid (grub_device_t device, char **uuid)<br>
+{<br>
+=C2=A0 struct grub_erofs_data *data;<br>
+<br>
+=C2=A0 data =3D erofs_mount (device-&gt;disk, false);<br>
+=C2=A0 if (!data)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 *uuid =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 *uuid =3D grub_xasprintf (&quot;%pG&quot;, &amp;data-&gt;sb.uuid);<=
br>
+<br>
+=C2=A0 grub_free (data);<br>
+<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_erofs_label (grub_device_t device, char **label)<br>
+{<br>
+=C2=A0 struct grub_erofs_data *data;<br>
+<br>
+=C2=A0 data =3D erofs_mount (device-&gt;disk, false);<br>
+=C2=A0 if (!data)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 *label =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 *label =3D grub_strndup ((char *) data-&gt;sb.volume_name, sizeof (=
data-&gt;sb.volume_name));<br>
+=C2=A0 if (!*label)<br>
+=C2=A0 =C2=A0 return grub_errno;<br>
+<br>
+=C2=A0 grub_free (data);<br>
+<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_erofs_mtime (grub_device_t device, grub_int64_t *tm)<br>
+{<br>
+=C2=A0 struct grub_erofs_data *data;<br>
+<br>
+=C2=A0 data =3D erofs_mount (device-&gt;disk, false);<br>
+=C2=A0 if (!data)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 *tm =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 *tm =3D grub_le_to_cpu64 (data-&gt;sb.build_time);<br>
+<br>
+=C2=A0 grub_free (data);<br>
+<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static struct grub_fs grub_erofs_fs =3D {<br>
+=C2=A0 =C2=A0 .name =3D &quot;erofs&quot;,<br>
+=C2=A0 =C2=A0 .fs_dir =3D grub_erofs_dir,<br>
+=C2=A0 =C2=A0 .fs_open =3D grub_erofs_open,<br>
+=C2=A0 =C2=A0 .fs_read =3D grub_erofs_read,<br>
+=C2=A0 =C2=A0 .fs_close =3D grub_erofs_close,<br>
+=C2=A0 =C2=A0 .fs_uuid =3D grub_erofs_uuid,<br>
+=C2=A0 =C2=A0 .fs_label =3D grub_erofs_label,<br>
+=C2=A0 =C2=A0 .fs_mtime =3D grub_erofs_mtime,<br>
+#ifdef GRUB_UTIL<br>
+=C2=A0 =C2=A0 .reserved_first_sector =3D 1,<br>
+=C2=A0 =C2=A0 .blocklist_install =3D 0,<br>
+#endif<br>
+=C2=A0 =C2=A0 .next =3D 0,<br>
+};<br>
+<br>
+GRUB_MOD_INIT (erofs)<br>
+{<br>
+=C2=A0 grub_fs_register (&amp;grub_erofs_fs);<br>
+}<br>
+<br>
+GRUB_MOD_FINI (erofs)<br>
+{<br>
+=C2=A0 grub_fs_unregister (&amp;grub_erofs_fs);<br>
+}<br>
\ No newline at end of file<br>
diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c<br>
index 7cee5d75c..67240d64d 100644<br>
--- a/grub-core/kern/misc.c<br>
+++ b/grub-core/kern/misc.c<br>
@@ -594,6 +594,20 @@ grub_strlen (const char *s)<br>
=C2=A0 =C2=A0return p - s;<br>
=C2=A0}<br>
<br>
+grub_size_t<br>
+grub_strnlen (const char *s, grub_size_t n)<br>
+{<br>
+=C2=A0 const char *p =3D s;<br>
+<br>
+=C2=A0 if (n =3D=3D 0)<br>
+=C2=A0 =C2=A0 return 0;<br>
+<br>
+=C2=A0 while (n-- &amp;&amp; *p)<br>
+=C2=A0 =C2=A0 p++;<br>
+<br>
+=C2=A0 return p - s;<br>
+}<br>
+<br>
=C2=A0static inline void<br>
=C2=A0grub_reverse (char *str)<br>
=C2=A0{<br>
diff --git a/include/grub/misc.h b/include/grub/misc.h<br>
index 1b35a167f..eb4aa55c1 100644<br>
--- a/include/grub/misc.h<br>
+++ b/include/grub/misc.h<br>
@@ -335,6 +335,7 @@ char *EXPORT_FUNC(grub_strdup) (const char *s) WARN_UNU=
SED_RESULT;<br>
=C2=A0char *EXPORT_FUNC(grub_strndup) (const char *s, grub_size_t n) WARN_U=
NUSED_RESULT;<br>
=C2=A0void *EXPORT_FUNC(grub_memset) (void *s, int c, grub_size_t n);<br>
=C2=A0grub_size_t EXPORT_FUNC(grub_strlen) (const char *s) WARN_UNUSED_RESU=
LT;<br>
+grub_size_t EXPORT_FUNC(grub_strnlen) (const char *s, grub_size_t n) WARN_=
UNUSED_RESULT;<br>
<br>
=C2=A0/* Replace all `ch&#39; characters of `input&#39; with `with&#39; and=
 copy the<br>
=C2=A0 =C2=A0 result into `output&#39;; return EOS address of `output&#39;.=
 */<br>
-- <br>
2.44.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000007991d4061725dc23--


--===============6919067514484042025==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6919067514484042025==--

