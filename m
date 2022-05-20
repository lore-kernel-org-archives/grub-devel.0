Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ns7FD-0006kY-5l
	for mharc-grub-devel@gnu.org; Fri, 20 May 2022 14:20:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42062)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dev@jpoiret.xyz>) id 1ns7FC-0006jP-Bw
 for grub-devel@gnu.org; Fri, 20 May 2022 14:20:58 -0400
Received: from jpoiret.xyz ([206.189.101.64]:35466)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dev@jpoiret.xyz>) id 1ns7F6-0007V5-Vm
 for grub-devel@gnu.org; Fri, 20 May 2022 14:20:55 -0400
Received: from authenticated-user (jpoiret.xyz [206.189.101.64])
 by jpoiret.xyz (Postfix) with ESMTPA id 2638C1852FB;
 Fri, 20 May 2022 18:20:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jpoiret.xyz; s=dkim;
 t=1653070850;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=LHRdukHgEQZ7Te9F6vTAEWUMJ2xp5uxB+QDCZZ954Xg=;
 b=QGy8KWdxnT3Dd1TsHLMXke1/XF7mE6uddXXWnHIwY1nWSeJcZg84LXHJi077524nwoEsux
 FY36oJLMZtMvMcVNlzi+UE0yi7EDDCoRZY1C5IlMErdoASlCbP+EmLcnfHNMNaB+gIwFAv
 MWNrYgDCFONUv1IvNPlw+3Pd+HdVnRdFKfdvpMsGGSd7SpHJ7BsrYodDGqBecHpHWgju23
 maKKT91skykV4igrwQSZjClxo3+ToJBx05m0xflukjtz7x4CRi5wY/VVsNJcrmnjCk8IGl
 geJArYG0bY0Wmtdk2w/m1f8iz/U5lOBnUykHJCD3TOBL0g0TR9wKPixWBKbfTQ==
From: Josselin Poiret <dev@jpoiret.xyz>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org,
	Josselin Poiret <dev@jpoiret.xyz>
Subject: [PATCH v3 2/2] devmapper/getroot: Set up cheated LUKS2 cryptodisk
 mount from DM parameters
Date: Fri, 20 May 2022 20:20:39 +0200
Message-Id: <20220520182039.21654-3-dev@jpoiret.xyz>
In-Reply-To: <20220520182039.21654-1-dev@jpoiret.xyz>
References: <20220512173852.5cb23d65@crass-HP-ZBook-15-G2>
 <20220520182039.21654-1-dev@jpoiret.xyz>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Authentication-Results: jpoiret.xyz;
 auth=pass smtp.auth=jpoiret@jpoiret.xyz smtp.mailfrom=dev@jpoiret.xyz
X-Spamd-Bar: /
Received-SPF: pass client-ip=206.189.101.64; envelope-from=dev@jpoiret.xyz;
 helo=jpoiret.xyz
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FROM_SUSPICIOUS_NTLD=0.499,
 PDS_OTHER_BAD_TLD=1.997, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 20 May 2022 18:20:58 -0000

This lets a LUKS2 cryptodisk have all the cipher, hash, and sizes
filled out, otherwise they wouldn't be initialized if cheat mounted.
---
 grub-core/osdep/devmapper/getroot.c | 130 +++++++++++++++++++++++++++-
 1 file changed, 129 insertions(+), 1 deletion(-)

diff --git a/grub-core/osdep/devmapper/getroot.c b/grub-core/osdep/devmapper/getroot.c
index ad1daf9c8..b8d66029a 100644
--- a/grub-core/osdep/devmapper/getroot.c
+++ b/grub-core/osdep/devmapper/getroot.c
@@ -43,6 +43,8 @@
 #include <grub/osdep/major.h>
 #include <libdevmapper.h>
 
+#define DM_LOG_SECTOR_SIZE 9
+
 #include <grub/types.h>
 #include <grub/util/misc.h>
 
@@ -51,6 +53,8 @@
 #include <grub/emu/misc.h>
 #include <grub/emu/hostdisk.h>
 
+#include <grub/cryptodisk.h>
+
 static int
 grub_util_open_dm (const char *os_dev, struct dm_tree **tree,
 		   struct dm_tree_node **node)
