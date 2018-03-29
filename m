Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f1a6p-0003YC-J9
	for mharc-grub-devel@gnu.org; Thu, 29 Mar 2018 12:09:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36103)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1f1a6i-0003SJ-B4
	for grub-devel@gnu.org; Thu, 29 Mar 2018 12:09:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1f1a6b-0000aZ-B5
	for grub-devel@gnu.org; Thu, 29 Mar 2018 12:08:56 -0400
Received: from mail-wm0-x243.google.com ([2a00:1450:400c:c09::243]:50373)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <pete@akeo.ie>) id 1f1a6a-0000Zs-IR
	for grub-devel@gnu.org; Thu, 29 Mar 2018 12:08:49 -0400
Received: by mail-wm0-x243.google.com with SMTP id l201so11701123wmg.0
	for <grub-devel@gnu.org>; Thu, 29 Mar 2018 09:08:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=akeo-ie.20150623.gappssmtp.com; s=20150623;
	h=subject:to:cc:references:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-language;
	bh=uNVzLDQzzlf4EuwhNl41rPGzOs3dP78ZtUrLyJ7FevA=;
	b=cpyBZFnJGsTVXjwlzvgI/OovaFMymOfL0AFo1SHdV+bybsGf0AQ1VEGfvn3IrMzAoj
	xnf1e0lMw99glwVNw9H9cdp0b+WlJZoYuf0jH5WYzX+JjjVhmxzidunbd+z+tZCeODWe
	GJ75twj2APBSB4y6bYbcE/jLGRtjBPdSj+7eRzAKr0xz6AWiXFH3HTzMMenEUQqzK3MD
	qT8Z34s87tTbg1gnp64uVjBOBbyrqPB27Dn7dpwVi1Ixru1kSJKjDNFqw8X7eYoiuWCx
	kf76VQu1EcB/DjxgT1ZkbCsgh+LUHUwRRXlBrJD77g+ZSbg20pbO2sJyc8+MZWKqtJcm
	m7dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:cc:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-language;
	bh=uNVzLDQzzlf4EuwhNl41rPGzOs3dP78ZtUrLyJ7FevA=;
	b=DWsA0UsZQhdpV0K7n/2M0o307vXcIgGm/J2I+b6zJa29VBQbqO3M3ZZcpwMcHL7n3l
	sycFDPRHOW5Wfa6AL8s36LtiXOvkDOOGSN9o18BZRfMnrv4TUSChVPLCqgQ5toH7TKb9
	NaBsZxeLgP5GFV1OZejzcTcoX6NC+F0SDqJrRuEe2O8D8qYv2Sw8AUyWY/ekzGMs0RGU
	X44Fng+gjtmDR3HwmpaXHN8xKtymhK6boLrWwOcrsZKPgnTbC1hGBS+WXK84X/7fevwG
	ZPal46r90vzMwoIKzcP1TSVngoqD51QgQRhlzYh2+/Eu4oGPhdDyBGXQY1NWwwpCEN7A
	2Ufg==
X-Gm-Message-State: AElRT7EwlkWLkGv2J2bGViZAgcHeBrWu0I4gb2oIAAFn4GR8Ul8ijv3u
	nE+6llHX3gn0ny2oK3SITxXN3A==
X-Google-Smtp-Source: AIpwx4+V3af8fQrN+h6c3FNFSyu//9cRp+jaOZhF8kIkFUQ0cpOUypxVRJvl4vEFpg5LnU3FwVdMsA==
X-Received: by 10.80.136.107 with SMTP id c40mr7959470edc.231.1522339727175;
	Thu, 29 Mar 2018 09:08:47 -0700 (PDT)
Received: from [10.0.0.101] ([84.203.33.192])
	by smtp.googlemail.com with ESMTPSA id
	c56sm4436376eda.41.2018.03.29.09.08.43
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 29 Mar 2018 09:08:45 -0700 (PDT)
Subject: Re: [PATCH] F2FS support
To: grub-devel@gnu.org
Cc: arvidjaar@gmail.com, jaegeuk@kernel.org, phcoder@gmail.com
References: <76ef281d-68e7-6e0f-5607-ea6eb82c5949@akeo.ie>
	<20180328120452.GB31516@router-fw-old.local.net-space.pl>
From: Pete Batard <pete@akeo.ie>
Message-ID: <a9f0a1a6-4dc2-bed2-0bd3-b613e1c0a857@akeo.ie>
Date: Thu, 29 Mar 2018 17:08:42 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <20180328120452.GB31516@router-fw-old.local.net-space.pl>
Content-Type: multipart/mixed; boundary="------------B9D831BC3DE1EB51E6913706"
Content-Language: en-GB
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::243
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
X-List-Received-Date: Thu, 29 Mar 2018 16:09:03 -0000

This is a multi-part message in MIME format.
--------------B9D831BC3DE1EB51E6913706
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daniel,

Thanks for reviewing the patch.
Here's a v2 that takes your comments into account.

Regards,

/Pete

On 2018.03.28 13:04, Daniel Kiper wrote:
> On Thu, Mar 22, 2018 at 04:47:47PM +0000, Pete Batard wrote:
>>  From 40030514e682191281e8ddba8d1e0835e6b685dc Mon Sep 17 00:00:00 2001
>> From: Jaegeuk Kim <jaegeuk@kernel.org>
>> Date: Thu, 4 May 2017 19:12:00 +0100
>> Subject: [PATCH] F2FS support
>>
>> "F2FS (Flash-Friendly File System) is flash-friendly file system which was merged
>> into Linux kernel v3.8 in 2013.
>>
>> The motive for F2FS was to build a file system that from the start, takes into
>> account the characteristics of NAND flash memory-based storage devices (such as
>> solid-state disks, eMMC, and SD cards).
>>
>> F2FS was designed on a basis of a log-structured file system approach, which
>> remedies some known issues of the older log structured file systems, such as
>> the snowball effect of wandering trees and high cleaning overhead. In addition,
>> since a NAND-based storage device shows different characteristics according to
>> its internal geometry or flash memory management scheme (such as the Flash
>> Translation Layer or FTL), it supports various parameters not only for
>> configuring on-disk layout, but also for selecting allocation and cleaning
>> algorithm.", quote by https://en.wikipedia.org/wiki/F2FS.
>>
>> The source codes for F2FS are available from:
>>
>> http://git.kernel.org/cgit/linux/kernel/git/jaegeuk/f2fs.git
>> http://git.kernel.org/cgit/linux/kernel/git/jaegeuk/f2fs-tools.git
>>
>> Update:
>>   - This patch has been integrated in OpenMandriva Lx 3.
>>     https://www.openmandriva.org/
>>
>> Acked-by: Andrei Borzenkov <arvidjaar@gmail.com>
> 
> Please drop this Acked-by. I will ask you to do some changes, mostly
> nitpicks, and this means that it is no longer valid.
> 
>> Signed-off-by: Jaegeuk Kim <jaegeuk@kernel.org>
> 
> Lack of your SOB.
> 
> [...]
> 
>> diff --git a/docs/grub.texi b/docs/grub.texi
>> index 65b4bbe..5afdc5a 100644
>> --- a/docs/grub.texi
>> +++ b/docs/grub.texi
>> @@ -360,7 +360,8 @@ blocklist notation. The currently supported filesystem types are @dfn{Amiga
>>   Fast FileSystem (AFFS)}, @dfn{AtheOS fs}, @dfn{BeFS},
>>   @dfn{BtrFS} (including raid0, raid1, raid10, gzip and lzo),
>>   @dfn{cpio} (little- and big-endian bin, odc and newc variants),
>> -@dfn{Linux ext2/ext3/ext4}, @dfn{DOS FAT12/FAT16/FAT32}, @dfn{exFAT}, @dfn{HFS},
>> +@dfn{Linux ext2/ext3/ext4}, @dfn{DOS FAT12/FAT16/FAT32}, @dfn{exFAT},
>> +@dfn{f2fs}, @dfn{HFS},
>>   @dfn{HFS+}, @dfn{ISO9660} (including Joliet, Rock-ridge and multi-chunk files),
> 
> I would like to see this in one line:
> 
> @dfn{exFAT}, @dfn{f2fs}, @dfn{HFS}, @dfn{HFS+},
> 
> Hmmm... s/f2fs/F2FS/?
> 
>>   @dfn{JFS}, @dfn{Minix fs} (versions 1, 2 and 3), @dfn{nilfs2},
>>   @dfn{NTFS} (including compression), @dfn{ReiserFS}, @dfn{ROMFS},
>> @@ -5375,7 +5376,7 @@ NTFS, JFS, UDF, HFS+, exFAT, long filenames in FAT, Joliet part of
>>   ISO9660 are treated as UTF-16 as per specification. AFS and BFS are read
>>   as UTF-8, again according to specification. BtrFS, cpio, tar, squash4, minix,
>>   minix2, minix3, ROMFS, ReiserFS, XFS, ext2, ext3, ext4, FAT (short names),
>> -RockRidge part of ISO9660, nilfs2, UFS1, UFS2 and ZFS are assumed
>> +f2fs, RockRidge part of ISO9660, nilfs2, UFS1, UFS2 and ZFS are assumed
> 
> s/f2fs/F2FS/?
> 
>>   to be UTF-8. This might be false on systems configured with legacy charset
>>   but as long as the charset used is superset of ASCII you should be able to
>>   access ASCII-named files. And it's recommended to configure your system to use
>> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
>> index 2c1d62c..fc4767f 100644
>> --- a/grub-core/Makefile.core.def
>> +++ b/grub-core/Makefile.core.def
>> @@ -1315,6 +1315,11 @@ module = {
>>   };
>>
>>   module = {
>> +  name = f2fs;
>> +  common = fs/f2fs.c;
>> +};
>> +
>> +module = {
>>     name = fshelp;
>>     common = fs/fshelp.c;
>>   };
>> diff --git a/grub-core/fs/f2fs.c b/grub-core/fs/f2fs.c
>> new file mode 100644
>> index 0000000..7fb256f
>> --- /dev/null
>> +++ b/grub-core/fs/f2fs.c
>> @@ -0,0 +1,1289 @@
>> +/*
>> + *  f2fs.c - Flash-Friendly File System
>> + *
>> + *  Written by Jaegeuk Kim <jaegeuk@kernel.org>
>> + *
>> + *  Copyright (C) 2015  Free Software Foundation, Inc.
>> + *
>> + *  GRUB is free software: you can redistribute it and/or modify
>> + *  it under the terms of the GNU General Public License as published by
>> + *  the Free Software Foundation, either version 3 of the License, or
>> + *  (at your option) any later version.
>> + *
>> + *  GRUB is distributed in the hope that it will be useful,
>> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
>> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>> + *  GNU General Public License for more details.
>> + *
>> + *  You should have received a copy of the GNU General Public License
>> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>> + */
> 
> Lack of empty line.
> 
>> +#include <grub/err.h>
>> +#include <grub/file.h>
>> +#include <grub/mm.h>
>> +#include <grub/misc.h>
>> +#include <grub/disk.h>
>> +#include <grub/dl.h>
>> +#include <grub/types.h>
>> +#include <grub/charset.h>
>> +#include <grub/fshelp.h>
>> +
>> +GRUB_MOD_LICENSE ("GPLv3+");
>> +
>> +/* F2FS Magic Number */
>> +#define F2FS_SUPER_MAGIC	0xF2F52010
>> +#define CHECKSUM_OFFSET		4092		/* must be aligned 4 bytes */
>> +#define U32_CHECKSUM_OFFSET	(CHECKSUM_OFFSET >> 2)
>> +
>> +/* byte-size offset */
>> +#define F2FS_SUPER_OFFSET	((grub_disk_addr_t)1024)
>> +#define F2FS_SUPER_OFFSET0	(F2FS_SUPER_OFFSET >> GRUB_DISK_SECTOR_BITS)
>> +#define F2FS_SUPER_OFFSET1	((F2FS_SUPER_OFFSET + F2FS_BLKSIZE) >>	\
> 
> Redundant space before "\".
> 
>> +						GRUB_DISK_SECTOR_BITS)
>> +
>> +/* 9 bits for 512 bytes */
>> +#define F2FS_MIN_LOG_SECTOR_SIZE	9
>> +
>> +/* support only 4KB block */
>> +#define F2FS_BLK_BITS	12
>> +#define F2FS_BLKSIZE	(1 << F2FS_BLK_BITS)
> 
> Could you align the values above to the values at line below?
> 
>> +#define F2FS_BLK_SEC_BITS	(F2FS_BLK_BITS - GRUB_DISK_SECTOR_BITS)
>> +
>> +#define VERSION_LEN	256
> 
> Ditto.
> 
>> +#define F2FS_MAX_EXTENSION	64
>> +
>> +#define CP_COMPACT_SUM_FLAG	0x00000004
>> +#define CP_UMOUNT_FLAG	0x00000001
> 
> Ditto.
> 
>> +
>> +#define MAX_ACTIVE_LOGS	16
> 
> Ditto.
> 
>> +#define MAX_ACTIVE_NODE_LOGS	8
>> +#define MAX_ACTIVE_DATA_LOGS	8
>> +#define	NR_CURSEG_DATA_TYPE	3
>> +#define NR_CURSEG_NODE_TYPE	3
>> +#define NR_CURSEG_TYPE	(NR_CURSEG_DATA_TYPE + NR_CURSEG_NODE_TYPE)
> 
> Ditto.
> 
>> +
>> +#define ENTRIES_IN_SUM	512
>> +#define	SUMMARY_SIZE	7
>> +#define	SUM_FOOTER_SIZE	5
>> +#define JENTRY_SIZE	(sizeof(struct grub_f2fs_nat_jent))
> 
> Same for 4 lines above.
> 
>> +#define SUM_ENTRIES_SIZE	(SUMMARY_SIZE * ENTRIES_IN_SUM)
>> +#define SUM_JOURNAL_SIZE	(F2FS_BLKSIZE - SUM_FOOTER_SIZE -\
> 
> Please add space after "-" before "\".
> 
>> +				SUM_ENTRIES_SIZE)
>> +#define NAT_JOURNAL_ENTRIES	((SUM_JOURNAL_SIZE - 2) / JENTRY_SIZE)
>> +#define NAT_JOURNAL_RESERVED	((SUM_JOURNAL_SIZE - 2) % JENTRY_SIZE)
>> +
>> +#define NAT_ENTRY_SIZE (sizeof(struct grub_f2fs_nat_entry))
>> +#define NAT_ENTRY_PER_BLOCK (F2FS_BLKSIZE / NAT_ENTRY_SIZE)
> 
> Lack of alignment for two lines above.
> 
>> +#define F2FS_NAME_LEN	255
>> +#define F2FS_SLOT_LEN	8
>> +#define NR_DENTRY_IN_BLOCK	214
>> +#define SIZE_OF_DIR_ENTRY	11	/* by byte */
>> +#define BITS_PER_BYTE	8
> 
> More unaligned lines.
> 
>> +#define SIZE_OF_DENTRY_BITMAP	((NR_DENTRY_IN_BLOCK + BITS_PER_BYTE - 1) / \
>> +				BITS_PER_BYTE)
>> +#define SIZE_OF_RESERVED	(F2FS_BLKSIZE - ((SIZE_OF_DIR_ENTRY + \
>> +				F2FS_SLOT_LEN) * \
>> +				NR_DENTRY_IN_BLOCK + SIZE_OF_DENTRY_BITMAP))
>> +
>> +#define F2FS_INLINE_XATTR_ADDRS	50	/* 200 bytes for inline xattrs */
>> +#define DEF_ADDRS_PER_INODE	923	/* Address Pointers in an Inode */
>> +
>> +#define ADDRS_PER_BLOCK	1018	/* Address Pointers in a Direct Block */
>> +#define NIDS_PER_BLOCK	1018	/* Node IDs in an Indirect Block */
>> +#define	NODE_DIR1_BLOCK	(DEF_ADDRS_PER_INODE + 1)
>> +#define	NODE_DIR2_BLOCK	(DEF_ADDRS_PER_INODE + 2)
>> +#define	NODE_IND1_BLOCK	(DEF_ADDRS_PER_INODE + 3)
>> +#define	NODE_IND2_BLOCK	(DEF_ADDRS_PER_INODE + 4)
>> +#define	NODE_DIND_BLOCK	(DEF_ADDRS_PER_INODE + 5)
> 
> Same as above...
> 
>> +#define MAX_INLINE_DATA	(4 * (DEF_ADDRS_PER_INODE - \
>> +			F2FS_INLINE_XATTR_ADDRS - 1))
>> +#define NR_INLINE_DENTRY	(MAX_INLINE_DATA * BITS_PER_BYTE / \
>> +			((SIZE_OF_DIR_ENTRY + F2FS_SLOT_LEN) * \
>> +			 BITS_PER_BYTE + 1))
>> +#define INLINE_DENTRY_BITMAP_SIZE	((NR_INLINE_DENTRY + \
>> +			BITS_PER_BYTE - 1) / BITS_PER_BYTE)
>> +#define INLINE_RESERVED_SIZE	(MAX_INLINE_DATA - \
>> +			((SIZE_OF_DIR_ENTRY + F2FS_SLOT_LEN) * \
>> +			 NR_INLINE_DENTRY + INLINE_DENTRY_BITMAP_SIZE))
>> +#define CURSEG_HOT_DATA	0
> 
> Unreadable mess, please fix this...
> 
>> +#define CKPT_FLAG_SET(ckpt, f)	\
>> +		(ckpt)->ckpt_flags & grub_cpu_to_le32_compile_time (f)
>> +
>> +#define F2FS_INLINE_XATTR	0x01	/* file inline xattr flag */
>> +#define F2FS_INLINE_DATA	0x02	/* file inline data flag */
>> +#define F2FS_INLINE_DENTRY	0x04	/* file inline dentry flag */
>> +#define F2FS_DATA_EXIST		0x08	/* file inline data exist flag */
>> +#define F2FS_INLINE_DOTS	0x10	/* file having implicit dot dentries */
>> +
>> +enum FILE_TYPE
>> +{
>> +  F2FS_FT_UNKNOWN,
>> +  F2FS_FT_REG_FILE = 1,
>> +  F2FS_FT_DIR = 2,
>> +  F2FS_FT_SYMLINK = 7,
> 
> Could you do this?
> 
>    F2FS_FT_REG_FILE = 1,
>    F2FS_FT_DIR      = 2,
>    F2FS_FT_SYMLINK  = 7,
> 
>> +};
>> +
>> +#define MAX_VOLUME_NAME		512
> 
> Please put this together with constants definitions.
> 
>> +struct grub_f2fs_superblock
>> +{
>> +  grub_uint32_t magic;
>> +  grub_uint16_t dummy1[2];
>> +  grub_uint32_t log_sectorsize;
>> +  grub_uint32_t log_sectors_per_block;
>> +  grub_uint32_t log_blocksize;
>> +  grub_uint32_t log_blocks_per_seg;
>> +  grub_uint32_t segs_per_sec;
>> +  grub_uint32_t secs_per_zone;
>> +  grub_uint32_t checksum_offset;
>> +  grub_uint8_t dummy2[40];
>> +  grub_uint32_t cp_blkaddr;
>> +  grub_uint32_t sit_blkaddr;
>> +  grub_uint32_t nat_blkaddr;
>> +  grub_uint32_t ssa_blkaddr;
>> +  grub_uint32_t main_blkaddr;
>> +  grub_uint32_t root_ino;
>> +  grub_uint32_t node_ino;
>> +  grub_uint32_t meta_ino;
>> +  grub_uint8_t uuid[16];
>> +  grub_uint16_t volume_name[MAX_VOLUME_NAME];
>> +  grub_uint32_t extension_count;
>> +  grub_uint8_t extension_list[F2FS_MAX_EXTENSION][8];
>> +  grub_uint32_t cp_payload;
>> +  grub_uint8_t version[VERSION_LEN];
>> +  grub_uint8_t init_version[VERSION_LEN];
> 
> Could you align all member names in one column?
> Please use spaces here, e.g. dummy2[] requires 2 spaces.
> 
>> +} GRUB_PACKED;
>> +
>> +struct grub_f2fs_checkpoint
>> +{
>> +  grub_uint64_t checkpoint_ver;
>> +  grub_uint64_t user_block_count;
>> +  grub_uint64_t valid_block_count;
>> +  grub_uint32_t rsvd_segment_count;
>> +  grub_uint32_t overprov_segment_count;
>> +  grub_uint32_t free_segment_count;
>> +  grub_uint32_t cur_node_segno[MAX_ACTIVE_NODE_LOGS];
>> +  grub_uint16_t cur_node_blkoff[MAX_ACTIVE_NODE_LOGS];
>> +  grub_uint32_t cur_data_segno[MAX_ACTIVE_DATA_LOGS];
>> +  grub_uint16_t cur_data_blkoff[MAX_ACTIVE_DATA_LOGS];
>> +  grub_uint32_t ckpt_flags;
>> +  grub_uint32_t cp_pack_total_block_count;
>> +  grub_uint32_t cp_pack_start_sum;
>> +  grub_uint32_t valid_node_count;
>> +  grub_uint32_t valid_inode_count;
>> +  grub_uint32_t next_free_nid;
>> +  grub_uint32_t sit_ver_bitmap_bytesize;
>> +  grub_uint32_t nat_ver_bitmap_bytesize;
>> +  grub_uint32_t checksum_offset;
>> +  grub_uint64_t elapsed_time;
>> +  grub_uint8_t alloc_type[MAX_ACTIVE_LOGS];
>> +  grub_uint8_t sit_nat_version_bitmap[3900];
> 
> Ditto.
> 
>> +  grub_uint32_t checksum;
>> +} GRUB_PACKED;
>> +
>> +struct grub_f2fs_nat_entry {
>> +  grub_uint8_t version;
> 
> Same as above.
> 
>> +  grub_uint32_t ino;
>> +  grub_uint32_t block_addr;
>> +} GRUB_PACKED;
>> +
>> +struct grub_f2fs_nat_jent
>> +{
>> +  grub_uint32_t nid;
>> +  struct grub_f2fs_nat_entry ne;
> 
> Ditto. Hmmm... I am not sure about this one...
> If there are structs in struct then leave them as is.
> 
>> +} GRUB_PACKED;
>> +
>> +struct grub_f2fs_nat_journal {
>> +  grub_uint16_t n_nats;
>> +  struct grub_f2fs_nat_jent entries[NAT_JOURNAL_ENTRIES];
>> +  grub_uint8_t reserved[NAT_JOURNAL_RESERVED];
>> +} GRUB_PACKED;
>> +
>> +struct grub_f2fs_nat_block {
>> +  struct grub_f2fs_nat_entry ne[NAT_ENTRY_PER_BLOCK];
>> +} GRUB_PACKED;
>> +
>> +struct grub_f2fs_dir_entry
>> +{
>> +  grub_uint32_t hash_code;
>> +  grub_uint32_t ino;
>> +  grub_uint16_t name_len;
>> +  grub_uint8_t file_type;
> 
> However, align this please.
> 
>> +} GRUB_PACKED;
>> +
>> +struct grub_f2fs_inline_dentry
>> +{
>> +  grub_uint8_t dentry_bitmap[INLINE_DENTRY_BITMAP_SIZE];
>> +  grub_uint8_t reserved[INLINE_RESERVED_SIZE];
>> +  struct grub_f2fs_dir_entry dentry[NR_INLINE_DENTRY];
>> +  grub_uint8_t filename[NR_INLINE_DENTRY][F2FS_SLOT_LEN];
>> +} GRUB_PACKED;
>> +
>> +struct grub_f2fs_dentry_block {
>> +  grub_uint8_t dentry_bitmap[SIZE_OF_DENTRY_BITMAP];
>> +  grub_uint8_t reserved[SIZE_OF_RESERVED];
>> +  struct grub_f2fs_dir_entry dentry[NR_DENTRY_IN_BLOCK];
>> +  grub_uint8_t filename[NR_DENTRY_IN_BLOCK][F2FS_SLOT_LEN];
>> +} GRUB_PACKED;
>> +
>> +struct grub_f2fs_inode
>> +{
>> +  grub_uint16_t i_mode;
>> +  grub_uint8_t i_advise;
>> +  grub_uint8_t i_inline;
>> +  grub_uint32_t i_uid;
>> +  grub_uint32_t i_gid;
>> +  grub_uint32_t i_links;
>> +  grub_uint64_t i_size;
>> +  grub_uint64_t i_blocks;
>> +  grub_uint64_t i_atime;
>> +  grub_uint64_t i_ctime;
>> +  grub_uint64_t i_mtime;
>> +  grub_uint32_t i_atime_nsec;
>> +  grub_uint32_t i_ctime_nsec;
>> +  grub_uint32_t i_mtime_nsec;
>> +  grub_uint32_t i_generation;
>> +  grub_uint32_t i_current_depth;
>> +  grub_uint32_t i_xattr_nid;
>> +  grub_uint32_t i_flags;
>> +  grub_uint32_t i_pino;
>> +  grub_uint32_t i_namelen;
>> +  grub_uint8_t i_name[F2FS_NAME_LEN];
>> +  grub_uint8_t i_dir_level;
>> +  grub_uint8_t i_ext[12];
>> +  grub_uint32_t i_addr[DEF_ADDRS_PER_INODE];
>> +  grub_uint32_t i_nid[5];
> 
> Ditto.
> 
>> +} GRUB_PACKED;
>> +
>> +struct grub_direct_node {
>> +  grub_uint32_t addr[ADDRS_PER_BLOCK];
>> +} GRUB_PACKED;
>> +
>> +struct grub_indirect_node {
>> +  grub_uint32_t nid[NIDS_PER_BLOCK];
>> +} GRUB_PACKED;
>> +
>> +struct grub_f2fs_node
>> +{
>> +  union
>> +  {
>> +    struct grub_f2fs_inode i;
>> +    struct grub_direct_node dn;
>> +    struct grub_indirect_node in;
>> +    char buf[F2FS_BLKSIZE - 40];	/* Should occupy F2FS_BLKSIZE totally */
> 
> Could you move the comment above this line?
> 
>> +  };
>> +  grub_uint8_t dummy[40];
>> +} GRUB_PACKED;
> 
> [...]
> 
>> +static inline int
> 
> Do we really need to enforce inlining here and below? I think that
> compiler should do work for us.
> 
>> +grub_f2fs_test_bit_le (int nr, const grub_uint8_t *addr)
>> +{
>> +  return addr[nr >> 3] & (1 << (nr & 7));
>> +}
>> +
>> +static inline char *
>> +__inline_addr (struct grub_f2fs_inode *inode)
>> +{
>> +  return (char *)&inode->i_addr[1];
>> +}
>> +
>> +static inline grub_uint64_t
>> +grub_f2fs_file_size (struct grub_f2fs_inode *inode)
>> +{
>> +  return grub_le_to_cpu64 (inode->i_size);
>> +}
>> +
>> +static inline grub_uint32_t
> 
> I am not sure about this one... Could you double check it?
> 
>> +__start_cp_addr (struct grub_f2fs_data *data)
>> +{
>> +  struct grub_f2fs_checkpoint *ckpt = &data->ckpt;
>> +  grub_uint32_t start_addr = data->cp_blkaddr;
>> +
>> +  if (!(ckpt->checkpoint_ver & grub_cpu_to_le64_compile_time(1)))
>> +    return start_addr + data->blocks_per_seg;
>> +  return start_addr;
>> +}
>> +
>> +static inline grub_uint32_t
>> +__start_sum_block (struct grub_f2fs_data *data)
>> +{
>> +  struct grub_f2fs_checkpoint *ckpt = &data->ckpt;
>> +
>> +  return __start_cp_addr (data) + grub_le_to_cpu32 (ckpt->cp_pack_start_sum);
>> +}
>> +
>> +static inline grub_uint32_t
>> +__sum_blk_addr (struct grub_f2fs_data *data, int base, int type)
>> +{
>> +  struct grub_f2fs_checkpoint *ckpt = &data->ckpt;
>> +
>> +  return __start_cp_addr (data) +
>> +	grub_le_to_cpu32 (ckpt->cp_pack_total_block_count)
>> +	- (base + 1) + type;
>> +}
>> +
>> +static inline void *
>> +__nat_bitmap_ptr (struct grub_f2fs_data *data)
>> +{
>> +  struct grub_f2fs_checkpoint *ckpt = &data->ckpt;
>> +  grub_uint32_t offset;
>> +
>> +  if (grub_le_to_cpu32 (data->sblock.cp_payload) > 0)
>> +    return ckpt->sit_nat_version_bitmap;
>> +
>> +  offset = grub_le_to_cpu32 (ckpt->sit_ver_bitmap_bytesize);
>> +  return ckpt->sit_nat_version_bitmap + offset;
>> +}
>> +
>> +static inline grub_uint32_t
>> +__get_node_id (struct grub_f2fs_node *rn, int off, int inode_block)
>> +{
>> +  if (inode_block)
>> +    return grub_le_to_cpu32 (rn->i.i_nid[off - NODE_DIR1_BLOCK]);
>> +  return grub_le_to_cpu32 (rn->in.nid[off]);
>> +}
>> +
>> +static inline grub_err_t
>> +grub_f2fs_block_read (struct grub_f2fs_data *data, grub_uint32_t blkaddr, void *buf)
>> +{
>> +  return grub_disk_read (data->disk,
>> +		((grub_disk_addr_t)blkaddr) << F2FS_BLK_SEC_BITS,
>> +		0, F2FS_BLKSIZE, buf);
>> +}
>> +
>> +/*
>> + * CRC32
>> +*/
>> +#define CRCPOLY_LE 0xedb88320
> 
> Please move this to constants definitions.
> 
> [...]
> 
>> +static void *
>> +validate_checkpoint (struct grub_f2fs_data *data, grub_uint32_t cp_addr,
>> +	grub_uint64_t *version)
>> +{
>> +  grub_uint32_t *cp_page_1, *cp_page_2;
>> +  struct grub_f2fs_checkpoint *cp_block;
>> +  grub_uint64_t cur_version = 0, pre_version = 0;
>> +  grub_uint32_t crc = 0;
>> +  grub_uint32_t crc_offset;
>> +  grub_err_t err;
>> +
>> +  /* Read the 1st cp block in this CP pack */
>> +  cp_page_1 = grub_malloc (F2FS_BLKSIZE);
>> +  if (!cp_page_1)
>> +    return NULL;
>> +
>> +  err = grub_f2fs_block_read (data, cp_addr, cp_page_1);
>> +  if (err)
>> +    goto invalid_cp1;
>> +
>> +  cp_block = (struct grub_f2fs_checkpoint *)cp_page_1;
>> +  crc_offset = grub_le_to_cpu32 (cp_block->checksum_offset);
>> +  if (crc_offset != CHECKSUM_OFFSET)
>> +    goto invalid_cp1;
>> +
>> +  crc = grub_le_to_cpu32 (*(cp_page_1 + U32_CHECKSUM_OFFSET));
>> +  if (!grub_f2fs_crc_valid (crc, cp_block, crc_offset))
>> +    goto invalid_cp1;
>> +
>> +  pre_version = grub_le_to_cpu64 (cp_block->checkpoint_ver);
>> +
>> +  /* Read the 2nd cp block in this CP pack */
>> +  cp_page_2 = grub_malloc (F2FS_BLKSIZE);
>> +  if (!cp_page_2)
>> +    goto invalid_cp1;
>> +
>> +  cp_addr += grub_le_to_cpu32 (cp_block->cp_pack_total_block_count) - 1;
>> +
>> +  err = grub_f2fs_block_read (data, cp_addr, cp_page_2);
>> +  if (err)
>> +    goto invalid_cp2;
>> +
>> +  cp_block = (struct grub_f2fs_checkpoint *)cp_page_2;
>> +  crc_offset = grub_le_to_cpu32 (cp_block->checksum_offset);
>> +  if (crc_offset != CHECKSUM_OFFSET)
>> +    goto invalid_cp2;
>> +
>> +  crc = grub_le_to_cpu32 (*(cp_page_2 + U32_CHECKSUM_OFFSET));
>> +  if (!grub_f2fs_crc_valid (crc, cp_block, crc_offset))
>> +    goto invalid_cp2;
>> +
>> +  cur_version = grub_le_to_cpu64 (cp_block->checkpoint_ver);
>> +  if (cur_version == pre_version)
>> +    {
>> +      *version = cur_version;
>> +      grub_free (cp_page_2);
>> +      return cp_page_1;
>> +    }
>> +
>> +invalid_cp2:
> 
> Please put one space before each label...
> 
>> +  grub_free (cp_page_2);
> 
> ...and empty line before each label.
> 
>> +invalid_cp1:
>> +  grub_free (cp_page_1);
>> +  return NULL;
>> +}
>> +
>> +static grub_err_t
>> +grub_f2fs_read_cp (struct grub_f2fs_data *data)
>> +{
>> +  void *cp1, *cp2, *cur_page;
>> +  grub_uint64_t cp1_version = 0, cp2_version = 0;
>> +  grub_uint64_t cp_start_blk_no;
>> +
>> +  /*
>> +   * Finding out valid cp block involves read both
>> +   * sets (cp pack1 and cp pack 2)
>> +   */
>> +  cp_start_blk_no = data->cp_blkaddr;
>> +  cp1 = validate_checkpoint (data, cp_start_blk_no, &cp1_version);
>> +  if (!cp1 && grub_errno)
>> +    return grub_errno;
>> +
>> +  /* The second checkpoint pack should start at the next segment */
>> +  cp_start_blk_no += data->blocks_per_seg;
>> +  cp2 = validate_checkpoint (data, cp_start_blk_no, &cp2_version);
>> +  if (!cp2 && grub_errno)
>> +    {
>> +      grub_free (cp1);
>> +      return grub_errno;
>> +    }
>> +
>> +  if (cp1 && cp2)
>> +    cur_page = (cp2_version > cp1_version) ? cp2 : cp1;
>> +  else if (cp1)
>> +    cur_page = cp1;
>> +  else if (cp2)
>> +    cur_page = cp2;
>> +  else
>> +    return grub_error (GRUB_ERR_BAD_FS, "no checkpoints");
>> +
>> +  grub_memcpy (&data->ckpt, cur_page, F2FS_BLKSIZE);
>> +
>> +  grub_free (cp1);
>> +  grub_free (cp2);
>> +  return 0;
>> +}
>> +
>> +static grub_err_t
>> +get_nat_journal (struct grub_f2fs_data *data)
>> +{
>> +  grub_uint32_t block;
>> +  char *buf;
>> +  grub_err_t err;
>> +
>> +  buf = grub_malloc (F2FS_BLKSIZE);
>> +  if (!buf)
>> +    return grub_errno;
>> +
>> +  if (CKPT_FLAG_SET(&data->ckpt, CP_COMPACT_SUM_FLAG))
>> +    block = __start_sum_block (data);
>> +  else if (CKPT_FLAG_SET (&data->ckpt, CP_UMOUNT_FLAG))
>> +    block = __sum_blk_addr (data, NR_CURSEG_TYPE, CURSEG_HOT_DATA);
>> +  else
>> +    block = __sum_blk_addr (data, NR_CURSEG_DATA_TYPE, CURSEG_HOT_DATA);
>> +
>> +  err = grub_f2fs_block_read (data, block, buf);
>> +  if (err)
>> +    goto fail;
>> +
>> +  if (CKPT_FLAG_SET (&data->ckpt, CP_COMPACT_SUM_FLAG))
>> +    grub_memcpy (&data->nat_j, buf, SUM_JOURNAL_SIZE);
>> +  else
>> +    grub_memcpy (&data->nat_j, buf + SUM_ENTRIES_SIZE, SUM_JOURNAL_SIZE);
>> +
>> +fail:
> 
> Ditto and below...
> 
>> +  grub_free (buf);
>> +  return err;
>> +}
> 
> Daniel
> 


