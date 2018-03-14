Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ew2yS-0001F8-8O
	for mharc-grub-devel@gnu.org; Wed, 14 Mar 2018 05:45:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35587)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <grub@jelmail.com>) id 1ew2yP-0001Ch-Jv
	for grub-devel@gnu.org; Wed, 14 Mar 2018 05:45:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <grub@jelmail.com>) id 1ew2yO-0001yU-LA
	for grub-devel@gnu.org; Wed, 14 Mar 2018 05:45:29 -0400
Received: from johnlane.plus.com ([212.159.104.145]:58321
	helo=sodium.amajohn.co.uk)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <grub@jelmail.com>) id 1ew2yO-0001vQ-Ay
	for grub-devel@gnu.org; Wed, 14 Mar 2018 05:45:28 -0400
Received: by sodium.amajohn.co.uk (Postfix, from userid 1000)
	id 84C40AF9; Wed, 14 Mar 2018 09:45:09 +0000 (GMT)
Received: from hydrogen.lan (hydrogen.amajohn.co.uk [10.0.200.1])
	by sodium.amajohn.co.uk (Postfix) with ESMTPSA id 2E39FADE;
	Wed, 14 Mar 2018 09:45:06 +0000 (GMT)
From: John Lane <grub@jelmail.com>
To: grub-devel@gnu.org
Cc: Paul Gideon Dann <pdgiddie@gmail.com>
Subject: [PATCH 7/7] Add support for using a whole device as a keyfile
Date: Wed, 14 Mar 2018 09:45:04 +0000
Message-Id: <20180314094504.6177-7-grub@jelmail.com>
X-Mailer: git-send-email 2.16.2
In-Reply-To: <20180314094504.6177-1-grub@jelmail.com>
References: <20180314094504.6177-1-grub@jelmail.com>
X-Outbound-Checked: Yes
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 212.159.104.145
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
X-List-Received-Date: Wed, 14 Mar 2018 09:45:30 -0000

From: Paul Gideon Dann <pdgiddie@gmail.com>

---
 grub-core/disk/cryptodisk.c | 86 +++++++++++++++++++++++++++++++++++----------
 1 file changed, 68 insertions(+), 18 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index 6fc2c23aa..a8937e5e3 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -1032,26 +1032,76 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
       else
         {
           keyfile_offset = state[5].set ? grub_strtoul (state[5].arg, 0, 0) : 0;
-          keyfile_size = requested_keyfile_size ? requested_keyfile_size : \
-		                             GRUB_CRYPTODISK_MAX_KEYFILE_SIZE;
-
-          keyfile = grub_file_open (state[4].arg);
-          if (!keyfile)
-            grub_printf (N_("Unable to open key file %s\n"), state[4].arg);
-          else if (grub_file_seek (keyfile, keyfile_offset) == (grub_off_t)-1)
-            grub_printf (N_("Unable to seek to offset %d in key file\n"), keyfile_offset);
-          else
+
+          if (grub_strchr (state[4].arg, '/'))
             {
-              keyfile_size = grub_file_read (keyfile, keyfile_buffer, keyfile_size);
-              if (keyfile_size == (grub_size_t)-1)
-                 grub_printf (N_("Error reading key file\n"));
-	      else if (requested_keyfile_size && (keyfile_size != requested_keyfile_size))
-                 grub_printf (N_("Cannot read %llu bytes for key file (read %llu bytes)\n"),
-                                                (unsigned long long) requested_keyfile_size,
-						(unsigned long long) keyfile_size);
+              keyfile_size = requested_keyfile_size ? requested_keyfile_size : \
+                                                 GRUB_CRYPTODISK_MAX_KEYFILE_SIZE;
+              keyfile = grub_file_open (state[4].arg);
+              if (!keyfile)
+                grub_printf (N_("Unable to open key file %s\n"), state[4].arg);
+              else if (grub_file_seek (keyfile, keyfile_offset) == (grub_off_t)-1)
+                grub_printf (N_("Unable to seek to offset %d in key file\n"), keyfile_offset);
               else
-                key = keyfile_buffer;
-	    }
+                {
+                  keyfile_size = grub_file_read (keyfile, keyfile_buffer, keyfile_size);
+                  if (keyfile_size == (grub_size_t)-1)
+                     grub_printf (N_("Error reading key file\n"));
+                  else if (requested_keyfile_size && (keyfile_size != requested_keyfile_size))
+                     grub_printf (N_("Cannot read %llu bytes for key file (read %llu bytes)\n"),
+                                                    (unsigned long long) requested_keyfile_size,
+                                                    (unsigned long long) keyfile_size);
+                  else
+                    key = keyfile_buffer;
+                }
+            }
+          else
+            {
+              grub_disk_t keydisk;
+              char* keydisk_name;
+              grub_err_t err;
+              grub_uint64_t total_sectors;
+
+              keydisk_name = grub_file_get_device_name(state[4].arg);
+              keydisk = grub_disk_open (keydisk_name);
+              if (!keydisk)
+                {
+                  grub_printf (N_("Unable to open disk %s\n"), keydisk_name);
+                  goto cleanup_keydisk_name;
+                }
+
+              total_sectors = grub_disk_get_size (keydisk);
+              if (total_sectors == GRUB_DISK_SIZE_UNKNOWN)
+                {
+                  grub_printf (N_("Unable to determine size of disk %s\n"), keydisk_name);
+                  goto cleanup_keydisk;
+                }
+
+              keyfile_size = (total_sectors << GRUB_DISK_SECTOR_BITS);
+              if (requested_keyfile_size > 0 && requested_keyfile_size < keyfile_size)
+                keyfile_size = requested_keyfile_size;
+              if (keyfile_size > GRUB_CRYPTODISK_MAX_KEYFILE_SIZE)
+                {
+                  grub_printf (N_("Key file size exceeds maximum (%llu)\n"), \
+                               (unsigned long long) GRUB_CRYPTODISK_MAX_KEYFILE_SIZE);
+                  goto cleanup_keydisk;
+                }
+
+              err = grub_disk_read (keydisk, 0, keyfile_offset, keyfile_size, keyfile_buffer);
+              if (err != GRUB_ERR_NONE)
+                {
+                  grub_printf (N_("Failed to read from disk %s\n"), keydisk_name);
+                  keyfile_size = 0;
+                  goto cleanup_keydisk;
+                }
+
+              key = keyfile_buffer;
+
+              cleanup_keydisk:
+              grub_disk_close (keydisk);
+              cleanup_keydisk_name:
+              grub_free (keydisk_name);
+            }
         }
     }
 
-- 
2.16.2


