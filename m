Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K6gCk-0002DA-3k
	for mharc-grub-devel@gnu.org; Thu, 12 Jun 2008 02:22:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K6gCh-0002BV-QM
	for grub-devel@gnu.org; Thu, 12 Jun 2008 02:22:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K6gCe-00026l-04
	for grub-devel@gnu.org; Thu, 12 Jun 2008 02:22:35 -0400
Received: from [199.232.76.173] (port=40540 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K6gCd-00026U-Ok
	for grub-devel@gnu.org; Thu, 12 Jun 2008 02:22:31 -0400
Received: from c60.cesmail.net ([216.154.195.49]:51880)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1K6gCd-0001u6-Te
	for grub-devel@gnu.org; Thu, 12 Jun 2008 02:22:32 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 12 Jun 2008 02:22:23 -0400
Received: from pool-71-175-119-254.phlapa.east.verizon.net
	(pool-71-175-119-254.phlapa.east.verizon.net [71.175.119.254]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Thu, 12 Jun 2008
	02:22:23 -0400
Message-ID: <20080612022223.4xwra53cw0go0s8w-cebfxv@webmail.spamcop.net>
Date: Thu, 12 Jun 2008 02:22:23 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <20080604233536.GA21711@thorin>
	<ca0f59980806080449q1982d4f6r7d3f89b9abae9ac@mail.gmail.com>
	<1212950530.8619.7.camel@dv>
	<ca0f59980806081157v1d6fd59ducd9998c52a2196bc@mail.gmail.com>
	<1212975838.3863.35.camel@dv>
	<ca0f59980806091130n679c5d6av7301ccc738d92699@mail.gmail.com>
	<ca0f59980806100016k4f1307a9y16a260aab94a7887@mail.gmail.com>
	<1213122389.2348.21.camel@dv>
	<ca0f59980806101151m34dcd9a0pd575051d6f01398e@mail.gmail.com>
	<1213138695.2345.4.camel@dv>
	<ca0f59980806102225i3cd88ef2o7369981219e2f117@mail.gmail.com>
In-Reply-To: <ca0f59980806102225i3cd88ef2o7369981219e2f117@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="=_549oe28yp3mn"
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] biosdisk / open_device() messing up offsets
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 12 Jun 2008 06:22:36 -0000

This message is in MIME format.

--=_549oe28yp3mn
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit

Quoting Bean <bean123ch@gmail.com>:

> This should be all right, but we need to move the journal support from
> fshelp.c to disk.c, anyone objects ?

I've converted ext2.c.  The patch is attached.  The interface should  
be OK for reiserfs.  It looks like the call to grub_fshelp_map_block()  
from grub_ext2_read_inode() was also wrong.  I'm afraid there are some  
wrong places in reiserfs as well.

I would like to commit the patch as soon as possible.  It's a serious  
issue, and we don't want to scare away potential testers and  
contributors.

ChangeLog:
         * fs/fshelp.c (grub_fshelp_read): New function.  Implement linear
         disk read with journal translation.
         * fs/ext2.c: Use grub_fshelp_read() instead of grub_disk_read().
         * include/grub/fshelp.h: Declare grub_fshelp_read().

-- 
Regards,
Pavel Roskin


--=_549oe28yp3mn
Content-Type: text/plain;
	charset=UTF-8;
	name="01-ext2-blockread.patch"
Content-Disposition: attachment;
	filename="01-ext2-blockread.patch"
Content-Transfer-Encoding: quoted-printable

diff --git a/fs/ext2.c b/fs/ext2.c
index ffe9e33..999bd80 100644
--- a/fs/ext2.c
+++ b/fs/ext2.c
@@ -257,12 +257,11 @@ inline static grub_err_t
 grub_ext2_blockgroup (struct grub_ext2_data *data, int group,=20
 =09=09      struct grub_ext2_block_group *blkgrp)
 {
-  return grub_disk_read (data->disk,
-=09=09=09 (grub_fshelp_map_block (data->journal,
-                                                 grub_le_to_cpu32 (data->sb=
lock.first_data_block) + 1)
-=09=09=09  << LOG2_EXT2_BLOCK_SIZE (data)),
-=09=09=09 group * sizeof (struct grub_ext2_block_group),=20
-=09=09=09 sizeof (struct grub_ext2_block_group), (char *) blkgrp);
+  return grub_fshelp_read (data->disk, data->journal,
+=09=09=09   grub_le_to_cpu32 (data->sblock.first_data_block) + 1,
+=09=09=09   group * sizeof (struct grub_ext2_block_group),
+=09=09=09   sizeof (struct grub_ext2_block_group),
+=09=09=09   (char *) blkgrp, LOG2_EXT2_BLOCK_SIZE (data));
 }
=20
=20
@@ -283,11 +282,9 @@ grub_ext2_read_block (grub_fshelp_node_t node, grub_dis=
k_addr_t fileblock)
     {
       grub_uint32_t indir[blksz / 4];
=20
-      if (grub_disk_read (data->disk,=20
-=09=09=09  grub_fshelp_map_block(data->journal,
-                                                grub_le_to_cpu32 (inode->bl=
ocks.indir_block))
-=09=09=09  << log2_blksz,
-=09=09=09  0, blksz, (char *) indir))
+      if (grub_fshelp_read (data->disk, data->journal,
+=09=09=09    grub_le_to_cpu32 (inode->blocks.indir_block),
+=09=09=09    0, blksz, (char *) indir, log2_blksz))
 =09return grub_errno;
 =09 =20
       blknr =3D grub_le_to_cpu32 (indir[fileblock - INDIRECT_BLOCKS]);
@@ -300,18 +297,14 @@ grub_ext2_read_block (grub_fshelp_node_t node, grub_di=
sk_addr_t fileblock)
 =09=09=09=09=09 + blksz / 4);
       grub_uint32_t indir[blksz / 4];
=20
-      if (grub_disk_read (data->disk,=20
-=09=09=09  grub_fshelp_map_block(data->journal,
-                                                grub_le_to_cpu32 (inode->bl=
ocks.double_indir_block))
-=09=09=09  << log2_blksz,
-=09=09=09  0, blksz, (char *) indir))
+      if (grub_fshelp_read (data->disk, data->journal,
+=09=09=09    grub_le_to_cpu32 (inode->blocks.double_indir_block),
+=09=09=09    0, blksz, (char *) indir, log2_blksz))
 =09return grub_errno;
=20
-      if (grub_disk_read (data->disk,
-=09=09=09  grub_fshelp_map_block(data->journal,
-                                                grub_le_to_cpu32 (indir[rbl=
ock / perblock]))
-=09=09=09  << log2_blksz,
-=09=09=09  0, blksz, (char *) indir))
+      if (grub_fshelp_read (data->disk, data->journal,
+=09=09=09    grub_le_to_cpu32 (indir[rblock / perblock]),
+=09=09=09    0, blksz, (char *) indir, log2_blksz))
 =09return grub_errno;
=20
      =20
@@ -372,12 +365,11 @@ grub_ext2_read_inode (struct grub_ext2_data *data,
     % inodes_per_block;
  =20
   /* Read the inode.  */
-  if (grub_disk_read (data->disk,=20
-=09=09      grub_fshelp_map_block(data->journal,
-                                            grub_le_to_cpu32 (blkgrp.inode_=
table_id) + blkno)
-                      << LOG2_EXT2_BLOCK_SIZE (data),
-=09=09      EXT2_INODE_SIZE (data) * blkoff,
-=09=09      sizeof (struct grub_ext2_inode), (char *) inode))
+  if (grub_fshelp_read (data->disk, data->journal,
+=09=09=09grub_le_to_cpu32 (blkgrp.inode_table_id) + blkno,
+=09=09=09EXT2_INODE_SIZE (data) * blkoff,
+=09=09=09sizeof (struct grub_ext2_inode), (char *) inode,
+=09=09=09LOG2_EXT2_BLOCK_SIZE (data)))
     return grub_errno;
  =20
   return 0;
diff --git a/fs/fshelp.c b/fs/fshelp.c
index faec1f7..52131b0 100644
--- a/fs/fshelp.c
+++ b/fs/fshelp.c
@@ -215,6 +215,45 @@ grub_fshelp_find_file (const char *path, grub_fshelp_no=
de_t rootnode,
 }
=20
=20
+/* Read LEN bytes from the block BLOCK on disk DISK into the buffer BUF,
+   beginning with the block POS.  Apply mappings from LOG.  The blocks
+   have a size of LOG2BLOCKSIZE (in log2).  */
+grub_err_t grub_fshelp_read (grub_disk_t disk, grub_fshelp_journal_t log,
+=09=09=09     grub_disk_addr_t block, grub_off_t pos,
+=09=09=09     grub_size_t len, char *buf, int log2blocksize)
+{
+  grub_off_t relblk;
+
+  relblk =3D pos >> (log2blocksize + GRUB_DISK_SECTOR_BITS);
+  block +=3D relblk;
+  pos -=3D relblk << (log2blocksize + GRUB_DISK_SECTOR_BITS);
+
+  while (len > 0)
+    {
+      grub_err_t ret;
+      grub_size_t size;
+
+      size =3D (GRUB_DISK_SECTOR_SIZE << log2blocksize) - pos;
+      if (size > len)
+=09size =3D len;
+
+      ret =3D grub_disk_read (disk,
+=09=09=09    grub_fshelp_map_block (log, block) << log2blocksize,
+=09=09=09    pos, size, buf);
+
+      if (ret)
+=09return ret;
+
+      block++;
+      pos =3D 0;
+      buf +=3D size;
+      len -=3D size;
+    }
+
+  return 0;
+}
+
+
 /* Read LEN bytes from the file NODE on disk DISK into the buffer BUF,
    beginning with the block POS.  READ_HOOK should be set before
    reading a block from the file.  GET_BLOCK is used to translate file
diff --git a/include/grub/fshelp.h b/include/grub/fshelp.h
index 0120cbf..847f78e 100644
--- a/include/grub/fshelp.h
+++ b/include/grub/fshelp.h
@@ -84,6 +84,15 @@ EXPORT_FUNC(grub_fshelp_find_file) (const char *path,
 =09=09=09=09    enum grub_fshelp_filetype expect);
=20
=20
+/* Read LEN bytes from the block BLOCK on disk DISK into the buffer BUF,
+   beginning with the block POS.  Apply mappings from LOG.  The blocks
+   have a size of LOG2BLOCKSIZE (in log2).  */
+grub_err_t
+EXPORT_FUNC(grub_fshelp_read) (grub_disk_t disk, grub_fshelp_journal_t log,
+=09=09=09       grub_disk_addr_t block, grub_off_t pos,
+=09=09=09       grub_size_t len, char *buf, int log2blocksize);
+
+
 /* Read LEN bytes from the file NODE on disk DISK into the buffer BUF,
    beginning with the block POS.  READ_HOOK should be set before
    reading a block from the file.  GET_BLOCK is used to translate file

--=_549oe28yp3mn--