--------------B9D831BC3DE1EB51E6913706
Content-Type: text/plain; charset=UTF-8;
 name="[PATCH v2] F2FS support.patch"
Content-Transfer-Encoding: base64
Content-Disposition: inline;
 filename="[PATCH v2] F2FS support.patch"

RnJvbSBjMzQ1ZGFlNjIzMmIwNmY4N2RhZTU5OWRmMzEzZmE4NjdhYWQzMjU2IE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBKYWVnZXVrIEtpbSA8amFlZ2V1a0BrZXJuZWwub3Jn
PgpEYXRlOiBUaHUsIDI5IE1hciAyMDE4IDE2OjM3OjM5ICswMTAwClN1YmplY3Q6IFtQQVRD
SF0gRjJGUyBzdXBwb3J0CgoiRjJGUyAoRmxhc2gtRnJpZW5kbHkgRmlsZSBTeXN0ZW0pIGlz
IGZsYXNoLWZyaWVuZGx5IGZpbGUgc3lzdGVtIHdoaWNoIHdhcyBtZXJnZWQKaW50byBMaW51
eCBrZXJuZWwgdjMuOCBpbiAyMDEzLgoKVGhlIG1vdGl2ZSBmb3IgRjJGUyB3YXMgdG8gYnVp
bGQgYSBmaWxlIHN5c3RlbSB0aGF0IGZyb20gdGhlIHN0YXJ0LCB0YWtlcyBpbnRvCmFjY291
bnQgdGhlIGNoYXJhY3RlcmlzdGljcyBvZiBOQU5EIGZsYXNoIG1lbW9yeS1iYXNlZCBzdG9y
YWdlIGRldmljZXMgKHN1Y2ggYXMKc29saWQtc3RhdGUgZGlza3MsIGVNTUMsIGFuZCBTRCBj
YXJkcykuCgpGMkZTIHdhcyBkZXNpZ25lZCBvbiBhIGJhc2lzIG9mIGEgbG9nLXN0cnVjdHVy
ZWQgZmlsZSBzeXN0ZW0gYXBwcm9hY2gsIHdoaWNoCnJlbWVkaWVzIHNvbWUga25vd24gaXNz
dWVzIG9mIHRoZSBvbGRlciBsb2cgc3RydWN0dXJlZCBmaWxlIHN5c3RlbXMsIHN1Y2ggYXMK
dGhlIHNub3diYWxsIGVmZmVjdCBvZiB3YW5kZXJpbmcgdHJlZXMgYW5kIGhpZ2ggY2xlYW5p
bmcgb3ZlcmhlYWQuIEluIGFkZGl0aW9uLApzaW5jZSBhIE5BTkQtYmFzZWQgc3RvcmFnZSBk
ZXZpY2Ugc2hvd3MgZGlmZmVyZW50IGNoYXJhY3RlcmlzdGljcyBhY2NvcmRpbmcgdG8KaXRz
IGludGVybmFsIGdlb21ldHJ5IG9yIGZsYXNoIG1lbW9yeSBtYW5hZ2VtZW50IHNjaGVtZSAo
c3VjaCBhcyB0aGUgRmxhc2gKVHJhbnNsYXRpb24gTGF5ZXIgb3IgRlRMKSwgaXQgc3VwcG9y
dHMgdmFyaW91cyBwYXJhbWV0ZXJzIG5vdCBvbmx5IGZvcgpjb25maWd1cmluZyBvbi1kaXNr
IGxheW91dCwgYnV0IGFsc28gZm9yIHNlbGVjdGluZyBhbGxvY2F0aW9uIGFuZCBjbGVhbmlu
ZwphbGdvcml0aG0uIiwgcXVvdGUgYnkgaHR0cHM6Ly9lbi53aWtpcGVkaWEub3JnL3dpa2kv
RjJGUy4KClRoZSBzb3VyY2UgY29kZXMgZm9yIEYyRlMgYXJlIGF2YWlsYWJsZSBmcm9tOgoK
aHR0cDovL2dpdC5rZXJuZWwub3JnL2NnaXQvbGludXgva2VybmVsL2dpdC9qYWVnZXVrL2Yy
ZnMuZ2l0Cmh0dHA6Ly9naXQua2VybmVsLm9yZy9jZ2l0L2xpbnV4L2tlcm5lbC9naXQvamFl
Z2V1ay9mMmZzLXRvb2xzLmdpdAoKVXBkYXRlOgogLSBUaGlzIHBhdGNoIGhhcyBiZWVuIGlu
dGVncmF0ZWQgaW4gT3Blbk1hbmRyaXZhIEx4IDMuCiAgIGh0dHBzOi8vd3d3Lm9wZW5tYW5k
cml2YS5vcmcvCgpTaWduZWQtb2ZmLWJ5OiBKYWVnZXVrIEtpbSA8amFlZ2V1a0BrZXJuZWwu
b3JnPgpTaWduZWQtb2ZmLWJ5OiBQZXRlIEJhdGFyZCA8cGV0ZUBha2VvLmllPgotLS0KIE1h
a2VmaWxlLnV0aWwuZGVmICAgICAgICAgICAgfCAgICA3ICsKIGRvY3MvZ3J1Yi50ZXhpICAg
ICAgICAgICAgICAgfCAgICA3ICstCiBncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgIHwg
ICAgNSArCiBncnViLWNvcmUvZnMvZjJmcy5jICAgICAgICAgIHwgMTI5NyArKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKIHBvL2V4Y2x1ZGUucG90ICAgICAg
ICAgICAgICAgfCAgICAxICsKIHRlc3RzL2YyZnNfdGVzdC5pbiAgICAgICAgICAgfCAgIDE5
ICsKIHRlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4gfCAgIDEwICstCiA3IGZpbGVzIGNo
YW5nZWQsIDEzNDEgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkKIGNyZWF0ZSBtb2Rl
IDEwMDY0NCBncnViLWNvcmUvZnMvZjJmcy5jCiBjcmVhdGUgbW9kZSAxMDA2NDQgdGVzdHMv
ZjJmc190ZXN0LmluCgpkaWZmIC0tZ2l0IGEvTWFrZWZpbGUudXRpbC5kZWYgYi9NYWtlZmls
ZS51dGlsLmRlZgppbmRleCBmOWNhY2NiLi4zMTgwYWM4IDEwMDY0NAotLS0gYS9NYWtlZmls
ZS51dGlsLmRlZgorKysgYi9NYWtlZmlsZS51dGlsLmRlZgpAQCAtOTksNiArOTksNyBAQCBs
aWJyYXJ5ID0gewogICBjb21tb24gPSBncnViLWNvcmUvZnMvZXh0Mi5jOwogICBjb21tb24g
PSBncnViLWNvcmUvZnMvZmF0LmM7CiAgIGNvbW1vbiA9IGdydWItY29yZS9mcy9leGZhdC5j
OworICBjb21tb24gPSBncnViLWNvcmUvZnMvZjJmcy5jOwogICBjb21tb24gPSBncnViLWNv
cmUvZnMvZnNoZWxwLmM7CiAgIGNvbW1vbiA9IGdydWItY29yZS9mcy9oZnMuYzsKICAgY29t
bW9uID0gZ3J1Yi1jb3JlL2ZzL2hmc3BsdXMuYzsKQEAgLTc3Niw2ICs3NzcsMTIgQEAgc2Ny
aXB0ID0gewogCiBzY3JpcHQgPSB7CiAgIHRlc3RjYXNlOworICBuYW1lID0gZjJmc190ZXN0
OworICBjb21tb24gPSB0ZXN0cy9mMmZzX3Rlc3QuaW47Cit9OworCitzY3JpcHQgPSB7Cisg
IHRlc3RjYXNlOwogICBuYW1lID0gbmlsZnMyX3Rlc3Q7CiAgIGNvbW1vbiA9IHRlc3RzL25p
bGZzMl90ZXN0LmluOwogfTsKZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9n
cnViLnRleGkKaW5kZXggNjViNGJiZS4uMGYyYWI5MSAxMDA2NDQKLS0tIGEvZG9jcy9ncnVi
LnRleGkKKysrIGIvZG9jcy9ncnViLnRleGkKQEAgLTM2MCw4ICszNjAsOSBAQCBibG9ja2xp
c3Qgbm90YXRpb24uIFRoZSBjdXJyZW50bHkgc3VwcG9ydGVkIGZpbGVzeXN0ZW0gdHlwZXMg
YXJlIEBkZm57QW1pZ2EKIEZhc3QgRmlsZVN5c3RlbSAoQUZGUyl9LCBAZGZue0F0aGVPUyBm
c30sIEBkZm57QmVGU30sCiBAZGZue0J0ckZTfSAoaW5jbHVkaW5nIHJhaWQwLCByYWlkMSwg
cmFpZDEwLCBnemlwIGFuZCBsem8pLAogQGRmbntjcGlvfSAobGl0dGxlLSBhbmQgYmlnLWVu
ZGlhbiBiaW4sIG9kYyBhbmQgbmV3YyB2YXJpYW50cyksCi1AZGZue0xpbnV4IGV4dDIvZXh0
My9leHQ0fSwgQGRmbntET1MgRkFUMTIvRkFUMTYvRkFUMzJ9LCBAZGZue2V4RkFUfSwgQGRm
bntIRlN9LAotQGRmbntIRlMrfSwgQGRmbntJU085NjYwfSAoaW5jbHVkaW5nIEpvbGlldCwg
Um9jay1yaWRnZSBhbmQgbXVsdGktY2h1bmsgZmlsZXMpLAorQGRmbntMaW51eCBleHQyL2V4
dDMvZXh0NH0sIEBkZm57RE9TIEZBVDEyL0ZBVDE2L0ZBVDMyfSwKK0BkZm57ZXhGQVR9LCBA
ZGZue0YyRlN9LCBAZGZue0hGU30sIEBkZm57SEZTK30sCitAZGZue0lTTzk2NjB9IChpbmNs
dWRpbmcgSm9saWV0LCBSb2NrLXJpZGdlIGFuZCBtdWx0aS1jaHVuayBmaWxlcyksCiBAZGZu
e0pGU30sIEBkZm57TWluaXggZnN9ICh2ZXJzaW9ucyAxLCAyIGFuZCAzKSwgQGRmbntuaWxm
czJ9LAogQGRmbntOVEZTfSAoaW5jbHVkaW5nIGNvbXByZXNzaW9uKSwgQGRmbntSZWlzZXJG
U30sIEBkZm57Uk9NRlN9LAogQGRmbntBbWlnYSBTbWFydCBGaWxlU3lzdGVtIChTRlMpfSwg
QGRmbntTcXVhc2g0fSwgQGRmbnt0YXJ9LCBAZGZue1VERn0sCkBAIC01Mzc1LDcgKzUzNzYs
NyBAQCBOVEZTLCBKRlMsIFVERiwgSEZTKywgZXhGQVQsIGxvbmcgZmlsZW5hbWVzIGluIEZB
VCwgSm9saWV0IHBhcnQgb2YKIElTTzk2NjAgYXJlIHRyZWF0ZWQgYXMgVVRGLTE2IGFzIHBl
ciBzcGVjaWZpY2F0aW9uLiBBRlMgYW5kIEJGUyBhcmUgcmVhZAogYXMgVVRGLTgsIGFnYWlu
IGFjY29yZGluZyB0byBzcGVjaWZpY2F0aW9uLiBCdHJGUywgY3BpbywgdGFyLCBzcXVhc2g0
LCBtaW5peCwKIG1pbml4MiwgbWluaXgzLCBST01GUywgUmVpc2VyRlMsIFhGUywgZXh0Miwg
ZXh0MywgZXh0NCwgRkFUIChzaG9ydCBuYW1lcyksCi1Sb2NrUmlkZ2UgcGFydCBvZiBJU085
NjYwLCBuaWxmczIsIFVGUzEsIFVGUzIgYW5kIFpGUyBhcmUgYXNzdW1lZAorRjJGUywgUm9j
a1JpZGdlIHBhcnQgb2YgSVNPOTY2MCwgbmlsZnMyLCBVRlMxLCBVRlMyIGFuZCBaRlMgYXJl
IGFzc3VtZWQKIHRvIGJlIFVURi04LiBUaGlzIG1pZ2h0IGJlIGZhbHNlIG9uIHN5c3RlbXMg
Y29uZmlndXJlZCB3aXRoIGxlZ2FjeSBjaGFyc2V0CiBidXQgYXMgbG9uZyBhcyB0aGUgY2hh
cnNldCB1c2VkIGlzIHN1cGVyc2V0IG9mIEFTQ0lJIHlvdSBzaG91bGQgYmUgYWJsZSB0bwog
YWNjZXNzIEFTQ0lJLW5hbWVkIGZpbGVzLiBBbmQgaXQncyByZWNvbW1lbmRlZCB0byBjb25m
aWd1cmUgeW91ciBzeXN0ZW0gdG8gdXNlCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvTWFrZWZp
bGUuY29yZS5kZWYgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKaW5kZXggMmMxZDYy
Yy4uZmM0NzY3ZiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCisr
KyBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgpAQCAtMTMxNSw2ICsxMzE1LDExIEBA
IG1vZHVsZSA9IHsKIH07CiAKIG1vZHVsZSA9IHsKKyAgbmFtZSA9IGYyZnM7CisgIGNvbW1v
biA9IGZzL2YyZnMuYzsKK307CisKK21vZHVsZSA9IHsKICAgbmFtZSA9IGZzaGVscDsKICAg
Y29tbW9uID0gZnMvZnNoZWxwLmM7CiB9OwpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL2Yy
ZnMuYyBiL2dydWItY29yZS9mcy9mMmZzLmMKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXgg
MDAwMDAwMC4uNGVlMDI1NwotLS0gL2Rldi9udWxsCisrKyBiL2dydWItY29yZS9mcy9mMmZz
LmMKQEAgLTAsMCArMSwxMjk3IEBACisvKgorICogIGYyZnMuYyAtIEZsYXNoLUZyaWVuZGx5
IEZpbGUgU3lzdGVtCisgKgorICogIFdyaXR0ZW4gYnkgSmFlZ2V1ayBLaW0gPGphZWdldWtA
a2VybmVsLm9yZz4KKyAqCisgKiAgQ29weXJpZ2h0IChDKSAyMDE1ICBGcmVlIFNvZnR3YXJl
IEZvdW5kYXRpb24sIEluYy4KKyAqCisgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3Ug
Y2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CisgKiAgaXQgdW5kZXIgdGhlIHRl
cm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkK
KyAqICB0aGUgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9m
IHRoZSBMaWNlbnNlLCBvcgorICogIChhdCB5b3VyIG9wdGlvbikgYW55IGxhdGVyIHZlcnNp
b24uCisgKgorICogIEdSVUIgaXMgZGlzdHJpYnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3
aWxsIGJlIHVzZWZ1bCwKKyAqICBidXQgV0lUSE9VVCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQg
ZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBvZgorICogIE1FUkNIQU5UQUJJTElUWSBvciBG
SVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVSUE9TRS4gIFNlZSB0aGUKKyAqICBHTlUgR2Vu
ZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRhaWxzLgorICoKKyAqICBZb3Ugc2hv
dWxkIGhhdmUgcmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGlj
ZW5zZQorICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3Lmdu
dS5vcmcvbGljZW5zZXMvPi4KKyAqLworCisjaW5jbHVkZSA8Z3J1Yi9lcnIuaD4KKyNpbmNs
dWRlIDxncnViL2ZpbGUuaD4KKyNpbmNsdWRlIDxncnViL21tLmg+CisjaW5jbHVkZSA8Z3J1
Yi9taXNjLmg+CisjaW5jbHVkZSA8Z3J1Yi9kaXNrLmg+CisjaW5jbHVkZSA8Z3J1Yi9kbC5o
PgorI2luY2x1ZGUgPGdydWIvdHlwZXMuaD4KKyNpbmNsdWRlIDxncnViL2NoYXJzZXQuaD4K
KyNpbmNsdWRlIDxncnViL2ZzaGVscC5oPgorCitHUlVCX01PRF9MSUNFTlNFICgiR1BMdjMr
Iik7CisKKy8qIEYyRlMgTWFnaWMgTnVtYmVyICovCisjZGVmaW5lIEYyRlNfU1VQRVJfTUFH
SUMgICAgICAgICAgMHhGMkY1MjAxMAorI2RlZmluZSBDSEVDS1NVTV9PRkZTRVQgICAgICAg
ICAgIDQwOTIgIC8qIG11c3QgYmUgYWxpZ25lZCA0IGJ5dGVzICovCisjZGVmaW5lIFUzMl9D
SEVDS1NVTV9PRkZTRVQgICAgICAgKENIRUNLU1VNX09GRlNFVCA+PiAyKQorCisvKiBieXRl
LXNpemUgb2Zmc2V0ICovCisjZGVmaW5lIEYyRlNfU1VQRVJfT0ZGU0VUICAgICAgICAgKChn
cnViX2Rpc2tfYWRkcl90KTEwMjQpCisjZGVmaW5lIEYyRlNfU1VQRVJfT0ZGU0VUMCAgICAg
ICAgKEYyRlNfU1VQRVJfT0ZGU0VUID4+IEdSVUJfRElTS19TRUNUT1JfQklUUykKKyNkZWZp
bmUgRjJGU19TVVBFUl9PRkZTRVQxICAgICAgICAoKEYyRlNfU1VQRVJfT0ZGU0VUICsgRjJG
U19CTEtTSVpFKSA+PiBcCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgR1JV
Ql9ESVNLX1NFQ1RPUl9CSVRTKQorCisvKiA5IGJpdHMgZm9yIDUxMiBieXRlcyAqLworI2Rl
ZmluZSBGMkZTX01JTl9MT0dfU0VDVE9SX1NJWkUgIDkKKworLyogc3VwcG9ydCBvbmx5IDRL
QiBibG9jayAqLworI2RlZmluZSBGMkZTX0JMS19CSVRTICAgICAgICAgICAgIDEyCisjZGVm
aW5lIEYyRlNfQkxLU0laRSAgICAgICAgICAgICAgKDEgPDwgRjJGU19CTEtfQklUUykKKyNk
ZWZpbmUgRjJGU19CTEtfU0VDX0JJVFMgICAgICAgICAoRjJGU19CTEtfQklUUyAtIEdSVUJf
RElTS19TRUNUT1JfQklUUykKKworI2RlZmluZSBWRVJTSU9OX0xFTiAgICAgICAgICAgICAg
IDI1NgorI2RlZmluZSBGMkZTX01BWF9FWFRFTlNJT04gICAgICAgIDY0CisKKyNkZWZpbmUg
Q1BfQ09NUEFDVF9TVU1fRkxBRyAgICAgICAweDAwMDAwMDA0CisjZGVmaW5lIENQX1VNT1VO
VF9GTEFHICAgICAgICAgICAgMHgwMDAwMDAwMQorCisjZGVmaW5lIE1BWF9BQ1RJVkVfTE9H
UyAgICAgICAgICAgMTYKKyNkZWZpbmUgTUFYX0FDVElWRV9OT0RFX0xPR1MgICAgICA4Cisj
ZGVmaW5lIE1BWF9BQ1RJVkVfREFUQV9MT0dTICAgICAgOAorI2RlZmluZSBOUl9DVVJTRUdf
REFUQV9UWVBFICAgICAgIDMKKyNkZWZpbmUgTlJfQ1VSU0VHX05PREVfVFlQRSAgICAgICAz
CisjZGVmaW5lIE5SX0NVUlNFR19UWVBFICAgICAgICAgICAgKE5SX0NVUlNFR19EQVRBX1RZ
UEUgKyBOUl9DVVJTRUdfTk9ERV9UWVBFKQorCisjZGVmaW5lIEVOVFJJRVNfSU5fU1VNICAg
ICAgICAgICAgNTEyCisjZGVmaW5lIFNVTU1BUllfU0laRSAgICAgICAgICAgICAgNworI2Rl
ZmluZSBTVU1fRk9PVEVSX1NJWkUgICAgICAgICAgIDUKKyNkZWZpbmUgSkVOVFJZX1NJWkUg
ICAgICAgICAgICAgICAoc2l6ZW9mKHN0cnVjdCBncnViX2YyZnNfbmF0X2plbnQpKQorI2Rl
ZmluZSBTVU1fRU5UUklFU19TSVpFICAgICAgICAgIChTVU1NQVJZX1NJWkUgKiBFTlRSSUVT
X0lOX1NVTSkKKyNkZWZpbmUgU1VNX0pPVVJOQUxfU0laRSAgICAgICAgICAoRjJGU19CTEtT
SVpFIC0gU1VNX0ZPT1RFUl9TSVpFIC0gXAorICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIFNVTV9FTlRSSUVTX1NJWkUpCisjZGVmaW5lIE5BVF9KT1VSTkFMX0VOVFJJRVMg
ICAgICAgKChTVU1fSk9VUk5BTF9TSVpFIC0gMikgLyBKRU5UUllfU0laRSkKKyNkZWZpbmUg
TkFUX0pPVVJOQUxfUkVTRVJWRUQgICAgICAoKFNVTV9KT1VSTkFMX1NJWkUgLSAyKSAlIEpF
TlRSWV9TSVpFKQorCisjZGVmaW5lIE5BVF9FTlRSWV9TSVpFICAgICAgICAgICAgKHNpemVv
ZihzdHJ1Y3QgZ3J1Yl9mMmZzX25hdF9lbnRyeSkpCisjZGVmaW5lIE5BVF9FTlRSWV9QRVJf
QkxPQ0sgICAgICAgKEYyRlNfQkxLU0laRSAvIE5BVF9FTlRSWV9TSVpFKQorCisjZGVmaW5l
IEYyRlNfTkFNRV9MRU4gICAgICAgICAgICAgMjU1CisjZGVmaW5lIEYyRlNfU0xPVF9MRU4g
ICAgICAgICAgICAgOAorI2RlZmluZSBOUl9ERU5UUllfSU5fQkxPQ0sgICAgICAgIDIxNAor
I2RlZmluZSBTSVpFX09GX0RJUl9FTlRSWSAgICAgICAgIDExICAgIC8qIGJ5IGJ5dGUgKi8K
KyNkZWZpbmUgQklUU19QRVJfQllURSAgICAgICAgICAgICA4CisjZGVmaW5lIFNJWkVfT0Zf
REVOVFJZX0JJVE1BUCAgICAgKChOUl9ERU5UUllfSU5fQkxPQ0sgKyBCSVRTX1BFUl9CWVRF
IC0gMSkgLyBcCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgQklUU19QRVJf
QllURSkKKyNkZWZpbmUgU0laRV9PRl9SRVNFUlZFRCAgICAgICAgICAoRjJGU19CTEtTSVpF
IC0gXAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICgoU0laRV9PRl9ESVJf
RU5UUlkgKyBGMkZTX1NMT1RfTEVOKSAqIFwKKyAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBOUl9ERU5UUllfSU5fQkxPQ0sgKyBTSVpFX09GX0RFTlRSWV9CSVRNQVApKQor
CisjZGVmaW5lIEYyRlNfSU5MSU5FX1hBVFRSX0FERFJTICAgNTAgICAgLyogMjAwIGJ5dGVz
IGZvciBpbmxpbmUgeGF0dHJzICovCisjZGVmaW5lIERFRl9BRERSU19QRVJfSU5PREUgICAg
ICAgOTIzICAgLyogQWRkcmVzcyBQb2ludGVycyBpbiBhbiBJbm9kZSAqLworCisjZGVmaW5l
IEFERFJTX1BFUl9CTE9DSyAgICAgICAgICAgMTAxOCAgLyogQWRkcmVzcyBQb2ludGVycyBp
biBhIERpcmVjdCBCbG9jayAqLworI2RlZmluZSBOSURTX1BFUl9CTE9DSyAgICAgICAgICAg
IDEwMTggIC8qIE5vZGUgSURzIGluIGFuIEluZGlyZWN0IEJsb2NrICovCisjZGVmaW5lIE5P
REVfRElSMV9CTE9DSyAgICAgICAgICAgKERFRl9BRERSU19QRVJfSU5PREUgKyAxKQorI2Rl
ZmluZSBOT0RFX0RJUjJfQkxPQ0sgICAgICAgICAgIChERUZfQUREUlNfUEVSX0lOT0RFICsg
MikKKyNkZWZpbmUgTk9ERV9JTkQxX0JMT0NLICAgICAgICAgICAoREVGX0FERFJTX1BFUl9J
Tk9ERSArIDMpCisjZGVmaW5lIE5PREVfSU5EMl9CTE9DSyAgICAgICAgICAgKERFRl9BRERS
U19QRVJfSU5PREUgKyA0KQorI2RlZmluZSBOT0RFX0RJTkRfQkxPQ0sgICAgICAgICAgIChE
RUZfQUREUlNfUEVSX0lOT0RFICsgNSkKKworI2RlZmluZSBNQVhfSU5MSU5FX0RBVEEgICAg
ICAgICAgICg0ICogKERFRl9BRERSU19QRVJfSU5PREUgLSBcCisgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgRjJGU19JTkxJTkVfWEFUVFJfQUREUlMgLSAxKSkKKyNkZWZp
bmUgTlJfSU5MSU5FX0RFTlRSWSAgICAgICAgICAoTUFYX0lOTElORV9EQVRBICogQklUU19Q
RVJfQllURSAvIFwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAoKFNJWkVf
T0ZfRElSX0VOVFJZICsgRjJGU19TTE9UX0xFTikgKiBcCisgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgQklUU19QRVJfQllURSArIDEpKQorI2RlZmluZSBJTkxJTkVfREVO
VFJZX0JJVE1BUF9TSVpFICgoTlJfSU5MSU5FX0RFTlRSWSArIEJJVFNfUEVSX0JZVEUgLSAx
KSAvIFwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBCSVRTX1BFUl9CWVRF
KQorI2RlZmluZSBJTkxJTkVfUkVTRVJWRURfU0laRSAgICAgIChNQVhfSU5MSU5FX0RBVEEg
LSBcCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgKChTSVpFX09GX0RJUl9F
TlRSWSArIEYyRlNfU0xPVF9MRU4pICogXAorICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIE5SX0lOTElORV9ERU5UUlkgKyBcCisgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgSU5MSU5FX0RFTlRSWV9CSVRNQVBfU0laRSkpCisjZGVmaW5lIENVUlNFR19I
T1RfREFUQSAgICAgICAgICAgMAorCisjZGVmaW5lIENLUFRfRkxBR19TRVQoY2twdCwgZikg
ICAgKGNrcHQpLT5ja3B0X2ZsYWdzICYgXAorICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIGdydWJfY3B1X3RvX2xlMzJfY29tcGlsZV90aW1lIChmKQorCisjZGVmaW5lIEYy
RlNfSU5MSU5FX1hBVFRSICAgICAgICAgMHgwMSAgLyogZmlsZSBpbmxpbmUgeGF0dHIgZmxh
ZyAqLworI2RlZmluZSBGMkZTX0lOTElORV9EQVRBICAgICAgICAgIDB4MDIgIC8qIGZpbGUg
aW5saW5lIGRhdGEgZmxhZyAqLworI2RlZmluZSBGMkZTX0lOTElORV9ERU5UUlkgICAgICAg
IDB4MDQgIC8qIGZpbGUgaW5saW5lIGRlbnRyeSBmbGFnICovCisjZGVmaW5lIEYyRlNfREFU
QV9FWElTVCAgICAgICAgICAgMHgwOCAgLyogZmlsZSBpbmxpbmUgZGF0YSBleGlzdCBmbGFn
ICovCisjZGVmaW5lIEYyRlNfSU5MSU5FX0RPVFMgICAgICAgICAgMHgxMCAgLyogZmlsZSBo
YXZpbmcgaW1wbGljaXQgZG90IGRlbnRyaWVzICovCisKKyNkZWZpbmUgTUFYX1ZPTFVNRV9O
QU1FICAgICAgICAgICA1MTIKKworI2RlZmluZSBDUkNQT0xZX0xFICAgICAgICAgICAgICAg
IDB4ZWRiODgzMjAKKworZW51bSBGSUxFX1RZUEUKK3sKKyAgRjJGU19GVF9VTktOT1dOLAor
ICBGMkZTX0ZUX1JFR19GSUxFICAgICAgICAgICAgICAgID0gMSwKKyAgRjJGU19GVF9ESVIg
ICAgICAgICAgICAgICAgICAgICA9IDIsCisgIEYyRlNfRlRfU1lNTElOSyAgICAgICAgICAg
ICAgICAgPSA3LAorfTsKKworCitzdHJ1Y3QgZ3J1Yl9mMmZzX3N1cGVyYmxvY2sKK3sKKyAg
Z3J1Yl91aW50MzJfdCAgICAgICAgICAgICAgICAgICBtYWdpYzsKKyAgZ3J1Yl91aW50MTZf
dCAgICAgICAgICAgICAgICAgICBkdW1teTFbMl07CisgIGdydWJfdWludDMyX3QgICAgICAg
ICAgICAgICAgICAgbG9nX3NlY3RvcnNpemU7CisgIGdydWJfdWludDMyX3QgICAgICAgICAg
ICAgICAgICAgbG9nX3NlY3RvcnNfcGVyX2Jsb2NrOworICBncnViX3VpbnQzMl90ICAgICAg
ICAgICAgICAgICAgIGxvZ19ibG9ja3NpemU7CisgIGdydWJfdWludDMyX3QgICAgICAgICAg
ICAgICAgICAgbG9nX2Jsb2Nrc19wZXJfc2VnOworICBncnViX3VpbnQzMl90ICAgICAgICAg
ICAgICAgICAgIHNlZ3NfcGVyX3NlYzsKKyAgZ3J1Yl91aW50MzJfdCAgICAgICAgICAgICAg
ICAgICBzZWNzX3Blcl96b25lOworICBncnViX3VpbnQzMl90ICAgICAgICAgICAgICAgICAg
IGNoZWNrc3VtX29mZnNldDsKKyAgZ3J1Yl91aW50OF90ICAgICAgICAgICAgICAgICAgICBk
dW1teTJbNDBdOworICBncnViX3VpbnQzMl90ICAgICAgICAgICAgICAgICAgIGNwX2Jsa2Fk
ZHI7CisgIGdydWJfdWludDMyX3QgICAgICAgICAgICAgICAgICAgc2l0X2Jsa2FkZHI7Cisg
IGdydWJfdWludDMyX3QgICAgICAgICAgICAgICAgICAgbmF0X2Jsa2FkZHI7CisgIGdydWJf
dWludDMyX3QgICAgICAgICAgICAgICAgICAgc3NhX2Jsa2FkZHI7CisgIGdydWJfdWludDMy
X3QgICAgICAgICAgICAgICAgICAgbWFpbl9ibGthZGRyOworICBncnViX3VpbnQzMl90ICAg
ICAgICAgICAgICAgICAgIHJvb3RfaW5vOworICBncnViX3VpbnQzMl90ICAgICAgICAgICAg
ICAgICAgIG5vZGVfaW5vOworICBncnViX3VpbnQzMl90ICAgICAgICAgICAgICAgICAgIG1l
dGFfaW5vOworICBncnViX3VpbnQ4X3QgICAgICAgICAgICAgICAgICAgIHV1aWRbMTZdOwor
ICBncnViX3VpbnQxNl90ICAgICAgICAgICAgICAgICAgIHZvbHVtZV9uYW1lW01BWF9WT0xV
TUVfTkFNRV07CisgIGdydWJfdWludDMyX3QgICAgICAgICAgICAgICAgICAgZXh0ZW5zaW9u
X2NvdW50OworICBncnViX3VpbnQ4X3QgICAgICAgICAgICAgICAgICAgIGV4dGVuc2lvbl9s
aXN0W0YyRlNfTUFYX0VYVEVOU0lPTl1bOF07CisgIGdydWJfdWludDMyX3QgICAgICAgICAg
ICAgICAgICAgY3BfcGF5bG9hZDsKKyAgZ3J1Yl91aW50OF90ICAgICAgICAgICAgICAgICAg
ICB2ZXJzaW9uW1ZFUlNJT05fTEVOXTsKKyAgZ3J1Yl91aW50OF90ICAgICAgICAgICAgICAg
ICAgICBpbml0X3ZlcnNpb25bVkVSU0lPTl9MRU5dOworfSBHUlVCX1BBQ0tFRDsKKworc3Ry
dWN0IGdydWJfZjJmc19jaGVja3BvaW50Cit7CisgIGdydWJfdWludDY0X3QgICAgICAgICAg
ICAgICAgICAgY2hlY2twb2ludF92ZXI7CisgIGdydWJfdWludDY0X3QgICAgICAgICAgICAg
ICAgICAgdXNlcl9ibG9ja19jb3VudDsKKyAgZ3J1Yl91aW50NjRfdCAgICAgICAgICAgICAg
ICAgICB2YWxpZF9ibG9ja19jb3VudDsKKyAgZ3J1Yl91aW50MzJfdCAgICAgICAgICAgICAg
ICAgICByc3ZkX3NlZ21lbnRfY291bnQ7CisgIGdydWJfdWludDMyX3QgICAgICAgICAgICAg
ICAgICAgb3ZlcnByb3Zfc2VnbWVudF9jb3VudDsKKyAgZ3J1Yl91aW50MzJfdCAgICAgICAg
ICAgICAgICAgICBmcmVlX3NlZ21lbnRfY291bnQ7CisgIGdydWJfdWludDMyX3QgICAgICAg
ICAgICAgICAgICAgY3VyX25vZGVfc2Vnbm9bTUFYX0FDVElWRV9OT0RFX0xPR1NdOworICBn
cnViX3VpbnQxNl90ICAgICAgICAgICAgICAgICAgIGN1cl9ub2RlX2Jsa29mZltNQVhfQUNU
SVZFX05PREVfTE9HU107CisgIGdydWJfdWludDMyX3QgICAgICAgICAgICAgICAgICAgY3Vy
X2RhdGFfc2Vnbm9bTUFYX0FDVElWRV9EQVRBX0xPR1NdOworICBncnViX3VpbnQxNl90ICAg
ICAgICAgICAgICAgICAgIGN1cl9kYXRhX2Jsa29mZltNQVhfQUNUSVZFX0RBVEFfTE9HU107
CisgIGdydWJfdWludDMyX3QgICAgICAgICAgICAgICAgICAgY2twdF9mbGFnczsKKyAgZ3J1
Yl91aW50MzJfdCAgICAgICAgICAgICAgICAgICBjcF9wYWNrX3RvdGFsX2Jsb2NrX2NvdW50
OworICBncnViX3VpbnQzMl90ICAgICAgICAgICAgICAgICAgIGNwX3BhY2tfc3RhcnRfc3Vt
OworICBncnViX3VpbnQzMl90ICAgICAgICAgICAgICAgICAgIHZhbGlkX25vZGVfY291bnQ7
CisgIGdydWJfdWludDMyX3QgICAgICAgICAgICAgICAgICAgdmFsaWRfaW5vZGVfY291bnQ7
CisgIGdydWJfdWludDMyX3QgICAgICAgICAgICAgICAgICAgbmV4dF9mcmVlX25pZDsKKyAg
Z3J1Yl91aW50MzJfdCAgICAgICAgICAgICAgICAgICBzaXRfdmVyX2JpdG1hcF9ieXRlc2l6
ZTsKKyAgZ3J1Yl91aW50MzJfdCAgICAgICAgICAgICAgICAgICBuYXRfdmVyX2JpdG1hcF9i
eXRlc2l6ZTsKKyAgZ3J1Yl91aW50MzJfdCAgICAgICAgICAgICAgICAgICBjaGVja3N1bV9v
ZmZzZXQ7CisgIGdydWJfdWludDY0X3QgICAgICAgICAgICAgICAgICAgZWxhcHNlZF90aW1l
OworICBncnViX3VpbnQ4X3QgICAgICAgICAgICAgICAgICAgIGFsbG9jX3R5cGVbTUFYX0FD
VElWRV9MT0dTXTsKKyAgZ3J1Yl91aW50OF90ICAgICAgICAgICAgICAgICAgICBzaXRfbmF0
X3ZlcnNpb25fYml0bWFwWzM5MDBdOworICBncnViX3VpbnQzMl90ICAgICAgICAgICAgICAg
ICAgIGNoZWNrc3VtOworfSBHUlVCX1BBQ0tFRDsKKworc3RydWN0IGdydWJfZjJmc19uYXRf
ZW50cnkgeworICBncnViX3VpbnQ4X3QgICAgICAgICAgICAgICAgICAgIHZlcnNpb247Cisg
IGdydWJfdWludDMyX3QgICAgICAgICAgICAgICAgICAgaW5vOworICBncnViX3VpbnQzMl90
ICAgICAgICAgICAgICAgICAgIGJsb2NrX2FkZHI7Cit9IEdSVUJfUEFDS0VEOworCitzdHJ1
Y3QgZ3J1Yl9mMmZzX25hdF9qZW50Cit7CisgIGdydWJfdWludDMyX3QgICAgICAgICAgICAg
ICAgICAgbmlkOworICBzdHJ1Y3QgZ3J1Yl9mMmZzX25hdF9lbnRyeSAgICAgIG5lOworfSBH
UlVCX1BBQ0tFRDsKKworc3RydWN0IGdydWJfZjJmc19uYXRfam91cm5hbCB7CisgIGdydWJf
dWludDE2X3QgICAgICAgICAgICAgICAgICAgbl9uYXRzOworICBzdHJ1Y3QgZ3J1Yl9mMmZz
X25hdF9qZW50ICAgICAgIGVudHJpZXNbTkFUX0pPVVJOQUxfRU5UUklFU107CisgIGdydWJf
dWludDhfdCAgICAgICAgICAgICAgICAgICAgcmVzZXJ2ZWRbTkFUX0pPVVJOQUxfUkVTRVJW
RURdOworfSBHUlVCX1BBQ0tFRDsKKworc3RydWN0IGdydWJfZjJmc19uYXRfYmxvY2sgewor
ICBzdHJ1Y3QgZ3J1Yl9mMmZzX25hdF9lbnRyeSAgICAgIG5lW05BVF9FTlRSWV9QRVJfQkxP
Q0tdOworfSBHUlVCX1BBQ0tFRDsKKworc3RydWN0IGdydWJfZjJmc19kaXJfZW50cnkKK3sK
KyAgZ3J1Yl91aW50MzJfdCAgICAgICAgICAgICAgICAgICBoYXNoX2NvZGU7CisgIGdydWJf
dWludDMyX3QgICAgICAgICAgICAgICAgICAgaW5vOworICBncnViX3VpbnQxNl90ICAgICAg
ICAgICAgICAgICAgIG5hbWVfbGVuOworICBncnViX3VpbnQ4X3QgICAgICAgICAgICAgICAg
ICAgIGZpbGVfdHlwZTsKK30gR1JVQl9QQUNLRUQ7CisKK3N0cnVjdCBncnViX2YyZnNfaW5s
aW5lX2RlbnRyeQoreworICBncnViX3VpbnQ4X3QgICAgICAgICAgICAgICAgICAgIGRlbnRy
eV9iaXRtYXBbSU5MSU5FX0RFTlRSWV9CSVRNQVBfU0laRV07CisgIGdydWJfdWludDhfdCAg
ICAgICAgICAgICAgICAgICAgcmVzZXJ2ZWRbSU5MSU5FX1JFU0VSVkVEX1NJWkVdOworICBz
dHJ1Y3QgZ3J1Yl9mMmZzX2Rpcl9lbnRyeSAgICAgIGRlbnRyeVtOUl9JTkxJTkVfREVOVFJZ
XTsKKyAgZ3J1Yl91aW50OF90ICAgICAgICAgICAgICAgICAgICBmaWxlbmFtZVtOUl9JTkxJ
TkVfREVOVFJZXVtGMkZTX1NMT1RfTEVOXTsKK30gR1JVQl9QQUNLRUQ7CisKK3N0cnVjdCBn
cnViX2YyZnNfZGVudHJ5X2Jsb2NrIHsKKyAgZ3J1Yl91aW50OF90ICAgICAgICAgICAgICAg
ICAgICBkZW50cnlfYml0bWFwW1NJWkVfT0ZfREVOVFJZX0JJVE1BUF07CisgIGdydWJfdWlu
dDhfdCAgICAgICAgICAgICAgICAgICAgcmVzZXJ2ZWRbU0laRV9PRl9SRVNFUlZFRF07Cisg
IHN0cnVjdCBncnViX2YyZnNfZGlyX2VudHJ5ICAgICAgZGVudHJ5W05SX0RFTlRSWV9JTl9C
TE9DS107CisgIGdydWJfdWludDhfdCAgICAgICAgICAgICAgICAgICAgZmlsZW5hbWVbTlJf
REVOVFJZX0lOX0JMT0NLXVtGMkZTX1NMT1RfTEVOXTsKK30gR1JVQl9QQUNLRUQ7CisKK3N0
cnVjdCBncnViX2YyZnNfaW5vZGUKK3sKKyAgZ3J1Yl91aW50MTZfdCAgICAgICAgICAgICAg
ICAgICBpX21vZGU7CisgIGdydWJfdWludDhfdCAgICAgICAgICAgICAgICAgICAgaV9hZHZp
c2U7CisgIGdydWJfdWludDhfdCAgICAgICAgICAgICAgICAgICAgaV9pbmxpbmU7CisgIGdy
dWJfdWludDMyX3QgICAgICAgICAgICAgICAgICAgaV91aWQ7CisgIGdydWJfdWludDMyX3Qg
ICAgICAgICAgICAgICAgICAgaV9naWQ7CisgIGdydWJfdWludDMyX3QgICAgICAgICAgICAg
ICAgICAgaV9saW5rczsKKyAgZ3J1Yl91aW50NjRfdCAgICAgICAgICAgICAgICAgICBpX3Np
emU7CisgIGdydWJfdWludDY0X3QgICAgICAgICAgICAgICAgICAgaV9ibG9ja3M7CisgIGdy
dWJfdWludDY0X3QgICAgICAgICAgICAgICAgICAgaV9hdGltZTsKKyAgZ3J1Yl91aW50NjRf
dCAgICAgICAgICAgICAgICAgICBpX2N0aW1lOworICBncnViX3VpbnQ2NF90ICAgICAgICAg
ICAgICAgICAgIGlfbXRpbWU7CisgIGdydWJfdWludDMyX3QgICAgICAgICAgICAgICAgICAg
aV9hdGltZV9uc2VjOworICBncnViX3VpbnQzMl90ICAgICAgICAgICAgICAgICAgIGlfY3Rp
bWVfbnNlYzsKKyAgZ3J1Yl91aW50MzJfdCAgICAgICAgICAgICAgICAgICBpX210aW1lX25z
ZWM7CisgIGdydWJfdWludDMyX3QgICAgICAgICAgICAgICAgICAgaV9nZW5lcmF0aW9uOwor
ICBncnViX3VpbnQzMl90ICAgICAgICAgICAgICAgICAgIGlfY3VycmVudF9kZXB0aDsKKyAg
Z3J1Yl91aW50MzJfdCAgICAgICAgICAgICAgICAgICBpX3hhdHRyX25pZDsKKyAgZ3J1Yl91
aW50MzJfdCAgICAgICAgICAgICAgICAgICBpX2ZsYWdzOworICBncnViX3VpbnQzMl90ICAg
ICAgICAgICAgICAgICAgIGlfcGlubzsKKyAgZ3J1Yl91aW50MzJfdCAgICAgICAgICAgICAg
ICAgICBpX25hbWVsZW47CisgIGdydWJfdWludDhfdCAgICAgICAgICAgICAgICAgICAgaV9u
YW1lW0YyRlNfTkFNRV9MRU5dOworICBncnViX3VpbnQ4X3QgICAgICAgICAgICAgICAgICAg
IGlfZGlyX2xldmVsOworICBncnViX3VpbnQ4X3QgICAgICAgICAgICAgICAgICAgIGlfZXh0
WzEyXTsKKyAgZ3J1Yl91aW50MzJfdCAgICAgICAgICAgICAgICAgICBpX2FkZHJbREVGX0FE
RFJTX1BFUl9JTk9ERV07CisgIGdydWJfdWludDMyX3QgICAgICAgICAgICAgICAgICAgaV9u
aWRbNV07Cit9IEdSVUJfUEFDS0VEOworCitzdHJ1Y3QgZ3J1Yl9kaXJlY3Rfbm9kZSB7Cisg
IGdydWJfdWludDMyX3QgICAgICAgICAgICAgICAgICAgYWRkcltBRERSU19QRVJfQkxPQ0td
OworfSBHUlVCX1BBQ0tFRDsKKworc3RydWN0IGdydWJfaW5kaXJlY3Rfbm9kZSB7CisgIGdy
dWJfdWludDMyX3QgICAgICAgICAgICAgICAgICAgbmlkW05JRFNfUEVSX0JMT0NLXTsKK30g
R1JVQl9QQUNLRUQ7CisKK3N0cnVjdCBncnViX2YyZnNfbm9kZQoreworICB1bmlvbgorICB7
CisgICAgc3RydWN0IGdydWJfZjJmc19pbm9kZSAgICAgICAgaTsKKyAgICBzdHJ1Y3QgZ3J1
Yl9kaXJlY3Rfbm9kZSAgICAgICBkbjsKKyAgICBzdHJ1Y3QgZ3J1Yl9pbmRpcmVjdF9ub2Rl
ICAgICBpbjsKKyAgICAvKiBTaG91bGQgb2NjdXB5IEYyRlNfQkxLU0laRSB0b3RhbGx5ICov
CisgICAgY2hhciAgICAgICAgICAgICAgICAgICAgICAgICAgYnVmW0YyRlNfQkxLU0laRSAt
IDQwXTsKKyAgfTsKKyAgZ3J1Yl91aW50OF90ICAgICAgICAgICAgICAgICAgICBkdW1teVs0
MF07Cit9IEdSVUJfUEFDS0VEOworCitzdHJ1Y3QgZ3J1Yl9mc2hlbHBfbm9kZQoreworICBz
dHJ1Y3QgZ3J1Yl9mMmZzX2RhdGEgICAgICAgICAgICpkYXRhOworICBzdHJ1Y3QgZ3J1Yl9m
MmZzX25vZGUgICAgICAgICAgIGlub2RlOworICBncnViX3VpbnQzMl90ICAgICAgICAgICAg
ICAgICAgIGlubzsKKyAgaW50IGlub2RlX3JlYWQ7Cit9OworCitzdHJ1Y3QgZ3J1Yl9mMmZz
X2RhdGEKK3sKKyAgc3RydWN0IGdydWJfZjJmc19zdXBlcmJsb2NrICAgICBzYmxvY2s7Cisg
IHN0cnVjdCBncnViX2YyZnNfY2hlY2twb2ludCAgICAgY2twdDsKKworICBncnViX3VpbnQz
Ml90ICAgICAgICAgICAgICAgICAgIHJvb3RfaW5vOworICBncnViX3VpbnQzMl90ICAgICAg
ICAgICAgICAgICAgIGJsb2Nrc19wZXJfc2VnOworICBncnViX3VpbnQzMl90ICAgICAgICAg
ICAgICAgICAgIGNwX2Jsa2FkZHI7CisgIGdydWJfdWludDMyX3QgICAgICAgICAgICAgICAg
ICAgbmF0X2Jsa2FkZHI7CisKKyAgc3RydWN0IGdydWJfZjJmc19uYXRfam91cm5hbCBuYXRf
ajsKKyAgY2hhciAgICAgICAgICAgICAgICAgICAgICAgICAgICAqbmF0X2JpdG1hcDsKKwor
ICBncnViX2Rpc2tfdCAgICAgICAgICAgICAgICAgICAgIGRpc2s7CisgIHN0cnVjdCBncnVi
X2YyZnNfbm9kZSAgICAgICAgICAgKmlub2RlOworICBzdHJ1Y3QgZ3J1Yl9mc2hlbHBfbm9k
ZSAgICAgICAgIGRpcm9wZW47Cit9OworCitzdHJ1Y3QgZ3J1Yl9mMmZzX2Rpcl9pdGVyX2N0
eAoreworICBzdHJ1Y3QgZ3J1Yl9mMmZzX2RhdGEgICAgICAgICAgICpkYXRhOworICBncnVi
X2ZzaGVscF9pdGVyYXRlX2Rpcl9ob29rX3QgIGhvb2s7CisgIHZvaWQgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgKmhvb2tfZGF0YTsKKyAgZ3J1Yl91aW50OF90ICAgICAgICAgICAg
ICAgICAgICAqYml0bWFwOworICBncnViX3VpbnQ4X3QgICAgICAgICAgICAgICAgICAgICgq
ZmlsZW5hbWUpW0YyRlNfU0xPVF9MRU5dOworICBzdHJ1Y3QgZ3J1Yl9mMmZzX2Rpcl9lbnRy
eSAgICAgICpkZW50cnk7CisgIGludCAgICAgICAgICAgICAgICAgICAgICAgICAgICAgbWF4
OworfTsKKworc3RydWN0IGdydWJfZjJmc19kaXJfY3R4Cit7CisgIGdydWJfZnNfZGlyX2hv
b2tfdCAgICAgICAgICAgICAgaG9vazsKKyAgdm9pZCAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAqaG9va19kYXRhOworICBzdHJ1Y3QgZ3J1Yl9mMmZzX2RhdGEgICAgICAgICAgICpk
YXRhOworfTsKKworc3RhdGljIGdydWJfZGxfdCBteV9tb2Q7CisKK3N0YXRpYyBpbnQKK2dy
dWJfZjJmc190ZXN0X2JpdF9sZSAoaW50IG5yLCBjb25zdCBncnViX3VpbnQ4X3QgKmFkZHIp
Cit7CisgIHJldHVybiBhZGRyW25yID4+IDNdICYgKDEgPDwgKG5yICYgNykpOworfQorCitz
dGF0aWMgY2hhciAqCitfX2lubGluZV9hZGRyIChzdHJ1Y3QgZ3J1Yl9mMmZzX2lub2RlICpp
bm9kZSkKK3sKKyAgcmV0dXJuIChjaGFyICopJmlub2RlLT5pX2FkZHJbMV07Cit9CisKK3N0
YXRpYyBncnViX3VpbnQ2NF90CitncnViX2YyZnNfZmlsZV9zaXplIChzdHJ1Y3QgZ3J1Yl9m
MmZzX2lub2RlICppbm9kZSkKK3sKKyAgcmV0dXJuIGdydWJfbGVfdG9fY3B1NjQgKGlub2Rl
LT5pX3NpemUpOworfQorCitzdGF0aWMgZ3J1Yl91aW50MzJfdAorX19zdGFydF9jcF9hZGRy
IChzdHJ1Y3QgZ3J1Yl9mMmZzX2RhdGEgKmRhdGEpCit7CisgIHN0cnVjdCBncnViX2YyZnNf
Y2hlY2twb2ludCAqY2twdCA9ICZkYXRhLT5ja3B0OworICBncnViX3VpbnQzMl90IHN0YXJ0
X2FkZHIgPSBkYXRhLT5jcF9ibGthZGRyOworCisgIGlmICghKGNrcHQtPmNoZWNrcG9pbnRf
dmVyICYgZ3J1Yl9jcHVfdG9fbGU2NF9jb21waWxlX3RpbWUoMSkpKQorICAgIHJldHVybiBz
dGFydF9hZGRyICsgZGF0YS0+YmxvY2tzX3Blcl9zZWc7CisgIHJldHVybiBzdGFydF9hZGRy
OworfQorCitzdGF0aWMgZ3J1Yl91aW50MzJfdAorX19zdGFydF9zdW1fYmxvY2sgKHN0cnVj
dCBncnViX2YyZnNfZGF0YSAqZGF0YSkKK3sKKyAgc3RydWN0IGdydWJfZjJmc19jaGVja3Bv
aW50ICpja3B0ID0gJmRhdGEtPmNrcHQ7CisKKyAgcmV0dXJuIF9fc3RhcnRfY3BfYWRkciAo
ZGF0YSkgKyBncnViX2xlX3RvX2NwdTMyIChja3B0LT5jcF9wYWNrX3N0YXJ0X3N1bSk7Cit9
CisKK3N0YXRpYyBncnViX3VpbnQzMl90CitfX3N1bV9ibGtfYWRkciAoc3RydWN0IGdydWJf
ZjJmc19kYXRhICpkYXRhLCBpbnQgYmFzZSwgaW50IHR5cGUpCit7CisgIHN0cnVjdCBncnVi
X2YyZnNfY2hlY2twb2ludCAqY2twdCA9ICZkYXRhLT5ja3B0OworCisgIHJldHVybiBfX3N0
YXJ0X2NwX2FkZHIgKGRhdGEpICsKKyAgICAgICAgICAgZ3J1Yl9sZV90b19jcHUzMiAoY2tw
dC0+Y3BfcGFja190b3RhbF9ibG9ja19jb3VudCkgLQorICAgICAgICAgICAoYmFzZSArIDEp
ICsgdHlwZTsKK30KKworc3RhdGljIHZvaWQgKgorX19uYXRfYml0bWFwX3B0ciAoc3RydWN0
IGdydWJfZjJmc19kYXRhICpkYXRhKQoreworICBzdHJ1Y3QgZ3J1Yl9mMmZzX2NoZWNrcG9p
bnQgKmNrcHQgPSAmZGF0YS0+Y2twdDsKKyAgZ3J1Yl91aW50MzJfdCBvZmZzZXQ7CisKKyAg
aWYgKGdydWJfbGVfdG9fY3B1MzIgKGRhdGEtPnNibG9jay5jcF9wYXlsb2FkKSA+IDApCisg
ICAgcmV0dXJuIGNrcHQtPnNpdF9uYXRfdmVyc2lvbl9iaXRtYXA7CisKKyAgb2Zmc2V0ID0g
Z3J1Yl9sZV90b19jcHUzMiAoY2twdC0+c2l0X3Zlcl9iaXRtYXBfYnl0ZXNpemUpOworICBy
ZXR1cm4gY2twdC0+c2l0X25hdF92ZXJzaW9uX2JpdG1hcCArIG9mZnNldDsKK30KKworc3Rh
dGljIGdydWJfdWludDMyX3QKK19fZ2V0X25vZGVfaWQgKHN0cnVjdCBncnViX2YyZnNfbm9k
ZSAqcm4sIGludCBvZmYsIGludCBpbm9kZV9ibG9jaykKK3sKKyAgaWYgKGlub2RlX2Jsb2Nr
KQorICAgIHJldHVybiBncnViX2xlX3RvX2NwdTMyIChybi0+aS5pX25pZFtvZmYgLSBOT0RF
X0RJUjFfQkxPQ0tdKTsKKyAgcmV0dXJuIGdydWJfbGVfdG9fY3B1MzIgKHJuLT5pbi5uaWRb
b2ZmXSk7Cit9CisKK3N0YXRpYyBncnViX2Vycl90CitncnViX2YyZnNfYmxvY2tfcmVhZCAo
c3RydWN0IGdydWJfZjJmc19kYXRhICpkYXRhLCBncnViX3VpbnQzMl90IGJsa2FkZHIsCisg
ICAgICAgICAgICAgICAgICAgICAgdm9pZCAqYnVmKQoreworICByZXR1cm4gZ3J1Yl9kaXNr
X3JlYWQgKGRhdGEtPmRpc2ssCisgICAgICAgICAgICAgICAgICAgICAgICAgKChncnViX2Rp
c2tfYWRkcl90KWJsa2FkZHIpIDw8IEYyRlNfQkxLX1NFQ19CSVRTLAorICAgICAgICAgICAg
ICAgICAgICAgICAgIDAsIEYyRlNfQkxLU0laRSwgYnVmKTsKK30KKworLyoKKyAqIENSQzMy
CisgKi8KK3N0YXRpYyBncnViX3VpbnQzMl90CitncnViX2YyZnNfY2FsX2NyYzMyIChjb25z
dCB2b2lkICpidWYsIGNvbnN0IGdydWJfdWludDMyX3QgbGVuKQoreworICBncnViX3VpbnQz
Ml90IGNyYyA9IEYyRlNfU1VQRVJfTUFHSUM7CisgIHVuc2lnbmVkIGNoYXIgKnAgPSAodW5z
aWduZWQgY2hhciAqKWJ1ZjsKKyAgZ3J1Yl91aW50MzJfdCB0bXAgPSBsZW47CisgIGludCBp
OworCisgIHdoaWxlICh0bXAtLSkKKyAgICB7CisgICAgICBjcmMgXj0gKnArKzsKKyAgICAg
IGZvciAoaSA9IDA7IGkgPCA4OyBpKyspCisgICAgICAgIGNyYyA9IChjcmMgPj4gMSkgXiAo
KGNyYyAmIDEpID8gQ1JDUE9MWV9MRSA6IDApOworICAgIH0KKyAgcmV0dXJuIGNyYzsKK30K
Kworc3RhdGljIGludAorZ3J1Yl9mMmZzX2NyY192YWxpZCAoZ3J1Yl91aW50MzJfdCBibGtf
Y3JjLCB2b2lkICpidWYsIGNvbnN0IGdydWJfdWludDMyX3QgbGVuKQoreworICBncnViX3Vp
bnQzMl90IGNhbF9jcmMgPSAwOworCisgIGNhbF9jcmMgPSBncnViX2YyZnNfY2FsX2NyYzMy
IChidWYsIGxlbik7CisKKyAgcmV0dXJuIChjYWxfY3JjID09IGJsa19jcmMpID8gMSA6IDA7
Cit9CisKK3N0YXRpYyBpbnQKK2dydWJfZjJmc190ZXN0X2JpdCAoZ3J1Yl91aW50MzJfdCBu
ciwgY29uc3QgY2hhciAqcCkKK3sKKyAgaW50IG1hc2s7CisKKyAgcCArPSAobnIgPj4gMyk7
CisgIG1hc2sgPSAxIDw8ICg3IC0gKG5yICYgMHgwNykpOworICByZXR1cm4gbWFzayAmICpw
OworfQorCitzdGF0aWMgaW50CitncnViX2YyZnNfc2FuaXR5X2NoZWNrX3NiIChzdHJ1Y3Qg
Z3J1Yl9mMmZzX3N1cGVyYmxvY2sgKnNiKQoreworICBncnViX3VpbnQzMl90IGxvZ19zZWN0
b3JzaXplLCBsb2dfc2VjdG9yc19wZXJfYmxvY2s7CisKKyAgaWYgKHNiLT5tYWdpYyAhPSBn
cnViX2NwdV90b19sZTMyX2NvbXBpbGVfdGltZSAoRjJGU19TVVBFUl9NQUdJQykpCisgICAg
cmV0dXJuIC0xOworCisgIGlmIChzYi0+bG9nX2Jsb2Nrc2l6ZSAhPSBncnViX2NwdV90b19s
ZTMyX2NvbXBpbGVfdGltZSAoRjJGU19CTEtfQklUUykpCisgICAgcmV0dXJuIC0xOworCisg
IGxvZ19zZWN0b3JzaXplID0gZ3J1Yl9sZV90b19jcHUzMiAoc2ItPmxvZ19zZWN0b3JzaXpl
KTsKKyAgbG9nX3NlY3RvcnNfcGVyX2Jsb2NrID0gZ3J1Yl9sZV90b19jcHUzMiAoc2ItPmxv
Z19zZWN0b3JzX3Blcl9ibG9jayk7CisKKyAgaWYgKGxvZ19zZWN0b3JzaXplID4gRjJGU19C
TEtfQklUUykKKyAgICByZXR1cm4gLTE7CisKKyAgaWYgKGxvZ19zZWN0b3JzaXplIDwgRjJG
U19NSU5fTE9HX1NFQ1RPUl9TSVpFKQorICAgIHJldHVybiAtMTsKKworICBpZiAobG9nX3Nl
Y3RvcnNfcGVyX2Jsb2NrICsgbG9nX3NlY3RvcnNpemUgIT0gRjJGU19CTEtfQklUUykKKyAg
ICByZXR1cm4gLTE7CisKKyAgcmV0dXJuIDA7Cit9CisKK3N0YXRpYyBpbnQKK2dydWJfZjJm
c19yZWFkX3NiIChzdHJ1Y3QgZ3J1Yl9mMmZzX2RhdGEgKmRhdGEsIGdydWJfZGlza19hZGRy
X3Qgb2Zmc2V0KQoreworICBncnViX2Rpc2tfdCBkaXNrID0gZGF0YS0+ZGlzazsKKyAgZ3J1
Yl9lcnJfdCBlcnI7CisKKyAgLyogUmVhZCBmaXJzdCBzdXBlciBibG9jay4gKi8KKyAgZXJy
ID0gZ3J1Yl9kaXNrX3JlYWQgKGRpc2ssIG9mZnNldCwgMCwgc2l6ZW9mIChkYXRhLT5zYmxv
Y2spLCAmZGF0YS0+c2Jsb2NrKTsKKyAgaWYgKGVycikKKyAgICByZXR1cm4gLTE7CisKKyAg
cmV0dXJuIGdydWJfZjJmc19zYW5pdHlfY2hlY2tfc2IgKCZkYXRhLT5zYmxvY2spOworfQor
CitzdGF0aWMgdm9pZCAqCit2YWxpZGF0ZV9jaGVja3BvaW50IChzdHJ1Y3QgZ3J1Yl9mMmZz
X2RhdGEgKmRhdGEsIGdydWJfdWludDMyX3QgY3BfYWRkciwKKyAgICAgICAgICAgICAgICAg
ICAgIGdydWJfdWludDY0X3QgKnZlcnNpb24pCit7CisgIGdydWJfdWludDMyX3QgKmNwX3Bh
Z2VfMSwgKmNwX3BhZ2VfMjsKKyAgc3RydWN0IGdydWJfZjJmc19jaGVja3BvaW50ICpjcF9i
bG9jazsKKyAgZ3J1Yl91aW50NjRfdCBjdXJfdmVyc2lvbiA9IDAsIHByZV92ZXJzaW9uID0g
MDsKKyAgZ3J1Yl91aW50MzJfdCBjcmMgPSAwOworICBncnViX3VpbnQzMl90IGNyY19vZmZz
ZXQ7CisgIGdydWJfZXJyX3QgZXJyOworCisgIC8qIFJlYWQgdGhlIDFzdCBjcCBibG9jayBp
biB0aGlzIENQIHBhY2sgKi8KKyAgY3BfcGFnZV8xID0gZ3J1Yl9tYWxsb2MgKEYyRlNfQkxL
U0laRSk7CisgIGlmICghY3BfcGFnZV8xKQorICAgIHJldHVybiBOVUxMOworCisgIGVyciA9
IGdydWJfZjJmc19ibG9ja19yZWFkIChkYXRhLCBjcF9hZGRyLCBjcF9wYWdlXzEpOworICBp
ZiAoZXJyKQorICAgIGdvdG8gaW52YWxpZF9jcDE7CisKKyAgY3BfYmxvY2sgPSAoc3RydWN0
IGdydWJfZjJmc19jaGVja3BvaW50ICopY3BfcGFnZV8xOworICBjcmNfb2Zmc2V0ID0gZ3J1
Yl9sZV90b19jcHUzMiAoY3BfYmxvY2stPmNoZWNrc3VtX29mZnNldCk7CisgIGlmIChjcmNf
b2Zmc2V0ICE9IENIRUNLU1VNX09GRlNFVCkKKyAgICBnb3RvIGludmFsaWRfY3AxOworCisg
IGNyYyA9IGdydWJfbGVfdG9fY3B1MzIgKCooY3BfcGFnZV8xICsgVTMyX0NIRUNLU1VNX09G
RlNFVCkpOworICBpZiAoIWdydWJfZjJmc19jcmNfdmFsaWQgKGNyYywgY3BfYmxvY2ssIGNy
Y19vZmZzZXQpKQorICAgIGdvdG8gaW52YWxpZF9jcDE7CisKKyAgcHJlX3ZlcnNpb24gPSBn
cnViX2xlX3RvX2NwdTY0IChjcF9ibG9jay0+Y2hlY2twb2ludF92ZXIpOworCisgIC8qIFJl
YWQgdGhlIDJuZCBjcCBibG9jayBpbiB0aGlzIENQIHBhY2sgKi8KKyAgY3BfcGFnZV8yID0g
Z3J1Yl9tYWxsb2MgKEYyRlNfQkxLU0laRSk7CisgIGlmICghY3BfcGFnZV8yKQorICAgIGdv
dG8gaW52YWxpZF9jcDE7CisKKyAgY3BfYWRkciArPSBncnViX2xlX3RvX2NwdTMyIChjcF9i
bG9jay0+Y3BfcGFja190b3RhbF9ibG9ja19jb3VudCkgLSAxOworCisgIGVyciA9IGdydWJf
ZjJmc19ibG9ja19yZWFkIChkYXRhLCBjcF9hZGRyLCBjcF9wYWdlXzIpOworICBpZiAoZXJy
KQorICAgIGdvdG8gaW52YWxpZF9jcDI7CisKKyAgY3BfYmxvY2sgPSAoc3RydWN0IGdydWJf
ZjJmc19jaGVja3BvaW50ICopY3BfcGFnZV8yOworICBjcmNfb2Zmc2V0ID0gZ3J1Yl9sZV90
b19jcHUzMiAoY3BfYmxvY2stPmNoZWNrc3VtX29mZnNldCk7CisgIGlmIChjcmNfb2Zmc2V0
ICE9IENIRUNLU1VNX09GRlNFVCkKKyAgICBnb3RvIGludmFsaWRfY3AyOworCisgIGNyYyA9
IGdydWJfbGVfdG9fY3B1MzIgKCooY3BfcGFnZV8yICsgVTMyX0NIRUNLU1VNX09GRlNFVCkp
OworICBpZiAoIWdydWJfZjJmc19jcmNfdmFsaWQgKGNyYywgY3BfYmxvY2ssIGNyY19vZmZz
ZXQpKQorICAgIGdvdG8gaW52YWxpZF9jcDI7CisKKyAgY3VyX3ZlcnNpb24gPSBncnViX2xl
X3RvX2NwdTY0IChjcF9ibG9jay0+Y2hlY2twb2ludF92ZXIpOworICBpZiAoY3VyX3ZlcnNp
b24gPT0gcHJlX3ZlcnNpb24pCisgICAgeworICAgICAgKnZlcnNpb24gPSBjdXJfdmVyc2lv
bjsKKyAgICAgIGdydWJfZnJlZSAoY3BfcGFnZV8yKTsKKyAgICAgIHJldHVybiBjcF9wYWdl
XzE7CisgICAgfQorCisgaW52YWxpZF9jcDI6CisgIGdydWJfZnJlZSAoY3BfcGFnZV8yKTsK
KworIGludmFsaWRfY3AxOgorICBncnViX2ZyZWUgKGNwX3BhZ2VfMSk7CisgIHJldHVybiBO
VUxMOworfQorCitzdGF0aWMgZ3J1Yl9lcnJfdAorZ3J1Yl9mMmZzX3JlYWRfY3AgKHN0cnVj
dCBncnViX2YyZnNfZGF0YSAqZGF0YSkKK3sKKyAgdm9pZCAqY3AxLCAqY3AyLCAqY3VyX3Bh
Z2U7CisgIGdydWJfdWludDY0X3QgY3AxX3ZlcnNpb24gPSAwLCBjcDJfdmVyc2lvbiA9IDA7
CisgIGdydWJfdWludDY0X3QgY3Bfc3RhcnRfYmxrX25vOworCisgIC8qCisgICAqIEZpbmRp
bmcgb3V0IHZhbGlkIGNwIGJsb2NrIGludm9sdmVzIHJlYWQgYm90aAorICAgKiBzZXRzIChj
cCBwYWNrMSBhbmQgY3AgcGFjayAyKQorICAgKi8KKyAgY3Bfc3RhcnRfYmxrX25vID0gZGF0
YS0+Y3BfYmxrYWRkcjsKKyAgY3AxID0gdmFsaWRhdGVfY2hlY2twb2ludCAoZGF0YSwgY3Bf
c3RhcnRfYmxrX25vLCAmY3AxX3ZlcnNpb24pOworICBpZiAoIWNwMSAmJiBncnViX2Vycm5v
KQorICAgIHJldHVybiBncnViX2Vycm5vOworCisgIC8qIFRoZSBzZWNvbmQgY2hlY2twb2lu
dCBwYWNrIHNob3VsZCBzdGFydCBhdCB0aGUgbmV4dCBzZWdtZW50ICovCisgIGNwX3N0YXJ0
X2Jsa19ubyArPSBkYXRhLT5ibG9ja3NfcGVyX3NlZzsKKyAgY3AyID0gdmFsaWRhdGVfY2hl
Y2twb2ludCAoZGF0YSwgY3Bfc3RhcnRfYmxrX25vLCAmY3AyX3ZlcnNpb24pOworICBpZiAo
IWNwMiAmJiBncnViX2Vycm5vKQorICAgIHsKKyAgICAgIGdydWJfZnJlZSAoY3AxKTsKKyAg
ICAgIHJldHVybiBncnViX2Vycm5vOworICAgIH0KKworICBpZiAoY3AxICYmIGNwMikKKyAg
ICBjdXJfcGFnZSA9IChjcDJfdmVyc2lvbiA+IGNwMV92ZXJzaW9uKSA/IGNwMiA6IGNwMTsK
KyAgZWxzZSBpZiAoY3AxKQorICAgIGN1cl9wYWdlID0gY3AxOworICBlbHNlIGlmIChjcDIp
CisgICAgY3VyX3BhZ2UgPSBjcDI7CisgIGVsc2UKKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAo
R1JVQl9FUlJfQkFEX0ZTLCAibm8gY2hlY2twb2ludHMiKTsKKworICBncnViX21lbWNweSAo
JmRhdGEtPmNrcHQsIGN1cl9wYWdlLCBGMkZTX0JMS1NJWkUpOworCisgIGdydWJfZnJlZSAo
Y3AxKTsKKyAgZ3J1Yl9mcmVlIChjcDIpOworICByZXR1cm4gMDsKK30KKworc3RhdGljIGdy
dWJfZXJyX3QKK2dldF9uYXRfam91cm5hbCAoc3RydWN0IGdydWJfZjJmc19kYXRhICpkYXRh
KQoreworICBncnViX3VpbnQzMl90IGJsb2NrOworICBjaGFyICpidWY7CisgIGdydWJfZXJy
X3QgZXJyOworCisgIGJ1ZiA9IGdydWJfbWFsbG9jIChGMkZTX0JMS1NJWkUpOworICBpZiAo
IWJ1ZikKKyAgICByZXR1cm4gZ3J1Yl9lcnJubzsKKworICBpZiAoQ0tQVF9GTEFHX1NFVCgm
ZGF0YS0+Y2twdCwgQ1BfQ09NUEFDVF9TVU1fRkxBRykpCisgICAgYmxvY2sgPSBfX3N0YXJ0
X3N1bV9ibG9jayAoZGF0YSk7CisgIGVsc2UgaWYgKENLUFRfRkxBR19TRVQgKCZkYXRhLT5j
a3B0LCBDUF9VTU9VTlRfRkxBRykpCisgICAgYmxvY2sgPSBfX3N1bV9ibGtfYWRkciAoZGF0
YSwgTlJfQ1VSU0VHX1RZUEUsIENVUlNFR19IT1RfREFUQSk7CisgIGVsc2UKKyAgICBibG9j
ayA9IF9fc3VtX2Jsa19hZGRyIChkYXRhLCBOUl9DVVJTRUdfREFUQV9UWVBFLCBDVVJTRUdf
SE9UX0RBVEEpOworCisgIGVyciA9IGdydWJfZjJmc19ibG9ja19yZWFkIChkYXRhLCBibG9j
aywgYnVmKTsKKyAgaWYgKGVycikKKyAgICBnb3RvIGZhaWw7CisKKyAgaWYgKENLUFRfRkxB
R19TRVQgKCZkYXRhLT5ja3B0LCBDUF9DT01QQUNUX1NVTV9GTEFHKSkKKyAgICBncnViX21l
bWNweSAoJmRhdGEtPm5hdF9qLCBidWYsIFNVTV9KT1VSTkFMX1NJWkUpOworICBlbHNlCisg
ICAgZ3J1Yl9tZW1jcHkgKCZkYXRhLT5uYXRfaiwgYnVmICsgU1VNX0VOVFJJRVNfU0laRSwg
U1VNX0pPVVJOQUxfU0laRSk7CisKKyBmYWlsOgorICBncnViX2ZyZWUgKGJ1Zik7CisgIHJl
dHVybiBlcnI7Cit9CisKK3N0YXRpYyBncnViX3VpbnQzMl90CitnZXRfYmxrYWRkcl9mcm9t
X25hdF9qb3VybmFsIChzdHJ1Y3QgZ3J1Yl9mMmZzX2RhdGEgKmRhdGEsIGdydWJfdWludDMy
X3QgbmlkKQoreworICBncnViX3VpbnQxNl90IG4gPSBncnViX2xlX3RvX2NwdTE2IChkYXRh
LT5uYXRfai5uX25hdHMpOworICBncnViX3VpbnQzMl90IGJsa2FkZHIgPSAwOworICBncnVi
X3VpbnQxNl90IGk7CisKKyAgZm9yIChpID0gMDsgaSA8IG47IGkrKykKKyAgICB7CisgICAg
ICBpZiAoZ3J1Yl9sZV90b19jcHUzMiAoZGF0YS0+bmF0X2ouZW50cmllc1tpXS5uaWQpID09
IG5pZCkKKyAgICAgICAgeworICAgICAgICAgIGJsa2FkZHIgPSBncnViX2xlX3RvX2NwdTMy
IChkYXRhLT5uYXRfai5lbnRyaWVzW2ldLm5lLmJsb2NrX2FkZHIpOworICAgICAgICAgIGJy
ZWFrOworICAgICAgICB9CisgICAgfQorICByZXR1cm4gYmxrYWRkcjsKK30KKworc3RhdGlj
IGdydWJfdWludDMyX3QKK2dldF9ub2RlX2Jsa2FkZHIgKHN0cnVjdCBncnViX2YyZnNfZGF0
YSAqZGF0YSwgZ3J1Yl91aW50MzJfdCBuaWQpCit7CisgIHN0cnVjdCBncnViX2YyZnNfbmF0
X2Jsb2NrICpuYXRfYmxvY2s7CisgIGdydWJfdWludDMyX3Qgc2VnX29mZiwgYmxvY2tfb2Zm
LCBlbnRyeV9vZmYsIGJsb2NrX2FkZHI7CisgIGdydWJfdWludDMyX3QgYmxrYWRkcjsKKyAg
Z3J1Yl9lcnJfdCBlcnI7CisKKyAgYmxrYWRkciA9IGdldF9ibGthZGRyX2Zyb21fbmF0X2pv
dXJuYWwgKGRhdGEsIG5pZCk7CisgIGlmIChibGthZGRyKQorICAgIHJldHVybiBibGthZGRy
OworCisgIG5hdF9ibG9jayA9IGdydWJfbWFsbG9jIChGMkZTX0JMS1NJWkUpOworICBpZiAo
IW5hdF9ibG9jaykKKyAgICByZXR1cm4gMDsKKworICBibG9ja19vZmYgPSBuaWQgLyBOQVRf
RU5UUllfUEVSX0JMT0NLOworICBlbnRyeV9vZmYgPSBuaWQgJSBOQVRfRU5UUllfUEVSX0JM
T0NLOworCisgIHNlZ19vZmYgPSBibG9ja19vZmYgLyBkYXRhLT5ibG9ja3NfcGVyX3NlZzsK
KyAgYmxvY2tfYWRkciA9IGRhdGEtPm5hdF9ibGthZGRyICsKKyAgICAgICAgKChzZWdfb2Zm
ICogZGF0YS0+YmxvY2tzX3Blcl9zZWcpIDw8IDEpICsKKyAgICAgICAgKGJsb2NrX29mZiAm
IChkYXRhLT5ibG9ja3NfcGVyX3NlZyAtIDEpKTsKKworICBpZiAoZ3J1Yl9mMmZzX3Rlc3Rf
Yml0IChibG9ja19vZmYsIGRhdGEtPm5hdF9iaXRtYXApKQorICAgIGJsb2NrX2FkZHIgKz0g
ZGF0YS0+YmxvY2tzX3Blcl9zZWc7CisKKyAgZXJyID0gZ3J1Yl9mMmZzX2Jsb2NrX3JlYWQg
KGRhdGEsIGJsb2NrX2FkZHIsIG5hdF9ibG9jayk7CisgIGlmIChlcnIpCisgICAgeworICAg
ICAgZ3J1Yl9mcmVlIChuYXRfYmxvY2spOworICAgICAgcmV0dXJuIDA7CisgICAgfQorCisg
IGJsa2FkZHIgPSBncnViX2xlX3RvX2NwdTMyIChuYXRfYmxvY2stPm5lW2VudHJ5X29mZl0u
YmxvY2tfYWRkcik7CisKKyAgZ3J1Yl9mcmVlIChuYXRfYmxvY2spOworCisgIHJldHVybiBi
bGthZGRyOworfQorCitzdGF0aWMgaW50CitncnViX2dldF9ub2RlX3BhdGggKHN0cnVjdCBn
cnViX2YyZnNfaW5vZGUgKmlub2RlLCBncnViX3VpbnQzMl90IGJsb2NrLAorICAgICAgICAg
ICAgICAgICAgICBncnViX3VpbnQzMl90IG9mZnNldFs0XSwgZ3J1Yl91aW50MzJfdCBub2Zm
c2V0WzRdKQoreworICBncnViX3VpbnQzMl90IGRpcmVjdF9ibGtzID0gQUREUlNfUEVSX0JM
T0NLOworICBncnViX3VpbnQzMl90IGRwdHJzX3Blcl9ibGsgPSBOSURTX1BFUl9CTE9DSzsK
KyAgZ3J1Yl91aW50MzJfdCBpbmRpcmVjdF9ibGtzID0gQUREUlNfUEVSX0JMT0NLICogTklE
U19QRVJfQkxPQ0s7CisgIGdydWJfdWludDMyX3QgZGluZGlyZWN0X2Jsa3MgPSBpbmRpcmVj
dF9ibGtzICogTklEU19QRVJfQkxPQ0s7CisgIGdydWJfdWludDMyX3QgZGlyZWN0X2luZGV4
ID0gREVGX0FERFJTX1BFUl9JTk9ERTsKKyAgaW50IG4gPSAwOworICBpbnQgbGV2ZWwgPSAw
OworCisgIGlmIChpbm9kZS0+aV9pbmxpbmUgJiBGMkZTX0lOTElORV9YQVRUUikKKyAgICBk
aXJlY3RfaW5kZXggLT0gRjJGU19JTkxJTkVfWEFUVFJfQUREUlM7CisKKyAgbm9mZnNldFsw
XSA9IDA7CisKKyAgaWYgKGJsb2NrIDwgZGlyZWN0X2luZGV4KQorICAgIHsKKyAgICAgIG9m
ZnNldFtuXSA9IGJsb2NrOworICAgICAgZ290byBnb3Q7CisgICAgfQorCisgIGJsb2NrIC09
IGRpcmVjdF9pbmRleDsKKyAgaWYgKGJsb2NrIDwgZGlyZWN0X2Jsa3MpCisgICAgeworICAg
ICAgb2Zmc2V0W24rK10gPSBOT0RFX0RJUjFfQkxPQ0s7CisgICAgICBub2Zmc2V0W25dID0g
MTsKKyAgICAgIG9mZnNldFtuXSA9IGJsb2NrOworICAgICAgbGV2ZWwgPSAxOworICAgICAg
Z290byBnb3Q7CisgICAgfQorCisgIGJsb2NrIC09IGRpcmVjdF9ibGtzOworICBpZiAoYmxv
Y2sgPCBkaXJlY3RfYmxrcykKKyAgICB7CisgICAgICBvZmZzZXRbbisrXSA9IE5PREVfRElS
Ml9CTE9DSzsKKyAgICAgIG5vZmZzZXRbbl0gPSAyOworICAgICAgb2Zmc2V0W25dID0gYmxv
Y2s7CisgICAgICBsZXZlbCA9IDE7CisgICAgICBnb3RvIGdvdDsKKyAgICB9CisKKyAgYmxv
Y2sgLT0gZGlyZWN0X2Jsa3M7CisgIGlmIChibG9jayA8IGluZGlyZWN0X2Jsa3MpCisgICAg
eworICAgICAgb2Zmc2V0W24rK10gPSBOT0RFX0lORDFfQkxPQ0s7CisgICAgICBub2Zmc2V0
W25dID0gMzsKKyAgICAgIG9mZnNldFtuKytdID0gYmxvY2sgLyBkaXJlY3RfYmxrczsKKyAg
ICAgIG5vZmZzZXRbbl0gPSA0ICsgb2Zmc2V0W24gLSAxXTsKKyAgICAgIG9mZnNldFtuXSA9
IGJsb2NrICUgZGlyZWN0X2Jsa3M7CisgICAgICBsZXZlbCA9IDI7CisgICAgICBnb3RvIGdv
dDsKKyAgICB9CisKKyAgYmxvY2sgLT0gaW5kaXJlY3RfYmxrczsKKyAgaWYgKGJsb2NrIDwg
aW5kaXJlY3RfYmxrcykKKyAgICB7CisgICAgICBvZmZzZXRbbisrXSA9IE5PREVfSU5EMl9C
TE9DSzsKKyAgICAgIG5vZmZzZXRbbl0gPSA0ICsgZHB0cnNfcGVyX2JsazsKKyAgICAgIG9m
ZnNldFtuKytdID0gYmxvY2sgLyBkaXJlY3RfYmxrczsKKyAgICAgIG5vZmZzZXRbbl0gPSA1
ICsgZHB0cnNfcGVyX2JsayArIG9mZnNldFtuIC0gMV07CisgICAgICBvZmZzZXRbbl0gPSBi
bG9jayAlIGRpcmVjdF9ibGtzOworICAgICAgbGV2ZWwgPSAyOworICAgICAgZ290byBnb3Q7
CisgICAgfQorCisgIGJsb2NrIC09IGluZGlyZWN0X2Jsa3M7CisgIGlmIChibG9jayA8IGRp
bmRpcmVjdF9ibGtzKQorICAgIHsKKyAgICAgIG9mZnNldFtuKytdID0gTk9ERV9ESU5EX0JM
T0NLOworICAgICAgbm9mZnNldFtuXSA9IDUgKyAoZHB0cnNfcGVyX2JsayAqIDIpOworICAg
ICAgb2Zmc2V0W24rK10gPSBibG9jayAvIGluZGlyZWN0X2Jsa3M7CisgICAgICBub2Zmc2V0
W25dID0gNiArIChkcHRyc19wZXJfYmxrICogMikgKworICAgICAgb2Zmc2V0W24gLSAxXSAq
IChkcHRyc19wZXJfYmxrICsgMSk7CisgICAgICBvZmZzZXRbbisrXSA9IChibG9jayAvIGRp
cmVjdF9ibGtzKSAlIGRwdHJzX3Blcl9ibGs7CisgICAgICBub2Zmc2V0W25dID0gNyArIChk
cHRyc19wZXJfYmxrICogMikgKworICAgICAgb2Zmc2V0W24gLSAyXSAqIChkcHRyc19wZXJf
YmxrICsgMSkgKyBvZmZzZXRbbiAtIDFdOworICAgICAgb2Zmc2V0W25dID0gYmxvY2sgJSBk
aXJlY3RfYmxrczsKKyAgICAgIGxldmVsID0gMzsKKyAgICAgIGdvdG8gZ290OworICAgIH0K
KworIGdvdDoKKyAgcmV0dXJuIGxldmVsOworfQorCitzdGF0aWMgZ3J1Yl9lcnJfdAorZ3J1
Yl9mMmZzX3JlYWRfbm9kZSAoc3RydWN0IGdydWJfZjJmc19kYXRhICpkYXRhLAorICAgICAg
ICAgICAgICAgICAgICAgZ3J1Yl91aW50MzJfdCBuaWQsIHN0cnVjdCBncnViX2YyZnNfbm9k
ZSAqbnApCit7CisgIGdydWJfdWludDMyX3QgYmxrYWRkcjsKKworICBibGthZGRyID0gZ2V0
X25vZGVfYmxrYWRkciAoZGF0YSwgbmlkKTsKKyAgaWYgKCFibGthZGRyKQorICAgIHJldHVy
biBncnViX2Vycm5vOworCisgIHJldHVybiBncnViX2YyZnNfYmxvY2tfcmVhZCAoZGF0YSwg
YmxrYWRkciwgbnApOworfQorCitzdGF0aWMgc3RydWN0IGdydWJfZjJmc19kYXRhICoKK2dy
dWJfZjJmc19tb3VudCAoZ3J1Yl9kaXNrX3QgZGlzaykKK3sKKyAgc3RydWN0IGdydWJfZjJm
c19kYXRhICpkYXRhOworICBncnViX2Vycl90IGVycjsKKworICBkYXRhID0gZ3J1Yl9tYWxs
b2MgKHNpemVvZiAoKmRhdGEpKTsKKyAgaWYgKCFkYXRhKQorICAgIHJldHVybiBOVUxMOwor
CisgIGRhdGEtPmRpc2sgPSBkaXNrOworCisgIGlmIChncnViX2YyZnNfcmVhZF9zYiAoZGF0
YSwgRjJGU19TVVBFUl9PRkZTRVQwKSkKKyAgICB7CisgICAgICBpZiAoZ3J1Yl9mMmZzX3Jl
YWRfc2IgKGRhdGEsIEYyRlNfU1VQRVJfT0ZGU0VUMSkpCisgICAgICAgIHsKKyAgICAgICAg
ICBpZiAoZ3J1Yl9lcnJubyA9PSBHUlVCX0VSUl9OT05FKQorICAgICAgICAgICAgZ3J1Yl9l
cnJvciAoR1JVQl9FUlJfQkFEX0ZTLAorICAgICAgICAgICAgICAgICAgICAgICAgIm5vdCBh
IEYyRlMgZmlsZXN5c3RlbSAobm8gc3VwZXJibG9jaykiKTsKKyAgICAgICAgICBnb3RvIGZh
aWw7CisgICAgICAgIH0KKyAgICB9CisKKyAgZGF0YS0+cm9vdF9pbm8gPSBncnViX2xlX3Rv
X2NwdTMyIChkYXRhLT5zYmxvY2sucm9vdF9pbm8pOworICBkYXRhLT5jcF9ibGthZGRyID0g
Z3J1Yl9sZV90b19jcHUzMiAoZGF0YS0+c2Jsb2NrLmNwX2Jsa2FkZHIpOworICBkYXRhLT5u
YXRfYmxrYWRkciA9IGdydWJfbGVfdG9fY3B1MzIgKGRhdGEtPnNibG9jay5uYXRfYmxrYWRk
cik7CisgIGRhdGEtPmJsb2Nrc19wZXJfc2VnID0gMSA8PAorICAgIGdydWJfbGVfdG9fY3B1
MzIgKGRhdGEtPnNibG9jay5sb2dfYmxvY2tzX3Blcl9zZWcpOworCisgIGVyciA9IGdydWJf
ZjJmc19yZWFkX2NwIChkYXRhKTsKKyAgaWYgKGVycikKKyAgICBnb3RvIGZhaWw7CisKKyAg
ZGF0YS0+bmF0X2JpdG1hcCA9IF9fbmF0X2JpdG1hcF9wdHIgKGRhdGEpOworCisgIGVyciA9
IGdldF9uYXRfam91cm5hbCAoZGF0YSk7CisgIGlmIChlcnIpCisgICAgZ290byBmYWlsOwor
CisgIGRhdGEtPmRpcm9wZW4uZGF0YSA9IGRhdGE7CisgIGRhdGEtPmRpcm9wZW4uaW5vID0g
ZGF0YS0+cm9vdF9pbm87CisgIGRhdGEtPmRpcm9wZW4uaW5vZGVfcmVhZCA9IDE7CisgIGRh
dGEtPmlub2RlID0gJmRhdGEtPmRpcm9wZW4uaW5vZGU7CisKKyAgZXJyID0gZ3J1Yl9mMmZz
X3JlYWRfbm9kZSAoZGF0YSwgZGF0YS0+cm9vdF9pbm8sIGRhdGEtPmlub2RlKTsKKyAgaWYg
KGVycikKKyAgICBnb3RvIGZhaWw7CisKKyAgcmV0dXJuIGRhdGE7CisKKyBmYWlsOgorICBn
cnViX2ZyZWUgKGRhdGEpOworICByZXR1cm4gTlVMTDsKK30KKworLyogZ3VhcmFudGVlIGlu
bGluZV9kYXRhIHdhcyBoYW5kbGVkIGJ5IGNhbGxlciAqLworc3RhdGljIGdydWJfZGlza19h
ZGRyX3QKK2dydWJfZjJmc19nZXRfYmxvY2sgKGdydWJfZnNoZWxwX25vZGVfdCBub2RlLCBn
cnViX2Rpc2tfYWRkcl90IGJsb2NrX29mcykKK3sKKyAgc3RydWN0IGdydWJfZjJmc19kYXRh
ICpkYXRhID0gbm9kZS0+ZGF0YTsKKyAgc3RydWN0IGdydWJfZjJmc19pbm9kZSAqaW5vZGUg
PSAmbm9kZS0+aW5vZGUuaTsKKyAgZ3J1Yl91aW50MzJfdCBvZmZzZXRbNF0sIG5vZmZzZXRb
NF0sIG5pZHNbNF07CisgIHN0cnVjdCBncnViX2YyZnNfbm9kZSAqbm9kZV9ibG9jazsKKyAg
Z3J1Yl91aW50MzJfdCBibG9ja19hZGRyID0gLTE7CisgIGludCBsZXZlbCwgaTsKKworICBs
ZXZlbCA9IGdydWJfZ2V0X25vZGVfcGF0aCAoaW5vZGUsIGJsb2NrX29mcywgb2Zmc2V0LCBu
b2Zmc2V0KTsKKyAgaWYgKGxldmVsID09IDApCisgICAgcmV0dXJuIGdydWJfbGVfdG9fY3B1
MzIgKGlub2RlLT5pX2FkZHJbb2Zmc2V0WzBdXSk7CisKKyAgbm9kZV9ibG9jayA9IGdydWJf
bWFsbG9jIChGMkZTX0JMS1NJWkUpOworICBpZiAoIW5vZGVfYmxvY2spCisgICAgcmV0dXJu
IC0xOworCisgIG5pZHNbMV0gPSBfX2dldF9ub2RlX2lkICgmbm9kZS0+aW5vZGUsIG9mZnNl
dFswXSwgMSk7CisKKyAgLyogZ2V0IGluZGlyZWN0IG9yIGRpcmVjdCBub2RlcyAqLworICBm
b3IgKGkgPSAxOyBpIDw9IGxldmVsOyBpKyspCisgICAgeworICAgICAgZ3J1Yl9mMmZzX3Jl
YWRfbm9kZSAoZGF0YSwgbmlkc1tpXSwgbm9kZV9ibG9jayk7CisgICAgICBpZiAoZ3J1Yl9l
cnJubykKKyAgICAgICAgZ290byBmYWlsOworCisgICAgICBpZiAoaSA8IGxldmVsKQorICAg
ICAgICBuaWRzW2kgKyAxXSA9IF9fZ2V0X25vZGVfaWQgKG5vZGVfYmxvY2ssIG9mZnNldFtp
XSwgMCk7CisgICAgfQorCisgIGJsb2NrX2FkZHIgPSBncnViX2xlX3RvX2NwdTMyIChub2Rl
X2Jsb2NrLT5kbi5hZGRyW29mZnNldFtsZXZlbF1dKTsKKworIGZhaWw6CisgIGdydWJfZnJl
ZSAobm9kZV9ibG9jayk7CisgIHJldHVybiBibG9ja19hZGRyOworfQorCitzdGF0aWMgZ3J1
Yl9zc2l6ZV90CitncnViX2YyZnNfcmVhZF9maWxlIChncnViX2ZzaGVscF9ub2RlX3Qgbm9k
ZSwKKyAgICAgICAgICAgICAgICAgICAgIGdydWJfZGlza19yZWFkX2hvb2tfdCByZWFkX2hv
b2ssIHZvaWQgKnJlYWRfaG9va19kYXRhLAorICAgICAgICAgICAgICAgICAgICAgZ3J1Yl9v
ZmZfdCBwb3MsIGdydWJfc2l6ZV90IGxlbiwgY2hhciAqYnVmKQoreworICBzdHJ1Y3QgZ3J1
Yl9mMmZzX2lub2RlICppbm9kZSA9ICZub2RlLT5pbm9kZS5pOworICBncnViX29mZl90IGZp
bGVzaXplID0gZ3J1Yl9mMmZzX2ZpbGVfc2l6ZSAoaW5vZGUpOworICBjaGFyICppbmxpbmVf
YWRkciA9IF9faW5saW5lX2FkZHIgKGlub2RlKTsKKworICBpZiAoaW5vZGUtPmlfaW5saW5l
ICYgRjJGU19JTkxJTkVfREFUQSkKKyAgICB7CisgICAgICBpZiAoZmlsZXNpemUgPiBNQVhf
SU5MSU5FX0RBVEEpCisgICAgICAgIHJldHVybiAtMTsKKyAgICAgIGlmIChsZW4gPiBmaWxl
c2l6ZSAtIHBvcykKKyAgICAgICAgbGVuID0gZmlsZXNpemUgLSBwb3M7CisKKyAgICAgIGdy
dWJfbWVtY3B5IChidWYsIGlubGluZV9hZGRyICsgcG9zLCBsZW4pOworICAgICAgcmV0dXJu
IGxlbjsKKyAgICB9CisKKyAgcmV0dXJuIGdydWJfZnNoZWxwX3JlYWRfZmlsZSAobm9kZS0+
ZGF0YS0+ZGlzaywgbm9kZSwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgcmVh
ZF9ob29rLCByZWFkX2hvb2tfZGF0YSwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgcG9zLCBsZW4sIGJ1ZiwgZ3J1Yl9mMmZzX2dldF9ibG9jaywKKyAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgZmlsZXNpemUsCisgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIEYyRlNfQkxLX1NFQ19CSVRTLCAwKTsKK30KKworc3RhdGljIGNoYXIgKgorZ3J1
Yl9mMmZzX3JlYWRfc3ltbGluayAoZ3J1Yl9mc2hlbHBfbm9kZV90IG5vZGUpCit7CisgIGNo
YXIgKnN5bWxpbms7CisgIHN0cnVjdCBncnViX2ZzaGVscF9ub2RlICpkaXJvID0gbm9kZTsK
KyAgZ3J1Yl91aW50NjRfdCBmaWxlc2l6ZTsKKworICBpZiAoIWRpcm8tPmlub2RlX3JlYWQp
CisgICAgeworICAgICAgZ3J1Yl9mMmZzX3JlYWRfbm9kZSAoZGlyby0+ZGF0YSwgZGlyby0+
aW5vLCAmZGlyby0+aW5vZGUpOworICAgICAgaWYgKGdydWJfZXJybm8pCisgICAgICAgIHJl
dHVybiAwOworICAgIH0KKworICBmaWxlc2l6ZSA9IGdydWJfZjJmc19maWxlX3NpemUoJmRp
cm8tPmlub2RlLmkpOworCisgIHN5bWxpbmsgPSBncnViX21hbGxvYyAoZmlsZXNpemUgKyAx
KTsKKyAgaWYgKCFzeW1saW5rKQorICAgIHJldHVybiAwOworCisgIGdydWJfZjJmc19yZWFk
X2ZpbGUgKGRpcm8sIDAsIDAsIDAsIGZpbGVzaXplLCBzeW1saW5rKTsKKyAgaWYgKGdydWJf
ZXJybm8pCisgICAgeworICAgICAgZ3J1Yl9mcmVlIChzeW1saW5rKTsKKyAgICAgIHJldHVy
biAwOworICAgIH0KKworICBzeW1saW5rW2ZpbGVzaXplXSA9ICdcMCc7CisgIHJldHVybiBz
eW1saW5rOworfQorCitzdGF0aWMgaW50CitncnViX2YyZnNfY2hlY2tfZGVudHJpZXMgKHN0
cnVjdCBncnViX2YyZnNfZGlyX2l0ZXJfY3R4ICpjdHgpCit7CisgIHN0cnVjdCBncnViX2Zz
aGVscF9ub2RlICpmZGlybzsKKyAgaW50IGk7CisKKyAgZm9yIChpID0gMDsgaSA8IGN0eC0+
bWF4OykKKyAgICB7CisgICAgICBjaGFyICpmaWxlbmFtZTsKKyAgICAgIGVudW0gZ3J1Yl9m
c2hlbHBfZmlsZXR5cGUgdHlwZSA9IEdSVUJfRlNIRUxQX1VOS05PV047CisgICAgICBlbnVt
IEZJTEVfVFlQRSBmdHlwZTsKKyAgICAgIGludCBuYW1lX2xlbjsKKyAgICAgIGludCByZXQ7
CisKKyAgICAgIGlmIChncnViX2YyZnNfdGVzdF9iaXRfbGUgKGksIGN0eC0+Yml0bWFwKSA9
PSAwKQorICAgICAgICB7CisgICAgICAgICAgaSsrOworICAgICAgICAgIGNvbnRpbnVlOwor
ICAgICAgICB9CisKKyAgICAgIGZ0eXBlID0gY3R4LT5kZW50cnlbaV0uZmlsZV90eXBlOwor
ICAgICAgbmFtZV9sZW4gPSBncnViX2xlX3RvX2NwdTE2IChjdHgtPmRlbnRyeVtpXS5uYW1l
X2xlbik7CisgICAgICBmaWxlbmFtZSA9IGdydWJfbWFsbG9jIChuYW1lX2xlbiArIDEpOwor
ICAgICAgaWYgKCFmaWxlbmFtZSkKKyAgICAgICAgcmV0dXJuIDA7CisKKyAgICAgIGdydWJf
bWVtY3B5IChmaWxlbmFtZSwgY3R4LT5maWxlbmFtZVtpXSwgbmFtZV9sZW4pOworICAgICAg
ZmlsZW5hbWVbbmFtZV9sZW5dID0gMDsKKworICAgICAgZmRpcm8gPSBncnViX21hbGxvYyAo
c2l6ZW9mIChzdHJ1Y3QgZ3J1Yl9mc2hlbHBfbm9kZSkpOworICAgICAgaWYgKCFmZGlybykK
KyAgICAgICAgeworICAgICAgICAgIGdydWJfZnJlZShmaWxlbmFtZSk7CisgICAgICAgICAg
cmV0dXJuIDA7CisgICAgICAgIH0KKworICAgICAgaWYgKGZ0eXBlID09IEYyRlNfRlRfRElS
KQorICAgICAgICB0eXBlID0gR1JVQl9GU0hFTFBfRElSOworICAgICAgZWxzZSBpZiAoZnR5
cGUgPT0gRjJGU19GVF9TWU1MSU5LKQorICAgICAgICB0eXBlID0gR1JVQl9GU0hFTFBfU1lN
TElOSzsKKyAgICAgIGVsc2UgaWYgKGZ0eXBlID09IEYyRlNfRlRfUkVHX0ZJTEUpCisgICAg
ICAgIHR5cGUgPSBHUlVCX0ZTSEVMUF9SRUc7CisKKyAgICAgIGZkaXJvLT5kYXRhID0gY3R4
LT5kYXRhOworICAgICAgZmRpcm8tPmlubyA9IGdydWJfbGVfdG9fY3B1MzIgKGN0eC0+ZGVu
dHJ5W2ldLmlubyk7CisgICAgICBmZGlyby0+aW5vZGVfcmVhZCA9IDA7CisKKyAgICAgIHJl
dCA9IGN0eC0+aG9vayAoZmlsZW5hbWUsIHR5cGUsIGZkaXJvLCBjdHgtPmhvb2tfZGF0YSk7
CisgICAgICBncnViX2ZyZWUoZmlsZW5hbWUpOworICAgICAgaWYgKHJldCkKKyAgICAgICAg
cmV0dXJuIDE7CisKKyAgICAgIGkgKz0gKG5hbWVfbGVuICsgRjJGU19TTE9UX0xFTiAtIDEp
IC8gRjJGU19TTE9UX0xFTjsKKyAgICB9CisgICAgcmV0dXJuIDA7Cit9CisKK3N0YXRpYyBp
bnQKK2dydWJfZjJmc19pdGVyYXRlX2lubGluZV9kaXIgKHN0cnVjdCBncnViX2YyZnNfaW5v
ZGUgKmRpciwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCBncnViX2Yy
ZnNfZGlyX2l0ZXJfY3R4ICpjdHgpCit7CisgIHN0cnVjdCBncnViX2YyZnNfaW5saW5lX2Rl
bnRyeSAqZGVfYmxrOworCisgIGRlX2JsayA9IChzdHJ1Y3QgZ3J1Yl9mMmZzX2lubGluZV9k
ZW50cnkgKikgX19pbmxpbmVfYWRkciAoZGlyKTsKKworICBjdHgtPmJpdG1hcCA9IGRlX2Js
ay0+ZGVudHJ5X2JpdG1hcDsKKyAgY3R4LT5kZW50cnkgPSBkZV9ibGstPmRlbnRyeTsKKyAg
Y3R4LT5maWxlbmFtZSA9IGRlX2Jsay0+ZmlsZW5hbWU7CisgIGN0eC0+bWF4ID0gTlJfSU5M
SU5FX0RFTlRSWTsKKworICByZXR1cm4gZ3J1Yl9mMmZzX2NoZWNrX2RlbnRyaWVzIChjdHgp
OworfQorCitzdGF0aWMgaW50CitncnViX2YyZnNfaXRlcmF0ZV9kaXIgKGdydWJfZnNoZWxw
X25vZGVfdCBkaXIsCisgICAgICAgICAgICAgICAgICAgICAgIGdydWJfZnNoZWxwX2l0ZXJh
dGVfZGlyX2hvb2tfdCBob29rLCB2b2lkICpob29rX2RhdGEpCit7CisgIHN0cnVjdCBncnVi
X2ZzaGVscF9ub2RlICpkaXJvID0gKHN0cnVjdCBncnViX2ZzaGVscF9ub2RlICopIGRpcjsK
KyAgc3RydWN0IGdydWJfZjJmc19pbm9kZSAqaW5vZGU7CisgIHN0cnVjdCBncnViX2YyZnNf
ZGlyX2l0ZXJfY3R4IGN0eCA9IHsKKyAgICAuZGF0YSA9IGRpcm8tPmRhdGEsCisgICAgLmhv
b2sgPSBob29rLAorICAgIC5ob29rX2RhdGEgPSBob29rX2RhdGEKKyAgfTsKKyAgZ3J1Yl9v
ZmZfdCBmcG9zID0gMDsKKworICBpZiAoIWRpcm8tPmlub2RlX3JlYWQpCisgICAgeworICAg
ICAgZ3J1Yl9mMmZzX3JlYWRfbm9kZSAoZGlyby0+ZGF0YSwgZGlyby0+aW5vLCAmZGlyby0+
aW5vZGUpOworICAgICAgaWYgKGdydWJfZXJybm8pCisgICAgICAgIHJldHVybiAwOworICAg
IH0KKworICBpbm9kZSA9ICZkaXJvLT5pbm9kZS5pOworCisgIGlmIChpbm9kZS0+aV9pbmxp
bmUgJiBGMkZTX0lOTElORV9ERU5UUlkpCisgICAgcmV0dXJuIGdydWJfZjJmc19pdGVyYXRl
X2lubGluZV9kaXIgKGlub2RlLCAmY3R4KTsKKworICB3aGlsZSAoZnBvcyA8IGdydWJfZjJm
c19maWxlX3NpemUgKGlub2RlKSkKKyAgICB7CisgICAgICBzdHJ1Y3QgZ3J1Yl9mMmZzX2Rl
bnRyeV9ibG9jayAqZGVfYmxrOworICAgICAgY2hhciAqYnVmOworICAgICAgaW50IHJldDsK
KworICAgICAgYnVmID0gZ3J1Yl96YWxsb2MgKEYyRlNfQkxLU0laRSk7CisgICAgICBpZiAo
IWJ1ZikKKyAgICAgICAgcmV0dXJuIDA7CisKKyAgICAgIGdydWJfZjJmc19yZWFkX2ZpbGUg
KGRpcm8sIDAsIDAsIGZwb3MsIEYyRlNfQkxLU0laRSwgYnVmKTsKKyAgICAgIGlmIChncnVi
X2Vycm5vKQorICAgICAgICB7CisgICAgICAgICAgZ3J1Yl9mcmVlIChidWYpOworICAgICAg
ICAgIHJldHVybiAwOworICAgICAgICB9CisKKyAgICAgIGRlX2JsayA9IChzdHJ1Y3QgZ3J1
Yl9mMmZzX2RlbnRyeV9ibG9jayAqKSBidWY7CisKKyAgICAgIGN0eC5iaXRtYXAgPSBkZV9i
bGstPmRlbnRyeV9iaXRtYXA7CisgICAgICBjdHguZGVudHJ5ID0gZGVfYmxrLT5kZW50cnk7
CisgICAgICBjdHguZmlsZW5hbWUgPSBkZV9ibGstPmZpbGVuYW1lOworICAgICAgY3R4Lm1h
eCA9IE5SX0RFTlRSWV9JTl9CTE9DSzsKKworICAgICAgcmV0ID0gZ3J1Yl9mMmZzX2NoZWNr
X2RlbnRyaWVzICgmY3R4KTsKKyAgICAgIGdydWJfZnJlZSAoYnVmKTsKKyAgICAgIGlmIChy
ZXQpCisgICAgICAgIHJldHVybiAxOworCisgICAgICBmcG9zICs9IEYyRlNfQkxLU0laRTsK
KyAgICB9CisgIHJldHVybiAwOworfQorCitzdGF0aWMgaW50CitncnViX2YyZnNfZGlyX2l0
ZXIgKGNvbnN0IGNoYXIgKmZpbGVuYW1lLCBlbnVtIGdydWJfZnNoZWxwX2ZpbGV0eXBlIGZp
bGV0eXBlLAorICAgICAgICAgICAgICAgICAgICBncnViX2ZzaGVscF9ub2RlX3Qgbm9kZSwg
dm9pZCAqZGF0YSkKK3sKKyAgc3RydWN0IGdydWJfZjJmc19kaXJfY3R4ICpjdHggPSBkYXRh
OworICBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8gaW5mbzsKKworICBncnViX21lbXNldCAo
JmluZm8sIDAsIHNpemVvZiAoaW5mbykpOworICBpZiAoIW5vZGUtPmlub2RlX3JlYWQpCisg
ICAgeworICAgICAgZ3J1Yl9mMmZzX3JlYWRfbm9kZSAoY3R4LT5kYXRhLCBub2RlLT5pbm8s
ICZub2RlLT5pbm9kZSk7CisgICAgICBpZiAoIWdydWJfZXJybm8pCisgICAgICAgIG5vZGUt
Pmlub2RlX3JlYWQgPSAxOworICAgICAgZ3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7Cisg
ICAgfQorICBpZiAobm9kZS0+aW5vZGVfcmVhZCkKKyAgICB7CisgICAgICBpbmZvLm10aW1l
c2V0ID0gMTsKKyAgICAgIGluZm8ubXRpbWUgPSBncnViX2xlX3RvX2NwdTY0IChub2RlLT5p
bm9kZS5pLmlfbXRpbWUpOworICAgIH0KKworICBpbmZvLmRpciA9ICgoZmlsZXR5cGUgJiBH
UlVCX0ZTSEVMUF9UWVBFX01BU0spID09IEdSVUJfRlNIRUxQX0RJUik7CisgIGdydWJfZnJl
ZSAobm9kZSk7CisgIHJldHVybiBjdHgtPmhvb2sgKGZpbGVuYW1lLCAmaW5mbywgY3R4LT5o
b29rX2RhdGEpOworfQorCitzdGF0aWMgZ3J1Yl9lcnJfdAorZ3J1Yl9mMmZzX2RpciAoZ3J1
Yl9kZXZpY2VfdCBkZXZpY2UsIGNvbnN0IGNoYXIgKnBhdGgsCisgICAgICAgICAgICAgICBn
cnViX2ZzX2Rpcl9ob29rX3QgaG9vaywgdm9pZCAqaG9va19kYXRhKQoreworICBzdHJ1Y3Qg
Z3J1Yl9mMmZzX2Rpcl9jdHggY3R4ID0geworICAgIC5ob29rID0gaG9vaywKKyAgICAuaG9v
a19kYXRhID0gaG9va19kYXRhCisgIH07CisgIHN0cnVjdCBncnViX2ZzaGVscF9ub2RlICpm
ZGlybyA9IDA7CisKKyAgZ3J1Yl9kbF9yZWYgKG15X21vZCk7CisKKyAgY3R4LmRhdGEgPSBn
cnViX2YyZnNfbW91bnQgKGRldmljZS0+ZGlzayk7CisgIGlmICghY3R4LmRhdGEpCisgICAg
Z290byBmYWlsOworCisgIGdydWJfZnNoZWxwX2ZpbmRfZmlsZSAocGF0aCwgJmN0eC5kYXRh
LT5kaXJvcGVuLCAmZmRpcm8sCisgICAgICAgICAgICAgICAgICAgICAgICAgZ3J1Yl9mMmZz
X2l0ZXJhdGVfZGlyLCBncnViX2YyZnNfcmVhZF9zeW1saW5rLAorICAgICAgICAgICAgICAg
ICAgICAgICAgIEdSVUJfRlNIRUxQX0RJUik7CisgIGlmIChncnViX2Vycm5vKQorICAgIGdv
dG8gZmFpbDsKKworICBncnViX2YyZnNfaXRlcmF0ZV9kaXIgKGZkaXJvLCBncnViX2YyZnNf
ZGlyX2l0ZXIsICZjdHgpOworCisgZmFpbDoKKyAgaWYgKGZkaXJvICE9ICZjdHguZGF0YS0+
ZGlyb3BlbikKKyAgICBncnViX2ZyZWUgKGZkaXJvKTsKKyBncnViX2ZyZWUgKGN0eC5kYXRh
KTsKKyBncnViX2RsX3VucmVmIChteV9tb2QpOworIHJldHVybiBncnViX2Vycm5vOworfQor
CisKKy8qIE9wZW4gYSBmaWxlIG5hbWVkIE5BTUUgYW5kIGluaXRpYWxpemUgRklMRS4gICov
CitzdGF0aWMgZ3J1Yl9lcnJfdAorZ3J1Yl9mMmZzX29wZW4gKHN0cnVjdCBncnViX2ZpbGUg
KmZpbGUsIGNvbnN0IGNoYXIgKm5hbWUpCit7CisgIHN0cnVjdCBncnViX2YyZnNfZGF0YSAq
ZGF0YSA9IE5VTEw7CisgIHN0cnVjdCBncnViX2ZzaGVscF9ub2RlICpmZGlybyA9IDA7Cisg
IHN0cnVjdCBncnViX2YyZnNfaW5vZGUgKmlub2RlOworCisgIGdydWJfZGxfcmVmIChteV9t
b2QpOworCisgIGRhdGEgPSBncnViX2YyZnNfbW91bnQgKGZpbGUtPmRldmljZS0+ZGlzayk7
CisgIGlmICghZGF0YSkKKyAgICBnb3RvIGZhaWw7CisKKyAgZ3J1Yl9mc2hlbHBfZmluZF9m
aWxlIChuYW1lLCAmZGF0YS0+ZGlyb3BlbiwgJmZkaXJvLAorICAgICAgICAgICAgICAgICAg
ICAgICAgIGdydWJfZjJmc19pdGVyYXRlX2RpciwgZ3J1Yl9mMmZzX3JlYWRfc3ltbGluaywK
KyAgICAgICAgICAgICAgICAgICAgICAgICBHUlVCX0ZTSEVMUF9SRUcpOworICBpZiAoZ3J1
Yl9lcnJubykKKyAgICBnb3RvIGZhaWw7CisKKyAgaWYgKCFmZGlyby0+aW5vZGVfcmVhZCkK
KyAgICB7CisgICAgICBncnViX2YyZnNfcmVhZF9ub2RlIChkYXRhLCBmZGlyby0+aW5vLCAm
ZmRpcm8tPmlub2RlKTsKKyAgICAgIGlmIChncnViX2Vycm5vKQorICAgICAgICBnb3RvIGZh
aWw7CisgICAgfQorCisgIGdydWJfbWVtY3B5IChkYXRhLT5pbm9kZSwgJmZkaXJvLT5pbm9k
ZSwgc2l6ZW9mICgqZGF0YS0+aW5vZGUpKTsKKyAgZ3J1Yl9mcmVlIChmZGlybyk7CisKKyAg
aW5vZGUgPSAmKGRhdGEtPmlub2RlLT5pKTsKKyAgZmlsZS0+c2l6ZSA9IGdydWJfZjJmc19m
aWxlX3NpemUgKGlub2RlKTsKKyAgZmlsZS0+ZGF0YSA9IGRhdGE7CisgIGZpbGUtPm9mZnNl
dCA9IDA7CisKKyAgaWYgKGlub2RlLT5pX2lubGluZSAmIEYyRlNfSU5MSU5FX0RBVEEgJiYg
ZmlsZS0+c2l6ZSA+IE1BWF9JTkxJTkVfREFUQSkKKyAgICBncnViX2Vycm9yIChHUlVCX0VS
Ul9CQURfRlMsICJjb3JydXB0ZWQgaW5saW5lX2RhdGE6IG5lZWQgZnNjayIpOworICByZXR1
cm4gMDsKKworIGZhaWw6CisgIGlmIChmZGlybyAhPSAmZGF0YS0+ZGlyb3BlbikKKyAgICBn
cnViX2ZyZWUgKGZkaXJvKTsKKyAgZ3J1Yl9mcmVlIChkYXRhKTsKKworICBncnViX2RsX3Vu
cmVmIChteV9tb2QpOworCisgIHJldHVybiBncnViX2Vycm5vOworfQorCitzdGF0aWMgZ3J1
Yl9zc2l6ZV90CitncnViX2YyZnNfcmVhZCAoZ3J1Yl9maWxlX3QgZmlsZSwgY2hhciAqYnVm
LCBncnViX3NpemVfdCBsZW4pCit7CisgIHN0cnVjdCBncnViX2YyZnNfZGF0YSAqZGF0YSA9
IChzdHJ1Y3QgZ3J1Yl9mMmZzX2RhdGEgKikgZmlsZS0+ZGF0YTsKKworICByZXR1cm4gZ3J1
Yl9mMmZzX3JlYWRfZmlsZSAoJmRhdGEtPmRpcm9wZW4sCisgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICBmaWxlLT5yZWFkX2hvb2ssIGZpbGUtPnJlYWRfaG9va19kYXRhLAorICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgZmlsZS0+b2Zmc2V0LCBsZW4sIGJ1Zik7Cit9
CisKK3N0YXRpYyBncnViX2Vycl90CitncnViX2YyZnNfY2xvc2UgKGdydWJfZmlsZV90IGZp
bGUpCit7CisgIHN0cnVjdCBncnViX2YyZnNfZGF0YSAqZGF0YSA9IChzdHJ1Y3QgZ3J1Yl9m
MmZzX2RhdGEgKikgZmlsZS0+ZGF0YTsKKworICBncnViX2ZyZWUgKGRhdGEpOworCisgIGdy
dWJfZGxfdW5yZWYgKG15X21vZCk7CisKKyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cit9CisK
K3N0YXRpYyBncnViX3VpbnQ4X3QgKgorZ3J1Yl9mMmZzX3V0ZjE2X3RvX3V0ZjggKGdydWJf
dWludDE2X3QgKmluX2J1Zl9sZSkKK3sKKyAgZ3J1Yl91aW50MTZfdCBpbl9idWZbTUFYX1ZP
TFVNRV9OQU1FXTsKKyAgZ3J1Yl91aW50OF90ICpvdXRfYnVmOworICBpbnQgbGVuID0gMDsK
KworICBvdXRfYnVmID0gZ3J1Yl9tYWxsb2MgKE1BWF9WT0xVTUVfTkFNRSAqIEdSVUJfTUFY
X1VURjhfUEVSX1VURjE2ICsgMSk7CisgIGlmICghb3V0X2J1ZikKKyAgICByZXR1cm4gTlVM
TDsKKworICB3aGlsZSAoKmluX2J1Zl9sZSAhPSAwICYmIGxlbiA8IE1BWF9WT0xVTUVfTkFN
RSkgeworICAgIGluX2J1ZltsZW5dID0gZ3J1Yl9sZV90b19jcHUxNiAoaW5fYnVmX2xlW2xl
bl0pOworICAgIGxlbisrOworICB9CisKKyAgKmdydWJfdXRmMTZfdG9fdXRmOCAob3V0X2J1
ZiwgaW5fYnVmLCBsZW4pID0gJ1wwJzsKKyAgcmV0dXJuIG91dF9idWY7Cit9CisKK3N0YXRp
YyBncnViX2Vycl90CitncnViX2YyZnNfbGFiZWwgKGdydWJfZGV2aWNlX3QgZGV2aWNlLCBj
aGFyICoqbGFiZWwpCit7CisgIHN0cnVjdCBncnViX2YyZnNfZGF0YSAqZGF0YTsKKyAgZ3J1
Yl9kaXNrX3QgZGlzayA9IGRldmljZS0+ZGlzazsKKworICBncnViX2RsX3JlZiAobXlfbW9k
KTsKKworICBkYXRhID0gZ3J1Yl9mMmZzX21vdW50IChkaXNrKTsKKyAgaWYgKGRhdGEpCisg
ICAgKmxhYmVsID0gKGNoYXIgKikgZ3J1Yl9mMmZzX3V0ZjE2X3RvX3V0ZjggKGRhdGEtPnNi
bG9jay52b2x1bWVfbmFtZSk7CisgIGVsc2UKKyAgICAqbGFiZWwgPSBOVUxMOworCisgIGdy
dWJfZnJlZSAoZGF0YSk7CisgIGdydWJfZGxfdW5yZWYgKG15X21vZCk7CisgIHJldHVybiBn
cnViX2Vycm5vOworfQorCitzdGF0aWMgZ3J1Yl9lcnJfdAorZ3J1Yl9mMmZzX3V1aWQgKGdy
dWJfZGV2aWNlX3QgZGV2aWNlLCBjaGFyICoqdXVpZCkKK3sKKyAgc3RydWN0IGdydWJfZjJm
c19kYXRhICpkYXRhOworICBncnViX2Rpc2tfdCBkaXNrID0gZGV2aWNlLT5kaXNrOworCisg
IGdydWJfZGxfcmVmIChteV9tb2QpOworCisgIGRhdGEgPSBncnViX2YyZnNfbW91bnQgKGRp
c2spOworICBpZiAoZGF0YSkKKyAgICB7CisgICAgICAqdXVpZCA9CisgICAgICAgIGdydWJf
eGFzcHJpbnRmCisgICAgICAgICgiJTAyeCUwMnglMDJ4JTAyeC0lMDJ4JTAyeC0lMDJ4JTAy
eC0lMDJ4JTAyeC0lMDJ4JTAyeCUwMnglMDJ4JTAyeCUwMngiLAorICAgICAgICAgZGF0YS0+
c2Jsb2NrLnV1aWRbMF0sIGRhdGEtPnNibG9jay51dWlkWzFdLAorICAgICAgICAgZGF0YS0+
c2Jsb2NrLnV1aWRbMl0sIGRhdGEtPnNibG9jay51dWlkWzNdLAorICAgICAgICAgZGF0YS0+
c2Jsb2NrLnV1aWRbNF0sIGRhdGEtPnNibG9jay51dWlkWzVdLAorICAgICAgICAgZGF0YS0+
c2Jsb2NrLnV1aWRbNl0sIGRhdGEtPnNibG9jay51dWlkWzddLAorICAgICAgICAgZGF0YS0+
c2Jsb2NrLnV1aWRbOF0sIGRhdGEtPnNibG9jay51dWlkWzldLAorICAgICAgICAgZGF0YS0+
c2Jsb2NrLnV1aWRbMTBdLCBkYXRhLT5zYmxvY2sudXVpZFsxMV0sCisgICAgICAgICBkYXRh
LT5zYmxvY2sudXVpZFsxMl0sIGRhdGEtPnNibG9jay51dWlkWzEzXSwKKyAgICAgICAgIGRh
dGEtPnNibG9jay51dWlkWzE0XSwgZGF0YS0+c2Jsb2NrLnV1aWRbMTVdKTsKKyAgICB9Cisg
IGVsc2UKKyAgICAqdXVpZCA9IE5VTEw7CisKKyAgZ3J1Yl9mcmVlIChkYXRhKTsKKyAgZ3J1
Yl9kbF91bnJlZiAobXlfbW9kKTsKKyAgcmV0dXJuIGdydWJfZXJybm87Cit9CisKK3N0YXRp
YyBzdHJ1Y3QgZ3J1Yl9mcyBncnViX2YyZnNfZnMgPSB7CisgIC5uYW1lID0gImYyZnMiLAor
ICAuZGlyID0gZ3J1Yl9mMmZzX2RpciwKKyAgLm9wZW4gPSBncnViX2YyZnNfb3BlbiwKKyAg
LnJlYWQgPSBncnViX2YyZnNfcmVhZCwKKyAgLmNsb3NlID0gZ3J1Yl9mMmZzX2Nsb3NlLAor
ICAubGFiZWwgPSBncnViX2YyZnNfbGFiZWwsCisgIC51dWlkID0gZ3J1Yl9mMmZzX3V1aWQs
CisjaWZkZWYgR1JVQl9VVElMCisgIC5yZXNlcnZlZF9maXJzdF9zZWN0b3IgPSAxLAorICAu
YmxvY2tsaXN0X2luc3RhbGwgPSAwLAorI2VuZGlmCisgIC5uZXh0ID0gMAorfTsKKworR1JV
Ql9NT0RfSU5JVCAoZjJmcykKK3sKKyAgZ3J1Yl9mc19yZWdpc3RlciAoJmdydWJfZjJmc19m
cyk7CisgIG15X21vZCA9IG1vZDsKK30KKworR1JVQl9NT0RfRklOSSAoZjJmcykKK3sKKyAg
Z3J1Yl9mc191bnJlZ2lzdGVyICgmZ3J1Yl9mMmZzX2ZzKTsKK30KZGlmZiAtLWdpdCBhL3Bv
L2V4Y2x1ZGUucG90IGIvcG8vZXhjbHVkZS5wb3QKaW5kZXggMGE5YjIxNS4uODE2MDg5YyAx
MDA2NDQKLS0tIGEvcG8vZXhjbHVkZS5wb3QKKysrIGIvcG8vZXhjbHVkZS5wb3QKQEAgLTEy
MTQsNiArMTIxNCw3IEBAIG1zZ3N0ciAiIgogCiAjOiBncnViLWNvcmUvY29tbWFuZHMveG51
X3V1aWQuYzo3NSBncnViLWNvcmUvZnMvamZzLmM6OTI0CiAjOiBncnViLWNvcmUvZnMvbmls
ZnMyLmM6MTEzNQorIzogZ3J1Yi1jb3JlL2ZzL2YyZnMuYzoxMjU5CiAjLCBjLWZvcm1hdAog
bXNnaWQgIiUwMnglMDJ4JTAyeCUwMngtJTAyeCUwMngtJTAyeCUwMngtJTAyeCUwMngtJTAy
eCUwMnglMDJ4JTAyeCUwMnglMDJ4IgogbXNnc3RyICIiCmRpZmYgLS1naXQgYS90ZXN0cy9m
MmZzX3Rlc3QuaW4gYi90ZXN0cy9mMmZzX3Rlc3QuaW4KbmV3IGZpbGUgbW9kZSAxMDA2NDQK
aW5kZXggMDAwMDAwMC4uMWVhNzdjOAotLS0gL2Rldi9udWxsCisrKyBiL3Rlc3RzL2YyZnNf
dGVzdC5pbgpAQCAtMCwwICsxLDE5IEBACisjIS9iaW4vc2gKKworc2V0IC1lCisKK2lmIFsg
IngkRVVJRCIgPSAieCIgXSA7IHRoZW4KKyBFVUlEPWBpZCAtdWAKK2ZpCisKK2lmIFsgIiRF
VUlEIiAhPSAwIF0gOyB0aGVuCisgZXhpdCA3NworZmkKKworaWYgISB3aGljaCBta2ZzLmYy
ZnMgPi9kZXYvbnVsbCAyPiYxOyB0aGVuCisgZWNobyAibWtmcy5mMmZzIG5vdCBpbnN0YWxs
ZWQ7IGNhbm5vdCB0ZXN0IGYyZnMuIgorIGV4aXQgNzcKK2ZpCisKKworIkBidWlsZGRpckAv
Z3J1Yi1mcy10ZXN0ZXIiIGYyZnMKZGlmZiAtLWdpdCBhL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10
ZXN0ZXIuaW4gYi90ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluCmluZGV4IDE1OTY5ZDcu
LjI2YmQ1N2EgMTAwNjQ0Ci0tLSBhL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KKysr
IGIvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbgpAQCAtMTcyLDcgKzE3Miw3IEBAIGZv
ciBMT0dTRUNTSVpFIGluICQocmFuZ2UgIiRNSU5MT0dTRUNTSVpFIiAiJE1BWExPR1NFQ1NJ
WkUiIDEpOyBkbwogCXhzcXVhc2gqKQogCSAgICBNSU5CTEtTSVpFPTQwOTYKIAkgICAgTUFY
QkxLU0laRT0xMDQ4NTc2OzsKLQl4eGZzKQorCXh4ZnN8eGYyZnMpCiAJICAgIE1JTkJMS1NJ
WkU9JFNFQ1NJWkUKIAkJIyBPUyBMaW1pdGF0aW9uOiBHTlUvTGludXggZG9lc24ndCBhY2Nl
cHQgPiA0MDk2CiAJICAgIE1BWEJMS1NJWkU9NDA5Njs7CkBAIC0yOTksNiArMjk5LDEwIEBA
IGZvciBMT0dTRUNTSVpFIGluICQocmFuZ2UgIiRNSU5MT0dTRUNTSVpFIiAiJE1BWExPR1NF
Q1NJWkUiIDEpOyBkbwogCQl4ImJ0cmZzIiopCiAJCSAgICBGU0xBQkVMPSJncnViXzsvdGVz
dMOp8K+mm/Cvpp3wn5iB0LrQuNGA0LjRgmkgdXJld2ZjZW5pdWV3cnVldnJld251dWlyZXVy
ZXZ1ZXVybmlldnJld2ZuZXJmY25ldmlyaXZpbnJld3ZuaXJld25pdnJld2l1dmNyZXd2bnVl
d3ZycnJld25pdWVyd3JlaXV2aXVyZXdpdXZpdXJld251dmV3bnZyZW51cm51bnV2cmV2dXVy
ZXJlamlyZW12cmVpam52Y3JlaXZpcmUgbnZlcml2bnJlaXZyZXZudXJlaW9yZm5mcnZvZW9p
cm9pcmVvaXJlb2lmcmVmb2llcm9pZm9pcmVvaSI7OwogCisJICAgICMgRlMgTElNSVRBVElP
TjogZjJmcyBsYWJlbCBpcyBhdCBtb3N0IDUxMiBVVEYtMTYgY2hhcnMKKwkJeCJmMmZzIikK
KwkJICAgIEZTTEFCRUw9ImdydWJfOy90ZXN0w6nkj4zkkJPkj5XQutC40YDQuNGCaXVyZXdm
Y2VuaXVld3J1ZXdudXVpcmV1cmV2dWV1cm5pZXZyZXdmbmVyZmNuZXZpcml2aW5yZXd2bmly
ZXduaXZyZXdpdXZjcmV3dm51ZXd2cnJyZXduaXVlcndyZWl1dml1cmV3aXV2aXVyZXdudXZl
d252cmVudXJudW51dnJldnV1cmVyZWppcmVtdnJlaWpudnZjcmVpdmlyZSBudmVyaXZucmVp
dnJldm51cmVpb3JmbmZydm9lb2lyb2lyZW9pcmVvaWZyZWZvaWVyb2lmb2lydmNyZWl2aXJl
IG52ZXJpdm5yZWl2cmV2bnVyZWlvcmZuZnJ2b2VvaXJvaXJlb2lyZW9pZnJlZm9pZXJvaWZv
aXJjcmVpdmlyZSBudmVyaXZucmVpdnJldm51cmVpb3JmbmZydm9lb2lyb2lyZW9pcmVvaWZy
ZWZvaWVyb2lmb2lyZW9pZm9pcSI7OworCiAJICAgICMgRlMgTElNSVRBVElPTjogZXhmYXQg
aXMgYXQgbW9zdCAxNSBVVEYtMTYgY2hhcnMKIAkJeCJleGZhdCIpCiAJCSAgICBGU0xBQkVM
PSJnw6nRgiA7L/Cvppvwr6ad8J+YgdC60LjRgCI7OwpAQCAtNTA4LDcgKzUxMiw3IEBAIGZv
ciBMT0dTRUNTSVpFIGluICQocmFuZ2UgIiRNSU5MT0dTRUNTSVpFIiAiJE1BWExPR1NFQ1NJ
WkUiIDEpOyBkbwogCSAgICAjIEZJWE1FOiBOb3Qgc3VyZSBhYm91dCBCdHJGUywgTlRGUywg
SkZTLCBBRlMsIFVERiBhbmQgU0ZTLiBDaGVjayBpdC4KIAkjIEZTIExJTUlUQVRJT046IGFz
IGZhciBhcyBJIGtub3cgdGhvc2UgRlMgZG9uJ3Qgc3RvcmUgdGhlaXIgbGFzdCBtb2RpZmlj
YXRpb24gZGF0ZS4KIAkJeCJqZnNfY2FzZWlucyIgfCB4ImpmcyIgfCB4InhmcyIgfCB4Inhm
c19jcmMiIHwgeCJidHJmcyIqIHwgeCJyZWlzZXJmc19vbGQiIHwgeCJyZWlzZXJmcyIgXAot
CQkgICAgfCB4ImJmcyIgfCB4ImFmcyIgXAorCQkgICAgfCB4ImJmcyIgfCB4ImFmcyIgfCB4
ImYyZnMiIFwKIAkJICAgIHwgeCJ0YXJmcyIgfCB4ImNwaW9fIiogfCB4Im1pbml4IiB8IHgi
bWluaXgyIiBcCiAJCSAgICB8IHgibWluaXgzIiB8IHgibnRmcyIqIHwgeCJ1ZGYiIHwgeCJz
ZnMiKikKIAkJICAgIE5PRlNUSU1FPXk7OwpAQCAtNzkyLDYgKzc5Niw4IEBAIGZvciBMT0dT
RUNTSVpFIGluICQocmFuZ2UgIiRNSU5MT0dTRUNTSVpFIiAiJE1BWExPR1NFQ1NJWkUiIDEp
OyBkbwogCQkgICAgTU9VTlRERVZJQ0U9Ii9kZXYvbWFwcGVyL2dydWJfdGVzdC10ZXN0dm9s
IgogCQkgICAgTU9VTlRGUz1leHQyCiAJCSAgICAibWtmcy5leHQyIiAtTCAiJEZTTEFCRUwi
IC1xICIke01PVU5UREVWSUNFfSIgIDs7CisJCXhmMmZzKQorCQkgICAgIm1rZnMuZjJmcyIg
LWwgIiRGU0xBQkVMIiAtcSAiJHtMT0RFVklDRVNbMF19IiA7OwogCQl4bmlsZnMyKQogCQkg
ICAgIm1rZnMubmlsZnMyIiAtTCAiJEZTTEFCRUwiIC1iICRCTEtTSVpFICAtcSAiJHtNT1VO
VERFVklDRX0iIDs7CiAJCXhleHQyX29sZCkKLS0gCjIuOS4zLndpbmRvd3MuMgoK
--------------B9D831BC3DE1EB51E6913706--