@@ -183,7 +187,6 @@ grub_util_pull_devmapper (const char *os_dev)
       && lastsubdev)
     {
       char *grdev = grub_util_get_grub_dev (lastsubdev);
-      dm_tree_free (tree);
       if (grdev)
 	{
 	  grub_err_t err;
@@ -191,7 +194,132 @@ grub_util_pull_devmapper (const char *os_dev)
 	  if (err)
 	    grub_util_error (_("can't mount encrypted volume `%s': %s"),
 			     lastsubdev, grub_errmsg);
+          if (strncmp (uuid, "CRYPT-LUKS2-", sizeof ("CRYPT-LUKS2-") - 1) == 0)
+            {
+              /* set LUKS2 cipher and size from dm parameters, since it is not
+               * possible to determine the correct ones without unlocking, as
+               * there might be multiple segments.
+               */
+              grub_disk_t source;
+              grub_cryptodisk_t cryptodisk;
+              grub_addr_t start, length;
+              char *target_type;
+              char *params;
+              const char *name;
+              char *cipher, *cipher_mode;
+              struct dm_task *dmt;
+
+              source = grub_disk_open (grdev);
+              cryptodisk = grub_cryptodisk_get_by_source_disk (source);
+              grub_disk_close (source);
+
+              name = dm_tree_node_get_name (node);
+
+              grub_util_info ("populating parameters of cryptomount `%s' from DM device `%s'",
+                              uuid, name);
+
+              dmt = dm_task_create (DM_DEVICE_TABLE);
+              if (dmt == 0)
+                grub_util_error (_("can't create dm task DM_DEVICE_TABLE"));
+              if (dm_task_set_name (dmt, name) == 0)
+                grub_util_error (_("can't set dm task name to `%s'"), name);
+              if (dm_task_run (dmt) == 0)
+                grub_util_error (_("can't run dm task for `%s'"), name);
+              /* dm_get_next_target doesn't have any error modes, everything has
+               * been handled by dm_task_run.
+               */
+              dm_get_next_target (dmt, NULL, &start, &length,
+                                  &target_type, &params);
+              if (strncmp (target_type, "crypt", sizeof ("crypt")) != 0)
+                grub_util_error (_("dm target of type `%s' is not `crypt'"),
+                                 target_type);
+
+              cryptodisk->total_sectors = length;
+              cryptodisk->log_sector_size = DM_LOG_SECTOR_SIZE;
+
+              /* dm target parameters for dm-crypt is
+               * <cipher> <key> <iv_offset> <device path> <offset> [<#opt_params> <opt_param1> ...]
+               */
+              char *seek_head, *c;
+              unsigned int remaining;
+              c = params;
+              remaining = grub_strlen (c);
+
+              /* first, get the cipher name from the cipher */
+              if (!(seek_head = grub_memchr (c, '-', remaining)))
+                grub_util_error (_("can't get cipher from dm-crypt parameters `%s'"),
+                                 params);
+              cipher = grub_strndup (c, seek_head - c);
+              remaining -= seek_head - c;
+              c = seek_head + 1;
+
+              /* now, the cipher mode */
+              if (!(seek_head = grub_memchr (c, ' ', remaining)))
+                grub_util_error (_("can't get cipher mode from dm-crypt parameters `%s'"),
+                                 params);
+              cipher_mode = grub_strndup (c, seek_head - c);
+              remaining -= seek_head - c;
+              c = seek_head + 1;
+
+              grub_cryptodisk_setcipher (cryptodisk, cipher, cipher_mode);
+
+              grub_free (cipher);
+              grub_free (cipher_mode);
+
+              /* This is the only hash usable by PBKDF2, so set it as such */
+              cryptodisk->hash = grub_crypto_lookup_md_by_name ("sha256");
+
+              /* drop key, iv_offset, device path and offset */
+              for (char dropped_tokens = 0; dropped_tokens < 4; dropped_tokens++)
+                {
+                  seek_head = grub_memchr (c, ' ', remaining);
+                  remaining -= seek_head - c;
+                  c = seek_head + 1;
+                }
+
+              /* if we have optional parameters, skip #opt_params */
+              if (seek_head && (seek_head = grub_memchr (c, ' ', remaining)))
+                {
+                  remaining -= seek_head - c;
+                  c = seek_head + 1;
+                  while (remaining > 0)
+                    {
+                      if (strncmp (c, "sector_size:", sizeof ("sector_size:") - 1) == 0)
+                        {
+                          char *sector_size_str;
+                          unsigned long long sector_size;
+                          c += sizeof ("sector_size:") - 1;
+                          remaining -= sizeof ("sector_size:") - 1;
+                          seek_head = grub_memchr (c, ' ', remaining);
+                          if (seek_head)
+                            sector_size_str = grub_strndup (c, seek_head - c);
+                          else
+                            sector_size_str = grub_strndup (c, remaining);
+                          sector_size = grub_strtoull (sector_size_str, NULL, 10);
+                          grub_free (sector_size_str);
+
+                          if (sector_size != 512 && sector_size != 1024 &&
+                              sector_size != 2048 && sector_size != 4096)
+                            grub_util_error (_("dm-crypt parameter sector_size `%s' is not a valid LUKS2 sector size"),
+                                             sector_size_str);
+                          cryptodisk->log_sector_size = grub_log2ull (sector_size);
+                          cryptodisk->total_sectors = cryptodisk->total_sectors /
+                            (sector_size / (1 << DM_LOG_SECTOR_SIZE));
+                          grub_util_info ("set sector_size for cryptodisk `%s' to `%d', total_sectors to `%lu'",
+                                          name, 1 << cryptodisk->log_sector_size,
+                                          cryptodisk->total_sectors);
+                          break;
+                        }
+                      seek_head = grub_memchr (c, ' ', remaining);
+                      remaining -= seek_head - c;
+                      c = seek_head + 1;
+                    }
+                }
+
+              dm_task_destroy (dmt);
+            }
 	}
+      dm_tree_free (tree);
       grub_free (grdev);
     }
   else
-- 
2.36.0


