Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mUJWB-0000d4-LE
	for mharc-grub-devel@gnu.org; Sat, 25 Sep 2021 22:03:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38360)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kees@ubuntu.com>) id 1mUJW9-0000ct-J0
 for grub-devel@gnu.org; Sat, 25 Sep 2021 22:03:49 -0400
Received: from mta.outflux.net ([2001:19d0:2:6:c0de:0:736d:7471]:51585
 helo=smtp.outflux.net)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kees@ubuntu.com>) id 1mUJW6-0005eq-VS
 for grub-devel@gnu.org; Sat, 25 Sep 2021 22:03:49 -0400
Received: from www.outflux.net (serenity.outflux.net [10.2.0.2])
 by vinyl.outflux.net (8.15.2/8.15.2/Debian-10) with ESMTPS id 18Q23fAq012259
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
 Sat, 25 Sep 2021 19:03:41 -0700
Authentication-Results: vinyl.outflux.net; dkim=none; dkim-atps=neutral
From: kees@ubuntu.com
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: kees@ubuntu.com, Petr Vorel <pvorel@suse.cz>, grub-devel@gnu.org
Subject: [PATCH] osdep/linux: Fix md array device enumeration
Date: Sat, 25 Sep 2021 19:03:35 -0700
Message-Id: <20210926020335.2346634-1-kees@ubuntu.com>
X-Mailer: git-send-email 2.30.2
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3444; i=keescook@chromium.org;
 h=from:subject; bh=ZdABC4auhyZEuKYeXzc73B7OFAHC54y+hXpETJkl5fQ=;
 b=owEBbQKS/ZANAwAKAYly9N/cbcAmAcsmYgBhT9T2m9UMeR/AaDTP/35KJ72ZEGB9JHa4NCIgJsNn
 ZMr6CGWJAjMEAAEKAB0WIQSlw/aPIp3WD3I+bhOJcvTf3G3AJgUCYU/U9gAKCRCJcvTf3G3AJqHpD/
 9lj4/FQjTkv0BKZOOArTQMWPEGH55je5aEukLC94A4t3xNfUoIuTpeVnNdrQeKf3rmfZnmiv7inbmz
 8XFHWs26bbZCuDNtd/AkWl6OTFOKvCPCCHl8fUsMaBK4+j6BsyN/ecN6UF0WQBfIiZ+ISwFgZwzfr8
 px4gOyVzq+q1jwMfc7KvI07+q2FyLVJoQVyF/CS0XfzQRjdgExn0HyUCLGjDW+hZ0MQg3AGb0e8HEE
 3BfxjI+OsD9z6bD6jMyJ27kHHeau27BXmtU7BQk+ygM4Pd2jxcjoGsMH2pz5BCz2dtfxQ7fpC9F/dS
 eCudjhAoGbg9ZeMwrQR5JIGzEGbbDtgeprJ1mQLM+PnZNj/l/pqFIZv0jc7f3BcjSasG9bxtcf3c4N
 kYP6BDVGDqNCmlDuyt4tuGkkB9BKrs/REv+8q5bQPnkCl9iVCy3x93rLKyyYKwF/KGfdbURGfGUJaF
 V3xee6OGon3lzUtKTaMDOBSzINVCcjS3YtugXKf7JIe0SRsD0VQGrbBHt1YjuK0HBqgSWYhUGbMa8B
 TSynAwvzBfa7YaPZ2tli8cw7acxMwisyHuof0hkgv+rdeBca0knMm82OhkeBtTgds1xoCfbSukavm+
 exbd+KZr/ep5+mxs7sdbh32n2blynZ1TBk/1DrYfe39o2BxxFNHbCmD!
 x/bcQ==
X-Developer-Key: i=keescook@chromium.org; a=openpgp;
 fpr=A5C3F68F229DD60F723E6E138972F4DFDC6DC026
Content-Transfer-Encoding: 8bit
X-MIMEDefang-Filter: outflux$Revision: 1.316 $
X-HELO: www.outflux.net
X-Scanned-By: MIMEDefang 2.83
Received-SPF: none client-ip=2001:19d0:2:6:c0de:0:736d:7471;
 envelope-from=kees@ubuntu.com; helo=smtp.outflux.net
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, FORGED_SPF_HELO=1,
 KHOP_HELO_FCRDNS=0.398, SPF_HELO_PASS=-0.001,
 SPF_NONE=0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Sun, 26 Sep 2021 02:03:49 -0000

