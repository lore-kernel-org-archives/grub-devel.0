Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lZxKb-0004OH-4p
	for mharc-grub-devel@gnu.org; Fri, 23 Apr 2021 11:02:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56966)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rigault.francois@gmail.com>)
 id 1lZxKZ-0004Nl-Fe
 for grub-devel@gnu.org; Fri, 23 Apr 2021 11:02:55 -0400
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635]:34307)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <rigault.francois@gmail.com>)
 id 1lZxKX-0006z5-TC
 for grub-devel@gnu.org; Fri, 23 Apr 2021 11:02:55 -0400
Received: by mail-ej1-x635.google.com with SMTP id x12so53610633ejc.1
 for <grub-devel@gnu.org>; Fri, 23 Apr 2021 08:02:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=FvCHkVzodsLhpCxzLHXVt8yaV9y0Xq2hpSho2tsy5TI=;
 b=CXsQ1C8y6E9Vn8nagvp00sKZySjLQSMPtfYeJpSEcrt9q1MA1mbUmzWgp2MvwXD8R9
 dIhiLOL6J3UYyGKbyTx04j+HhPQWwkfpANYHk4B1p003FNMiLqsX74o1kGwtVe3hZ7MK
 J6SzYzVvO/aERzkCCYTVS9iBdwITYSBGoC9GExXlK9LRWe9++GiMer5SNDtfemyQQY6z
 M2rSgEuxK3in0+ft7WdAPZ9JHKNgh+XQ1oYnNexzv+RnjLTs0jOHI4bq6si3kCHG4s3W
 yL/tJoMvqf/jJWSKQOMqEtfYoZ6kfYnBdsB8hhb/O2NEAXyixiuyiFC1sYyJlsfzdEld
 FgyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=FvCHkVzodsLhpCxzLHXVt8yaV9y0Xq2hpSho2tsy5TI=;
 b=loaoaC2fLzEiNRD36jCDbSg/KS1nhpKuU8P6IE+fpopXE8o6GexgrA0rha8xQqMokE
 N0yQwLsS1OGxLkP6pnGtj7vR7GxlW7z8pEKeDjdnrRMj4NesKfixGeqTDdFpLn0ps7c9
 ykaT9MywTze06jnxT+p7f1ikG2FoAHKP4H67r84uaqfR/vLEN7JH0f83Kbcy6Og6sUMd
 lyCPb7jycXMiWA7sNbPq9tstVGmwKP7JH+A4a6kuhSyzn5d08KmYMwIfWid4qikeVI/w
 oLPGpBgLRtyj+9KPdLP0SkMzw3yDbuwM/BUUhiUskdLKCERvAlawiU2QS9WH2ITTqvs/
 ckcQ==
X-Gm-Message-State: AOAM533J8gSZEqBpS33Uh1e9fdqonsB5zvGLJU9UTjwEavv6mo25qbYM
 qZ1XP5YQKFmOaSJ4SNUwXaxTydlYZnDvjB7iPYFNYUc+e1E=
X-Google-Smtp-Source: ABdhPJyd25n6SGCZVA6v0Wav/vdXwmkWyVS0U1MhpGSFcVS+P4kiinllKv3K/j7zclVY514Z/gkdJS1gS0hToiqAKi8=
X-Received: by 2002:a17:906:6789:: with SMTP id
 q9mr4767637ejp.295.1619190171478; 
 Fri, 23 Apr 2021 08:02:51 -0700 (PDT)
MIME-Version: 1.0
From: Francois <rigault.francois@gmail.com>
Date: Fri, 23 Apr 2021 17:02:40 +0200
Message-ID: <CAMc2VtSf68RkZ8+S5tmrKp12-D0=EfWWrs1SD2yo7JxL8wMaKw@mail.gmail.com>
Subject: [PATCH][RFC] efidisk: Retries in case of read failure
To: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::635;
 envelope-from=rigault.francois@gmail.com; helo=mail-ej1-x635.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 23 Apr 2021 15:02:55 -0000

When booting on a Virtual Media (typically, an URL to an img file on
an object store), the BMC translates the block IO requests into HTTP
GET requests with a Range header. Depending on the size of the media,
they can be thousands of small requests being issued, and it is
possible that some the queries time out or get throttled by the
object store.

We implement a naive retry and throttling logic to try to
complete the boot even if some of the requests fail.
---
 grub-core/disk/efi/efidisk.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
index f077b5f55..29649130b 100644
--- a/grub-core/disk/efi/efidisk.c
+++ b/grub-core/disk/efi/efidisk.c
@@ -26,6 +26,7 @@
 #include <grub/efi/api.h>
 #include <grub/efi/efi.h>
 #include <grub/efi/disk.h>
+#include <grub/time.h>

 struct grub_efidisk_data
 {
@@ -589,13 +590,32 @@ grub_efidisk_read (struct grub_disk *disk,
grub_disk_addr_t sector,
     grub_size_t size, char *buf)
 {
   grub_efi_status_t status;
+  static int error_count = 0;

   grub_dprintf ("efidisk",
  "reading 0x%lx sectors at the sector 0x%llx from %s\n",
  (unsigned long) size, (unsigned long long) sector, disk->name);

-  status = grub_efidisk_readwrite (disk, sector, size, buf, 0);
-
+  do
+    {
+      status = grub_efidisk_readwrite (disk, sector, size, buf, 0);
+
+      /* Throttle when too many errors occured already */
+      if (error_count > 3)
+        grub_millisleep(10);
+
+      /* Increase error count and report */
+      if (status != GRUB_EFI_SUCCESS)
+ {
+   error_count += 1;
+   grub_millisleep(error_count * 100);
+   grub_err_printf("E");
+ }
+    }
+  while ((error_count < 10)
+         && (status != GRUB_EFI_SUCCESS)
+         && (status != GRUB_EFI_NO_MEDIA));
+
   if (status == GRUB_EFI_NO_MEDIA)
     return grub_error (GRUB_ERR_OUT_OF_RANGE, N_("no media in `%s'"),
disk->name);
   else if (status != GRUB_EFI_SUCCESS)
-- 
2.17.1

