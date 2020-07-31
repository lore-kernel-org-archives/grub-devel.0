Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k1TkC-0006bu-Dr
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45168)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1TkB-0006ZI-7V
 for grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:35 -0400
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f]:46394)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1Tk9-0005UQ-Hb
 for grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:34 -0400
Received: by mail-pl1-x62f.google.com with SMTP id k13so9366627plk.13
 for <grub-devel@gnu.org>; Fri, 31 Jul 2020 05:02:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=UUHCBmQuI85RFUP1f49jedg68t83GZJfpHWgLfl/xr4=;
 b=JArpVHyoHuwyI0fhKohS0LusH1wp2MUfQYvcfMY/JM09L7v4DeRP1Oy9LPVd9oUSmL
 XIcU3EXHWwBV0J56gJEqQtd6BXNoelHhMS71A6vXCC8eI9VV5t5WXz+oSmQvFIqLCIUS
 xfMmaaJYr6KUwaRBT79OafxH3H/IM/fAVZXVySvTn3aZ8i8z4bxV/MMuJGa2Ni48FA+e
 EFo8eQUrQ4KY8RcU3MQELTEQwWiD7DvkRJSIsJgydWbnGOdvyuocz8R/+jEYrwt215Xx
 KxnYEqynOoDrlzBhagEM3taVPFR7xt1nKL/hVQH44Lz/ALVC6aokp2ha3jQSZtDtMfF/
 dcew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=UUHCBmQuI85RFUP1f49jedg68t83GZJfpHWgLfl/xr4=;
 b=rFpmsn6fH2ZT7HNuCDm1BgKCW7iCbjhagIrMdmbn2xcd8oKPakUkYSIgQJrYxpGtJx
 K1mNRkpYOgnE/U/+U/SvC4tcYBib48eEwEwYv4r4EXFcZSTJsH1r4qhdZBuNDTgXzTUC
 7mUqC3QEislpf1rGEellfVugVjwrl2IcCMkUXl9JYDRgSfqiwAZCZQwgMc0DKWt3CQXx
 6CSkCLkTOlbg9uZI2Qxd9aDSMJS8GuYFCvzVROJqNlaWm1ipE+SklZHrtGIfXhdS3LwQ
 emBANnR+iEka7ThtL/YNVipTVMCUhSYitKnDvgphfGWQ+ez0Pd8NkYRKwNMJQeD/gT2b
 GXcw==
X-Gm-Message-State: AOAM533Rrda17ZOmLLWCD/UjcVoX+dPN1YUHJxVlQD4PZUnoPyJj79P5
 ImYA8SE6Dkp8rDGfdVo5OpvJ1cm3XkM=
X-Google-Smtp-Source: ABdhPJwuqinOJJ8Cj+62A6HBqSOGzP9Au7vZhewEDACny2XM0y+bgibsrM6DthOdT6QjrQI7F5EawQ==
X-Received: by 2002:a63:3c08:: with SMTP id j8mr3297683pga.82.1596196951144;
 Fri, 31 Jul 2020 05:02:31 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id o4sm9781590pfd.25.2020.07.31.05.02.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 31 Jul 2020 05:02:30 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Patrick Steinhardt <ps@pks.im>
Subject: [CRYPTO-LUKS v1 03/19] cryptodisk: Incorrect calculation of start
 sector for grub_disk_read in grub_cryptodisk_read.
Date: Fri, 31 Jul 2020 07:01:44 -0500
Message-Id: <87e472bcc95950cacefcf9ca60b1ae192d65b748.1596196383.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1596196383.git.development@efficientek.com>
References: <cover.1596196383.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=development@efficientek.com; helo=mail-pl1-x62f.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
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
X-List-Received-Date: Fri, 31 Jul 2020 12:02:35 -0000

Here dev is a grub_cryptodisk_t and dev->offset is offset in sectors of size
native to the cryptodisk device. The sector is correctly transformed into
native grub sector size, but then added to dev->offset which is not
transformed. It would be nice if the type system would help us with this.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index d8f66e9ef..2791a4870 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -757,8 +757,8 @@ grub_cryptodisk_read (grub_disk_t disk, grub_disk_addr_t sector,
 		size, sector, dev->offset);
 
   err = grub_disk_read (dev->source_disk,
-			(sector << (disk->log_sector_size
-				   - GRUB_DISK_SECTOR_BITS)) + dev->offset, 0,
+			((sector + dev->offset) << (disk->log_sector_size
+						   - GRUB_DISK_SECTOR_BITS)), 0,
 			size << disk->log_sector_size, buf);
   if (err)
     {
-- 
2.25.1


