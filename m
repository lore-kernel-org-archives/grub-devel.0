Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YikGa-0007d4-3E
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2015 09:55:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34248)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YicFn-0006iy-CR
	for grub-devel@gnu.org; Thu, 16 Apr 2015 01:22:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YicFk-0006Fk-6h
	for grub-devel@gnu.org; Thu, 16 Apr 2015 01:22:19 -0400
Received: from nk11p03mm-asmtpout001.mac.com ([17.158.232.236]:39443
	helo=nk11p03mm-asmtp001.mac.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YicFk-0006FY-15
	for grub-devel@gnu.org; Thu, 16 Apr 2015 01:22:16 -0400
Received: from nazgul.lan (187-89-235-80.dyn.estpak.ee [80.235.89.187])
	by nk11p03mm-asmtp001.mac.com
	(Oracle Communications Messaging Server 7.0.5.35.0 64bit (built Dec 4
	2014))
	with ESMTPSA id <0NMV00C32W8WU620@nk11p03mm-asmtp001.mac.com> for
	grub-devel@gnu.org; Thu, 16 Apr 2015 05:22:11 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure
	engine=2.50.10432:5.13.68,1.0.33,0.0.0000
	definitions=2015-04-16_03:2015-04-15, 2015-04-16,
	1970-01-01 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	suspectscore=2 phishscore=0 adultscore=0 bulkscore=0 classifier=spam
	adjust=0
	reason=mlx scancount=1 engine=7.0.1-1412110000
	definitions=main-1504160049
From: Toomas Soome <tsoome@me.com>
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: quoted-printable
Subject: [PATCH 3/5] zfs com.delphix:hole_birth feature support
Message-id: <35A91AA4-73E2-46D7-8E86-3323C3299DD1@me.com>
Date: Thu, 16 Apr 2015 08:22:08 +0300
To: The development of GNU GRUB <grub-devel@gnu.org>
MIME-version: 1.0 (Mac OS X Mail 8.2 \(2098\))
X-Mailer: Apple Mail (2.2098)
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
X-List-Received-Date: Thu, 16 Apr 2015 05:22:20 -0000


---
 grub-core/fs/zfs/zfs.c |    6 ++++--
 include/grub/zfs/spa.h |    4 +++-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
index 2689986..a731c3d 100644
--- a/grub-core/fs/zfs/zfs.c
+++ b/grub-core/fs/zfs/zfs.c
@@ -280,7 +280,9 @@ grub_crypto_cipher_handle_t (*grub_zfs_load_key) =
(const struct grub_zfs_key *key
  */
 #define MAX_SUPPORTED_FEATURE_STRLEN 50
 static const char *spa_feature_names[] =3D {
-  "org.illumos:lz4_compress",NULL
+  "org.illumos:lz4_compress",
+  "com.delphix:hole_birth",
+  NULL
 };
=20
 static int
@@ -1751,7 +1753,7 @@ zio_read_gang (blkptr_t * bp, grub_zfs_endian_t =
endian, dva_t * dva, void *buf,
=20
   for (i =3D 0; i < SPA_GBH_NBLKPTRS; i++)
     {
-      if (zio_gb->zg_blkptr[i].blk_birth =3D=3D 0)
+      if (BP_IS_HOLE(&zio_gb->zg_blkptr[i]))
 	continue;
=20
       err =3D zio_read_data (&zio_gb->zg_blkptr[i], endian, buf, data);
diff --git a/include/grub/zfs/spa.h b/include/grub/zfs/spa.h
index 7edb8ab..df43b6b 100644
--- a/include/grub/zfs/spa.h
+++ b/include/grub/zfs/spa.h
@@ -279,7 +279,9 @@ typedef struct blkptr {
=20
 #define	BP_IDENTITY(bp)		(&(bp)->blk_dva[0])
 #define	BP_IS_GANG(bp)		DVA_GET_GANG(BP_IDENTITY(bp))
-#define	BP_IS_HOLE(bp)		((bp)->blk_birth =3D=3D 0)
+#define	DVA_IS_EMPTY(dva)	((dva)->dva_word[0] =3D=3D 0ULL =
&& \
+				(dva)->dva_word[1] =3D=3D 0ULL)
+#define	BP_IS_HOLE(bp)		DVA_IS_EMPTY(BP_IDENTITY(bp))
=20
 /* BP_IS_RAIDZ(bp) assumes no block compression */
 #define	BP_IS_RAIDZ(bp)		=
(DVA_GET_ASIZE(&(bp)->blk_dva[0]) > \
--=20
1.7.9.2