From: Kees Cook <kees@ubuntu.com>

GET_ARRAY_INFO's info.nr_disks does not map to GET_DISK_INFO's
disk.number, which is an internal kernel index. If an array has had drives
added, removed, etc, there may be gaps in GET_DISK_INFO's results. But
since the consumer of devicelist cannot tolerate gaps (it expects to walk
a NULL-terminated list of device name strings), the devicelist index (j)
must be tracked separately from the disk.number index (i). But grub
wants to only examine active (i.e. present and non-failed) disks, so how
many disks are left to be queried must be also separately tracked
(remaining).

Fixes: 49de079bbe1c ("... (grub_util_raid_getmembers): Handle "removed" disks")
Fixes: 2b00217369ac ("... Added support for RAID and LVM")
Fixes: https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1912043
Fixes: https://savannah.gnu.org/bugs/index.php?59887
Signed-off-by: Kees Cook <kees@ubuntu.com>
---
Hi, this is a resend. Petr reviewed an earlier version back in Jan[1],
but given the changes[2] I didn't want to assume that still stood. :)
Regardless, I'd still like to see this merged so I don't have to
trip over this bug again. ;)
[1] https://lists.gnu.org/archive/html/grub-devel/2021-01/msg00040.html
[2] https://lists.gnu.org/archive/html/grub-devel/2021-01/msg00030.html
---
 grub-core/osdep/linux/getroot.c | 27 +++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/grub-core/osdep/linux/getroot.c b/grub-core/osdep/linux/getroot.c
index cd588588eecf..a359d749fef5 100644
--- a/grub-core/osdep/linux/getroot.c
+++ b/grub-core/osdep/linux/getroot.c
@@ -130,10 +130,18 @@ struct mountinfo_entry
   char fstype[ESCAPED_PATH_MAX + 1], device[ESCAPED_PATH_MAX + 1];
 };
 
+/* GET_DISK_INFO nr_disks (total count) does not map to disk.number,
+   which is an internal kernel index. Instead, do what mdadm does
+   and keep scanning until we find enough valid disks. The limit is
+   copied from there, which notes that it is sufficiently high given
+   that the on-disk metadata for v1.x can only support 1920.  */
+#define MD_MAX_DISKS       4096
+
 static char **
 grub_util_raid_getmembers (const char *name, int bootable)
 {
   int fd, ret, i, j;
+  int remaining;
   char **devicelist;
   mdu_version_t version;
   mdu_array_info_t info;
@@ -165,22 +173,25 @@ grub_util_raid_getmembers (const char *name, int bootable)
 
   devicelist = xcalloc (info.nr_disks + 1, sizeof (char *));
 
-  for (i = 0, j = 0; j < info.nr_disks; i++)
+  remaining = info.nr_disks;
+  for (i = 0, j = 0; i < MD_MAX_DISKS && remaining > 0; i++)
     {
       disk.number = i;
       ret = ioctl (fd, GET_DISK_INFO, &disk);
       if (ret != 0)
 	grub_util_error (_("ioctl GET_DISK_INFO error: %s"), strerror (errno));
-      
+
+      /* Skip empty slot: MD_DISK_REMOVED slots don't count toward nr_disks. */
       if (disk.state & (1 << MD_DISK_REMOVED))
 	continue;
+      remaining--;
 
-      if (disk.state & (1 << MD_DISK_ACTIVE))
-	devicelist[j] = grub_find_device (NULL,
-					  makedev (disk.major, disk.minor));
-      else
-	devicelist[j] = NULL;
-      j++;
+      /* Only examine disks that are actively participating in the array. */
+      if (!(disk.state & (1 << MD_DISK_ACTIVE)))
+	continue;
+
+      devicelist[j++] = grub_find_device (NULL, makedev (disk.major,
+							 disk.minor));
     }
 
   devicelist[j] = NULL;
-- 
2.30.2


