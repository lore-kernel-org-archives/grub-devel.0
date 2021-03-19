Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lNOO1-0001JJ-7S
	for mharc-grub-devel@gnu.org; Fri, 19 Mar 2021 19:18:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52896)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lNONz-0001Gr-P6
 for grub-devel@gnu.org; Fri, 19 Mar 2021 19:18:31 -0400
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636]:36391)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lNONw-0003gT-9Z
 for grub-devel@gnu.org; Fri, 19 Mar 2021 19:18:31 -0400
Received: by mail-pl1-x636.google.com with SMTP id ay2so3635151plb.3
 for <grub-devel@gnu.org>; Fri, 19 Mar 2021 16:18:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=iEQr5GeztPulXpPjM4hRd3TJp7zRLzQ9FC2kKVuZpTI=;
 b=sTe15oCoqLaakqE/dk3ifAd74D7R+T6z6n6x7rhxh500pZkE3qB1Re4FnYGpvmaLde
 BkYCvm4hM5qfcRuOfIdcnHjfKgkBXXylO3UkGVLCoZKIZOa8TccPZreynJ4QpYTu4a1L
 J3RSj+NsMuwHLqloQQ1giDU5SLMiKvevhdkYQHHQqrVauobL72x8BcSVco3p8eYqBv2S
 WSYVNM4e8wjXCUClhPHUnE3ImtlhhCvJlWkwdJbk7rw3ezrWAsXx6HHhcInH9X1a71LR
 GrWDiIWJZ6Lz8QbfRkosmMxhzNHebXd3EVv/U7QBj9yfo+GDeZQjztVA4jaulmaTXnyX
 ZAew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=iEQr5GeztPulXpPjM4hRd3TJp7zRLzQ9FC2kKVuZpTI=;
 b=XLrmAXnIYe6prodv3Ey4FJm3G7nBv9dIuumQHtE84C3ugzDlNwcLdEK7XeO2aGTYN5
 XpUpDjgWi1kFv1yD/oQnWWbKnKQLGGI8EcI+gToVhyclFqR1y0EfgNJySIexmbZ7Z0DM
 DvJpayNrHNnONVDZ1dMzx6+9/4S2wUeA4Zui8rNTbnvZbcyUdTqSo013MpkMX3/3tpIt
 4EIb0zVxLgNYGqNuCWjzaK2kqAh68IhEAhG5+c1RfI9x1eEVoKH+peHi4jvVYFR8K76/
 QHJJCTdtZrI9+2L8v4MVxdVE2VL4pw74mODWuqaIK1Suv70VMnhSLo2yLAOu45KV2OLP
 7arQ==
X-Gm-Message-State: AOAM533e5m+rKmT8JEv8upelKgtAHl8ffLXIhKrn2xq+ocbw/KAfssRN
 ZbyOdcXFDqzpvs3nv+ILberMCFWtCTdFJQ==
X-Google-Smtp-Source: ABdhPJx/Ntm33Suhb4Pyku00y2g/FoZG3ihZGx2t3n45BpdqGxP0JjpcAyHXXPQTXPnHcuck3cq6GQ==
X-Received: by 2002:a17:90a:987:: with SMTP id 7mr824883pjo.97.1616195905982; 
 Fri, 19 Mar 2021 16:18:25 -0700 (PDT)
Received: from localhost.localdomain
 ([2605:a601:ab16:db00:2328:d973:f35b:5c6b])
 by smtp.gmail.com with ESMTPSA id f27sm6477690pgm.81.2021.03.19.16.18.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Mar 2021 16:18:25 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PROCFS 5/5] procfs: Add (proc)/devices to get info on grub devices.
Date: Fri, 19 Mar 2021 18:17:46 -0500
Message-Id: <13c22d9f2734cd200bf8ff769ba17dd85af3ce96.1616194850.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1616194850.git.development@efficientek.com>
References: <cover.1616194850.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=development@efficientek.com; helo=mail-pl1-x636.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 19 Mar 2021 23:18:32 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/fs/proc.c | 91 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 91 insertions(+)

diff --git a/grub-core/fs/proc.c b/grub-core/fs/proc.c
index 5f516502d..9baabb7d4 100644
--- a/grub-core/fs/proc.c
+++ b/grub-core/fs/proc.c
@@ -190,10 +190,101 @@ static struct grub_fs grub_procfs_fs =
     .next = 0
   };
 
+/* Context for grub_device_iterate.  */
+struct grub_device_iterate_ctx
+{
+  char *str;
+  grub_size_t len, size;
+};
+
+#define ALLOC_SIZE 512
+static int
+iterate_disk (const char *disk_name, void *data)
+{
+  struct grub_device_iterate_ctx *ctx = data;
+  grub_device_t dev;
+  int size = 0, ret = 0;
+  char *buf;
+
+  dev = grub_device_open (disk_name);
+  if (! dev)
+    {
+      grub_errno = GRUB_ERR_NONE;
+      return 0;
+    }
+
+  if (!dev->disk || dev->disk->partition)
+    goto err;
+
+  do {
+    grub_disk_t disk = dev->disk;
+
+    size = grub_snprintf(ctx->str + ctx->len, ctx->size - ctx->len,
+			 "\n%s %s %"PRIuGRUB_UINT64_T" %u",
+			 disk->name, (disk->dev) ? disk->dev->name : "none",
+			 disk->total_sectors, 1 << disk->log_sector_size);
+
+    if ((size + ctx->len) <= ctx->size)
+      {
+	ctx->len += size;
+	break;
+      }
+
+    /* Not enough space left in string, reallocate more and try again. */
+    buf = grub_realloc(ctx->str, ctx->size + ALLOC_SIZE);
+    if (!buf)
+      goto err;
+
+    ctx->str = buf;
+    ctx->size += ALLOC_SIZE;
+  } while (1);
+
+err:
+  grub_device_close (dev);
+  return ret;
+}
+
+static char *
+devices_get (grub_size_t *sz)
+{
+  struct grub_device_iterate_ctx ctx = { NULL, 0, 0 };
+  static const char header[] = N_("<name> <type> <nsectors> <sector size>");
+
+  *sz = 0;
+  ctx.str = grub_malloc(ALLOC_SIZE);
+  ctx.size = ALLOC_SIZE;
+  if (ctx.str == NULL)
+    {
+      grub_print_error();
+      return NULL;
+    }
+
+  ctx.len = grub_stpcpy (ctx.str, header) - ctx.str;
+
+  if (grub_disk_dev_iterate (iterate_disk, &ctx))
+    grub_print_error();
+
+  *sz = ctx.len;
+  return ctx.str;
+}
+
+struct grub_procfs_entry procfs[] =
+{
+  {
+    .name = "devices",
+    .get_contents = devices_get
+  }
+};
+
 GRUB_MOD_INIT (procfs)
 {
+  struct grub_procfs_entry *pe;
+
   grub_disk_dev_register (&grub_procfs_dev);
   grub_fs_register (&grub_procfs_fs);
+
+  for (pe = procfs + (sizeof (procfs)/sizeof (*procfs)) - 1; (pe + 1) != procfs; pe--)
+    grub_procfs_register (pe->name, pe);
 }
 
 GRUB_MOD_FINI (procfs)
-- 
2.27.0


