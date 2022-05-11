Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1noeM6-0004Fr-Qw
	for mharc-grub-devel@gnu.org; Wed, 11 May 2022 00:53:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36770)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1noeM1-0004CP-IK
 for grub-devel@gnu.org; Wed, 11 May 2022 00:53:41 -0400
Received: from mail-vs1-xe2d.google.com ([2607:f8b0:4864:20::e2d]:36441)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1noeLz-0005o1-ED
 for grub-devel@gnu.org; Wed, 11 May 2022 00:53:41 -0400
Received: by mail-vs1-xe2d.google.com with SMTP id a127so838406vsa.3
 for <grub-devel@gnu.org>; Tue, 10 May 2022 21:53:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=dIe0eCcpF0bT4xy8RzbcCcVZd/bHibhKHHveJm+hf9A=;
 b=e46+rYQIpWVtG4u00Fl8kESpMPCtnR8gTHFLJTSSDObmXlYkNlNcyS3CicbRjELMFU
 pO2NBtMI+97raJqXK+b4oDxb5jkM2hTCB8TMPnnfY8B4A5X9K9egqkayoHEqKz3tuNDf
 2UK5w3BkvH6rmysc3E+/JZ5gvWMa6JDKiwr/kAwJRUNGpM4siKfqm2sFhpNnZPSFGSxx
 BWKthbb7epMhlEL2i0lNmL1pcS6PbZCf4tGTHkUDPQPZyVtaRSzhEahV3eJriwmV4dEq
 wa2wKpbPfL9y2q4TvubdSd+NRdIoojrwSL8leA8ebLKHptKSdIWuRxk3yeSKzVU5Df2P
 Zm7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=dIe0eCcpF0bT4xy8RzbcCcVZd/bHibhKHHveJm+hf9A=;
 b=HOUOONeK8Bd+cju41ZnKXoGj3+NaxATHbdXLVIeBkmJNVtJc6wm+LcpWF5TXn6P3CW
 0R5jmF3pIduH0f/JNYgzjH+igAhsMN9g3sq9MwwYtjD/eHwQRUluWuXNxqceXAKI2MLh
 tQgGDXqOZfTuvO6Uqo3pu+SyCq1SdmjR2iEYsQpIWHXK7GT4dlrOBjHCWGWcLNCbvF2n
 sk74LW36yVSOQH33anySKccnGXuNtSHr0Z6H6f32mtXjWMjbvnG35KnTIuJXsbhzqr7M
 jfZgQlOFk8QzVH8qBWWhmktFLgbcGoFHEtrHr/c4DX22yQKHxlI/gGVGkkL8B0LQ1n7S
 9IAw==
X-Gm-Message-State: AOAM533mzgf+ZYCyqnYjUEfx5UNnI8MW/bR4FWt0HdzGjX5XWhyjhKXq
 VtqSiMwM+oJQjHmeby0ssDUzcC6UFYGg1ZSw
X-Google-Smtp-Source: ABdhPJxBkGL7JDDqGoQYB+GKeU4MKiOPF/wayJKdKOX5ooBhLTssoYNDAJlFgwf+cKoQg0uDLDk51A==
X-Received: by 2002:a67:ea90:0:b0:32c:d17d:7c25 with SMTP id
 f16-20020a67ea90000000b0032cd17d7c25mr12331548vso.54.1652244817618; 
 Tue, 10 May 2022 21:53:37 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 o75-20020a9f3551000000b0036510b0d45csm169239uao.10.2022.05.10.21.53.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 May 2022 21:53:37 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, John Lane <john@lane.uk.net>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/3] cryptodisk: Add --header option to cryptomount to support
 detached headers
Date: Tue, 10 May 2022 23:53:08 -0500
Message-Id: <bf9594e9100192b9a436b7afc60284aa724ee9f5.1652242759.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1652242759.git.development@efficientek.com>
References: <cover.1652242759.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2d;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe2d.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 11 May 2022 04:53:43 -0000

