Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iRf8d-0008UL-Sk
	for mharc-grub-devel@gnu.org; Mon, 04 Nov 2019 11:23:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:52020)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dave@twin.jikos.cz>) id 1iRf8a-0008SG-Qv
 for grub-devel@gnu.org; Mon, 04 Nov 2019 11:23:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dave@twin.jikos.cz>) id 1iRf8Z-0006Vn-L2
 for grub-devel@gnu.org; Mon, 04 Nov 2019 11:23:28 -0500
Received: from twin.jikos.cz ([91.219.245.39]:39012)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <dave@twin.jikos.cz>) id 1iRf8Z-0006VQ-Ak
 for grub-devel@gnu.org; Mon, 04 Nov 2019 11:23:27 -0500
Received: from twin.jikos.cz (dave@[127.0.0.1])
 by twin.jikos.cz (8.13.6/8.13.6) with ESMTP id xA4GNMXL011921
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
 Mon, 4 Nov 2019 17:23:23 +0100
Received: (from dave@localhost)
 by twin.jikos.cz (8.13.6/8.13.6/Submit) id xA4GNMnS011920;
 Mon, 4 Nov 2019 17:23:22 +0100
Date: Mon, 4 Nov 2019 17:23:22 +0100
From: David Sterba <dave@jikos.cz>
To: grub-devel@gnu.org
Subject: [PATCH 1/1] btrfs: add support for new raid1c34 profiles
Message-ID: <b69361bef0534a348a498ea51d655b02fcf4a550.1572879417.git.dsterba@suse.com>
Reply-To: dave@jikos.cz
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1572879417.git.dsterba@suse.com>
User-Agent: Mutt/1.4.2.2i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x [fuzzy]
X-Received-From: 91.219.245.39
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
X-List-Received-Date: Mon, 04 Nov 2019 16:23:30 -0000

There are new 3- and 4-copy variants of RAID1, estimated to be merged to
kernel 5.5. Add the two new profiles to the list of recognized ones. As
this builds on the same code as RAID1, only the redundancy level needs
to be adjusted, the rest is done by the existing code.

Signed-off-by: David Sterba <dsterba@suse.com>
---
 grub-core/fs/btrfs.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index 48bd3d04a5e6..66e301b3f13c 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -136,6 +136,8 @@ struct grub_btrfs_chunk_item
 #define GRUB_BTRFS_CHUNK_TYPE_RAID10        0x40
 #define GRUB_BTRFS_CHUNK_TYPE_RAID5         0x80
 #define GRUB_BTRFS_CHUNK_TYPE_RAID6         0x100
+#define GRUB_BTRFS_CHUNK_TYPE_RAID1C3       0x200
+#define GRUB_BTRFS_CHUNK_TYPE_RAID1C4       0x400
   grub_uint8_t dummy2[0xc];
   grub_uint16_t nstripes;
   grub_uint16_t nsubstripes;
@@ -964,14 +966,20 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 	      csize = (stripen + 1) * stripe_length - off;
 	      break;
 	    }
+	  case GRUB_BTRFS_CHUNK_TYPE_RAID1C4:
+	    redundancy++;
+	    /* fall through */
+	  case GRUB_BTRFS_CHUNK_TYPE_RAID1C3:
+	    redundancy++;
+	    /* fall through */
 	  case GRUB_BTRFS_CHUNK_TYPE_DUPLICATED:
 	  case GRUB_BTRFS_CHUNK_TYPE_RAID1:
 	    {
-	      grub_dprintf ("btrfs", "RAID1\n");
+	      redundancy++;
+	      grub_dprintf ("btrfs", "RAID1 (copies: %d)\n", redundancy);
 	      stripen = 0;
 	      stripe_offset = off;
 	      csize = grub_le_to_cpu64 (chunk->size) - off;
-	      redundancy = 2;
 	      break;
 	    }
 	  case GRUB_BTRFS_CHUNK_TYPE_RAID0:
-- 
2.23.0


