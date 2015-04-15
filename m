Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yibcl-0003T5-E1
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2015 00:41:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49191)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YiTUS-00011X-Ae
	for grub-devel@gnu.org; Wed, 15 Apr 2015 16:00:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YiTUL-0005bs-7j
	for grub-devel@gnu.org; Wed, 15 Apr 2015 16:00:52 -0400
Received: from nk11p03mm-asmtp001.mac.com ([17.158.232.236]:63663)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YiTUL-0005bg-2X
	for grub-devel@gnu.org; Wed, 15 Apr 2015 16:00:45 -0400
Received: from nazgul.lan (187-89-235-80.dyn.estpak.ee [80.235.89.187])
	by nk11p03mm-asmtp001.mac.com
	(Oracle Communications Messaging Server 7.0.5.35.0 64bit (built Dec 4
	2014))
	with ESMTPSA id <0NMV00IVV68C1T40@nk11p03mm-asmtp001.mac.com> for
	grub-devel@gnu.org; Wed, 15 Apr 2015 20:00:15 +0000 (GMT)
From: Toomas Soome <tsoome@me.com>
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: quoted-printable
Subject: [PATCH] added support for whole disk zfs embedding
Message-id: <05C74058-90D9-4E68-A29A-7E4C1C906F2E@me.com>
Date: Wed, 15 Apr 2015 23:00:11 +0300
To: The development of GNU GRUB <grub-devel@gnu.org>
MIME-version: 1.0 (Mac OS X Mail 8.2 \(2098\))
X-Mailer: Apple Mail (2.2098)
X-Proofpoint-Virus-Version: vendor=fsecure
	engine=2.50.10432:5.13.68,1.0.33,0.0.0000
	definitions=2015-04-15_06:2015-04-15, 2015-04-15,
	1970-01-01 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	suspectscore=2 phishscore=0 adultscore=0 bulkscore=0 classifier=spam
	adjust=0
	reason=mlx scancount=1 engine=7.0.1-1412110000
	definitions=main-1504150167
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 17.158.232.236
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 15 Apr 2015 20:00:53 -0000

hi!

well, scratch please the previous zfs related updates, sorry for =
confusion:)

anyhow, next small chunk adds support for "whole disk" (GPT partitioned) =
zpool embedding. if the disk already got BIOS boot partition, it will be =
used, if there is none, zfs partition is used and grub is embedded to =
zpool bootblock area.

rgds,
toomas

---
 grub-core/fs/zfs/zfs.c       |    2 +-
 grub-core/partmap/gpt.c      |    9 +++++++++
 include/grub/gpt_partition.h |    7 +++++++
 3 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
index 0cbb84b..2689986 100644
--- a/grub-core/fs/zfs/zfs.c
+++ b/grub-core/fs/zfs/zfs.c
@@ -4291,7 +4291,7 @@ static struct grub_fs grub_zfs_fs =3D {
 #ifdef GRUB_UTIL
   .embed =3D grub_zfs_embed,
   .reserved_first_sector =3D 1,
-  .blocklist_install =3D 0,
+  .blocklist_install =3D 1,
 #endif
   .next =3D 0
 };
diff --git a/grub-core/partmap/gpt.c b/grub-core/partmap/gpt.c
index 83bcba7..cacc8e8 100644
--- a/grub-core/partmap/gpt.c
+++ b/grub-core/partmap/gpt.c
@@ -24,6 +24,8 @@
 #include <grub/dl.h>
 #include <grub/msdos_partition.h>
 #include <grub/gpt_partition.h>
+#include <grub/zfs/zio.h>
+#include <grub/zfs/vdev_impl.h>
 #include <grub/i18n.h>
=20
 GRUB_MOD_LICENSE ("GPLv3+");
@@ -37,6 +39,7 @@ static const grub_gpt_part_type_t =
grub_gpt_partition_type_empty =3D GRUB_GPT_PARTI
=20
 #ifdef GRUB_UTIL
 static const grub_gpt_part_type_t grub_gpt_partition_type_bios_boot =3D =
GRUB_GPT_PARTITION_TYPE_BIOS_BOOT;
+static const grub_gpt_part_type_t grub_gpt_partition_type_zfs =3D =
GRUB_GPT_PARTITION_TYPE_ZFS;
 #endif
=20
 /* 512 << 7 =3D 65536 byte sectors.  */
@@ -162,6 +165,12 @@ find_usable_region (grub_disk_t disk __attribute__ =
((unused)),
       return 1;
     }
=20
+  if (! grub_memcmp (&gptdata.type, &grub_gpt_partition_type_zfs, 16))
+    {
+      ctx->start =3D p->start + (VDEV_BOOT_OFFSET >> =
GRUB_DISK_SECTOR_BITS);
+      ctx->len =3D (VDEV_BOOT_SIZE >> GRUB_DISK_SECTOR_BITS);
+      return 1;
+    }
   return 0;
 }
=20
diff --git a/include/grub/gpt_partition.h b/include/grub/gpt_partition.h
index 1b32f67..04c9f97 100644
--- a/include/grub/gpt_partition.h
+++ b/include/grub/gpt_partition.h
@@ -50,6 +50,13 @@ typedef struct grub_gpt_part_type =
grub_gpt_part_type_t;
 	{ 0x85, 0xD2, 0xE1, 0xE9, 0x04, 0x34, 0xCF, 0xB3 }	\
   }
=20
+#define GRUB_GPT_PARTITION_TYPE_ZFS \
+  { grub_cpu_to_le32_compile_time (0x6A898CC3U),\
+      grub_cpu_to_le16_compile_time (0x1DD2), \
+      grub_cpu_to_le16_compile_time (0x11B2),	       \
+	{ 0x99, 0xA6, 0x08, 0x00, 0x20, 0x73, 0x66, 0x31 }	\
+  }
+
 struct grub_gpt_header
 {
   grub_uint8_t magic[8];
--=20
1.7.9.2