Add a --header (short -H) option to cryptomount which takes a file argument.
Using the improved read hook, setup a read hook on the source device which
will read from the given header file during the scan and recovery cryptodisk
backend functions. This makes supporting detached headers transparent to the
backend, so long as the attached header is located at the start of the
source disk. This is not the case for GELI volumes, which have the header at
the end of the volume. So GELI will return an error if a detached header is
specified.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 68 ++++++++++++++++++++++++++++++++++++-
 grub-core/disk/geli.c       |  4 +++
 include/grub/cryptodisk.h   |  2 ++
 include/grub/file.h         |  2 ++
 4 files changed, 75 insertions(+), 1 deletion(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index 19af4fa49..4307b723b 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -45,9 +45,18 @@ static const struct grub_arg_option options[] =
     {"key-file", 'k', 0, N_("Key file"), 0, ARG_TYPE_STRING},
     {"keyfile-offset", 'O', 0, N_("Key file offset (bytes)"), 0, ARG_TYPE_INT},
     {"keyfile-size", 'S', 0, N_("Key file data size (bytes)"), 0, ARG_TYPE_INT},
+    {"header", 'H', 0, N_("Read header from file"), 0, ARG_TYPE_STRING},
     {0, 0, 0, 0, 0, 0}
   };
 
+struct cryptodisk_read_hook_ctx
+{
+  grub_disk_read_hook_t prev_read_hook;
+  void *prev_read_hook_data;
+  grub_file_t hdr_file;
+};
+typedef struct cryptodisk_read_hook_ctx *cryptodisk_read_hook_ctx_t;
+
 /* Our irreducible polynom is x^128+x^7+x^2+x+1. Lowest byte of it is:  */
 #define GF_POLYNOM 0x87
 static inline int GF_PER_SECTOR (const struct grub_cryptodisk *dev)
@@ -993,6 +1002,31 @@ cryptodisk_close (grub_cryptodisk_t dev)
   grub_free (dev);
 }
 
