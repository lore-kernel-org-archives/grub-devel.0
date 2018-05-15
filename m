Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fIh33-0008WU-1g
	for mharc-grub-devel@gnu.org; Tue, 15 May 2018 16:59:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45491)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sandeen@sandeen.net>) id 1fIg3H-0004L9-5b
	for grub-devel@gnu.org; Tue, 15 May 2018 15:56:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sandeen@sandeen.net>) id 1fIg3D-0003sP-04
	for grub-devel@gnu.org; Tue, 15 May 2018 15:56:03 -0400
Received: from sandeen.net ([63.231.237.45]:39154)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sandeen@sandeen.net>) id 1fIg3C-0003rz-RQ
	for grub-devel@gnu.org; Tue, 15 May 2018 15:55:58 -0400
Received: from [10.0.0.4] (liberator [10.0.0.4])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by sandeen.net (Postfix) with ESMTPSA id 65CE8F89;
	Tue, 15 May 2018 14:55:55 -0500 (CDT)
To: grub-devel@gnu.org
References: 
Subject: [GRUB PATCH] xfs: accept filesystem with sparse inodes
From: Eric Sandeen <sandeen@sandeen.net>
Cc: dkiper@net-space.pl, Peter Jones <pjones@redhat.com>,
	linux-xfs <linux-xfs@vger.kernel.org>,
	Chris Murphy <lists@colorremedies.com>
Message-ID: <ce584ae1-ee62-2dcb-9366-eb0a6df6e98e@sandeen.net>
Date: Tue, 15 May 2018 14:55:55 -0500
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.11; rv:52.0)
	Gecko/20100101 Thunderbird/52.7.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 63.231.237.45
X-Mailman-Approved-At: Tue, 15 May 2018 16:59:51 -0400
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
X-List-Received-Date: Tue, 15 May 2018 19:56:04 -0000

The sparse inode metadata format became a mkfs.xfs default in
xfsprogs-4.16.0, and such filesystems are now rejected by grub as
containing an incompatible feature.

In essence, this feature allows xfs to allocate inodes into fragmented
freespace.  (Without this feature, if xfs could not allocate contiguous
space for 64 new inodes, inode creation would fail.)

In practice, the disk format change is restricted to the inode btree,
which as far as I can tell is not used by grub.  If all you're doing
today is parsing a directory, reading an inode number, and converting
that inode number to a disk location, then ignoring this feature
should be fine, so I've added it to XFS_SB_FEAT_INCOMPAT_SUPPORTED

I did some brief testing of this patch by hacking up the regression
tests to completely fragment freespace on the test xfs filesystem, and
then write a large-ish number of inodes to consume any existing
contiguous 64-inode chunk.  This way any files the grub tests add and
traverse would be in such a fragmented inode allocation.  Tests passed,
but I'm not sure how to cleanly integrate that into the test harness.

Signed-off-by: Eric Sandeen <sandeen@redhat.com>
---

diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c
index c6031bd3f..effe9de17 100644
--- a/grub-core/fs/xfs.c
+++ b/grub-core/fs/xfs.c
@@ -79,9 +79,18 @@ GRUB_MOD_LICENSE ("GPLv3+");
  #define XFS_SB_FEAT_INCOMPAT_SPINODES   (1 << 1)        /* sparse inode chunks */
  #define XFS_SB_FEAT_INCOMPAT_META_UUID  (1 << 2)        /* metadata UUID */
  
-/* We do not currently verify metadata UUID so it is safe to read such filesystem */
+/*
+ * Directory entries with ftype are explicitly handled by grub code.
+ *
+ * We do not currently verify metadata UUID, so it is safe to read filesystems
+ * with the XFS_SB_FEAT_INCOMPAT_META_UUID feature.
+ *
+ * We do not currently read the inode btrees, so it is safe to read filesystems
+ * with the XFS_SB_FEAT_INCOMPAT_SPINODES feature.
+ */
  #define XFS_SB_FEAT_INCOMPAT_SUPPORTED \
  	(XFS_SB_FEAT_INCOMPAT_FTYPE | \
+	 XFS_SB_FEAT_INCOMPAT_SPINODES | \
  	 XFS_SB_FEAT_INCOMPAT_META_UUID)
  
  struct grub_xfs_sblock


