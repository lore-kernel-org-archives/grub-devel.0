Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YikGa-0007dR-Fa
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2015 09:55:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34571)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YicIX-0007b4-V9
	for grub-devel@gnu.org; Thu, 16 Apr 2015 01:25:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YicIU-00074L-Pq
	for grub-devel@gnu.org; Thu, 16 Apr 2015 01:25:09 -0400
Received: from nk11p03mm-asmtpout001.mac.com ([17.158.232.236]:43595
	helo=nk11p03mm-asmtp001.mac.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YicIU-00073P-LN
	for grub-devel@gnu.org; Thu, 16 Apr 2015 01:25:06 -0400
Received: from nazgul.lan (187-89-235-80.dyn.estpak.ee [80.235.89.187])
	by nk11p03mm-asmtp001.mac.com
	(Oracle Communications Messaging Server 7.0.5.35.0 64bit (built Dec 4
	2014))
	with ESMTPSA id <0NMV00CD9WD3U620@nk11p03mm-asmtp001.mac.com> for
	grub-devel@gnu.org; Thu, 16 Apr 2015 05:24:42 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure
	engine=2.50.10432:5.13.68,1.0.33,0.0.0000
	definitions=2015-04-16_03:2015-04-15, 2015-04-16,
	1970-01-01 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	suspectscore=8 phishscore=0 adultscore=0 bulkscore=0 classifier=spam
	adjust=0
	reason=mlx scancount=1 engine=7.0.1-1412110000
	definitions=main-1504160049
From: Toomas Soome <tsoome@me.com>
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: quoted-printable
Subject: [PATCH 5/5] zfs extensible_dataset and large_blocks feature support
Message-id: <D4DEDCE6-A44A-4EBE-8ECB-DC5BA807D103@me.com>
Date: Thu, 16 Apr 2015 08:24:38 +0300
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
X-List-Received-Date: Thu, 16 Apr 2015 05:25:11 -0000


---
 grub-core/fs/zfs/zfs.c |   18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
index da44131..4a542e0 100644
--- a/grub-core/fs/zfs/zfs.c
+++ b/grub-core/fs/zfs/zfs.c
@@ -283,6 +283,8 @@ static const char *spa_feature_names[] =3D {
   "org.illumos:lz4_compress",
   "com.delphix:hole_birth",
   "com.delphix:embedded_data",
+  "com.delphix:extensible_dataset",
+  "org.open-zfs:large_blocks",
   NULL
 };
=20
@@ -3080,7 +3082,7 @@ get_filesystem_dnode (dnode_end_t * mosmdn, char =
*fsname,
=20
   grub_dprintf ("zfs", "alive\n");
=20
-  err =3D dnode_get (mosmdn, objnum, DMU_OT_DSL_DIR, mdn, data);
+  err =3D dnode_get (mosmdn, objnum, 0, mdn, data);
   if (err)
     return err;
=20
@@ -3113,7 +3115,7 @@ get_filesystem_dnode (dnode_end_t * mosmdn, char =
*fsname,
       if (err)
 	return err;
=20
-      err =3D dnode_get (mosmdn, objnum, DMU_OT_DSL_DIR, mdn, data);
+      err =3D dnode_get (mosmdn, objnum, 0, mdn, data);
       if (err)
 	return err;
=20
@@ -3268,8 +3270,7 @@ dnode_get_fullpath (const char *fullpath, struct =
subvolume *subvol,
=20
   grub_dprintf ("zfs", "endian =3D %d\n", subvol->mdn.endian);
=20
-  err =3D dnode_get (&(data->mos), headobj, DMU_OT_DSL_DATASET, =
&subvol->mdn,
-		   data);
+  err =3D dnode_get (&(data->mos), headobj, 0, &subvol->mdn, data);
   if (err)
     {
       grub_free (fsname);
@@ -3665,8 +3666,11 @@ zfs_mount (grub_device_t dev)
   if (ub->ub_version >=3D SPA_VERSION_FEATURES &&
       check_mos_features(&((objset_phys_t *) =
osp)->os_meta_dnode,ub_endian,
 			 data) !=3D 0)
-    return NULL;
-=09
+    {
+      grub_error (GRUB_ERR_BAD_FS, "Unsupported features in pool");
+      return NULL;
+    }
+
   /* Got the MOS. Save it at the memory addr MOS. */
   grub_memmove (&(data->mos.dn), &((objset_phys_t *) =
osp)->os_meta_dnode,
 		DNODE_SIZE);
@@ -3963,7 +3967,7 @@ fill_fs_info (struct grub_dirhook_info *info,
     {
       headobj =3D grub_zfs_to_cpu64 (((dsl_dir_phys_t *) DN_BONUS =
(&mdn.dn))->dd_head_dataset_obj, mdn.endian);
=20
-      err =3D dnode_get (&(data->mos), headobj, DMU_OT_DSL_DATASET, =
&mdn, data);
+      err =3D dnode_get (&(data->mos), headobj, 0, &mdn, data);
       if (err)
 	{
 	  grub_dprintf ("zfs", "failed here\n");
--=20
1.7.9.2