+static grub_err_t
+cryptodisk_read_hook (grub_disk_addr_t sector, unsigned offset,
+		      unsigned length, char *buf, void *data)
+{
+  grub_err_t ret = GRUB_ERR_NONE;
+  cryptodisk_read_hook_ctx_t ctx = data;
+
+  if (ctx->hdr_file == NULL)
+    return GRUB_ERR_NONE;
+
+  if (grub_file_seek (ctx->hdr_file,
+		      (sector * GRUB_DISK_SECTOR_SIZE) + offset)
+      == (grub_off_t) -1)
+    return grub_errno;
+
+  if (grub_file_read (ctx->hdr_file, buf, length) != (grub_ssize_t) length)
+    return grub_errno;
+
+  if (ctx->prev_read_hook != NULL)
+    ret = ctx->prev_read_hook(sector, offset, length, buf,
+			      ctx->prev_read_hook_data);
+
+  return ret;
+}
+
 static grub_cryptodisk_t
 grub_cryptodisk_scan_device_real (const char *name,
 				  grub_disk_t source,
@@ -1001,6 +1035,7 @@ grub_cryptodisk_scan_device_real (const char *name,
   grub_err_t ret = GRUB_ERR_NONE;
   grub_cryptodisk_t dev;
   grub_cryptodisk_dev_t cr;
+  struct cryptodisk_read_hook_ctx read_hook_data = {0};
   int askpass = 0;
   char *part = NULL;
 
@@ -1009,6 +1044,20 @@ grub_cryptodisk_scan_device_real (const char *name,
   if (dev)
     return dev;
 
+  if (cargs->hdr_file != NULL)
+    {
+      read_hook_data.hdr_file = cargs->hdr_file;
+
+      if (source->read_hook != NULL)
+	{
+	  read_hook_data.prev_read_hook = source->read_hook;
+	  read_hook_data.prev_read_hook_data = source->read_hook_data;
+	}
+
+      source->read_hook = cryptodisk_read_hook;
+      source->read_hook_data = (void *) &read_hook_data;
+    }
+
   FOR_CRYPTODISK_DEVS (cr)
   {
     dev = cr->scan (source, cargs);
@@ -1058,6 +1107,11 @@ grub_cryptodisk_scan_device_real (const char *name,
   dev = NULL;
 
  cleanup:
+  if (read_hook_data.prev_read_hook != NULL)
+    {
+      source->read_hook = read_hook_data.prev_read_hook;
+      source->read_hook_data = read_hook_data.prev_read_hook_data;
+    }
   if (askpass)
     {
       cargs->key_len = 0;
@@ -1254,6 +1308,18 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
 	return grub_error (GRUB_ERR_FILE_READ_ERROR, (N_("reading key file")));
     }
 
+  if (state[7].set) /* header */
+    {
+      if (state[0].set)
+	return grub_error (GRUB_ERR_BAD_ARGUMENT,
+			   N_("cannot use UUID lookup with detached header"));
+
+      cargs.hdr_file = grub_file_open (state[7].arg,
+			    GRUB_FILE_TYPE_CRYPTODISK_DETACHED_HEADER);
+      if (cargs.hdr_file == NULL)
+	return grub_errno;
+    }
+
   if (state[0].set) /* uuid */
     {
       int found_uuid;
@@ -1467,7 +1533,7 @@ GRUB_MOD_INIT (cryptodisk)
   grub_disk_dev_register (&grub_cryptodisk_dev);
   cmd = grub_register_extcmd ("cryptomount", grub_cmd_cryptomount, 0,
 			      N_("[ [-p password] | [-k keyfile"
-				 " [-O keyoffset] [-S keysize] ] ]"
+				 " [-O keyoffset] [-S keysize] ] ] [-H file]"
 				 " <SOURCE|-u UUID|-a|-b>"),
 			      N_("Mount a crypto device."), options);
   grub_procfs_register ("luks_script", &luks_script);
diff --git a/grub-core/disk/geli.c b/grub-core/disk/geli.c
index 91eb10122..b3c9bbd80 100644
--- a/grub-core/disk/geli.c
+++ b/grub-core/disk/geli.c
@@ -252,6 +252,10 @@ geli_scan (grub_disk_t disk, grub_cryptomount_args_t cargs)
   grub_disk_addr_t sector;
   grub_err_t err;
 
+  /* Detached headers are not implemented yet */
+  if (cargs->hdr_file != NULL)
+    return NULL;
+
   if (2 * GRUB_MD_SHA256->mdlen + 1 > GRUB_CRYPTODISK_MAX_UUID_LENGTH)
     return NULL;
 
diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
index 467065f00..d94df68b6 100644
--- a/include/grub/cryptodisk.h
+++ b/include/grub/cryptodisk.h
@@ -20,6 +20,7 @@
 #define GRUB_CRYPTODISK_HEADER	1
 
 #include <grub/disk.h>
+#include <grub/file.h>
 #include <grub/crypto.h>
 #include <grub/list.h>
 #ifdef GRUB_UTIL
@@ -79,6 +80,7 @@ struct grub_cryptomount_args
   grub_uint8_t *key_data;
   /* recover_key: Length of key_data */
   grub_size_t key_len;
+  grub_file_t hdr_file;
 };
 typedef struct grub_cryptomount_args *grub_cryptomount_args_t;
 
diff --git a/include/grub/file.h b/include/grub/file.h
index d53ee8edd..43b47bff5 100644
--- a/include/grub/file.h
+++ b/include/grub/file.h
@@ -92,6 +92,8 @@ enum grub_file_type
     GRUB_FILE_TYPE_ZFS_ENCRYPTION_KEY,
     /* File holding the encryption key */
     GRUB_FILE_TYPE_CRYPTODISK_ENCRYPTION_KEY,
+    /* File holding the encryption metadata header */
+    GRUB_FILE_TYPE_CRYPTODISK_DETACHED_HEADER,
     /* File we open n grub-fstest.  */
     GRUB_FILE_TYPE_FSTEST,
     /* File we open n grub-mount.  */
-- 
2.34.1


