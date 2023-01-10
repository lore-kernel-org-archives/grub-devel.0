Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pFLri-0001xb-VZ
	for mharc-grub-devel@gnu.org; Tue, 10 Jan 2023 16:09:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFLrh-0001xS-DD
 for grub-devel@gnu.org; Tue, 10 Jan 2023 16:09:01 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFLrY-0002bX-MC
 for grub-devel@gnu.org; Tue, 10 Jan 2023 16:08:53 -0500
Received: by mail-pf1-x432.google.com with SMTP id x4so5708243pfj.1
 for <grub-devel@gnu.org>; Tue, 10 Jan 2023 13:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=vKsmTZBuTQMCv+a53k7rrRpVhI5ZjjPnaJCa0RWYQX0=;
 b=RCpKCcB014qS876sTfAPzv9XThvDwbBM8V/Ej18s7gdZTjYz8MoIHDCTSIM5TxuPnV
 K8+C9/HSASdIpKZCmIu3eFDrlIMZLs+3v6H5CPZ4mP974iWs40sNZ3wEh8UC5OUxu6tS
 4HdREhjRacA4g9bHjvXaw9lgEi+NG5X1ac4upLSwGf8b4qHwBvnIMmzQx+rRYzl9PwVA
 1VQtozDImY9K6IF70O6l+qPF83rkOqsTxvI9Pg3ir5Ukcl+d+ms43oIsKEvrOt5/zKbX
 SXxAh/oEn9zIimzyty1C+yvYhouRGdPlxdxP46oUsS2D6Dm5eOcFHHUEDrEdX5vYdk63
 OXQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=vKsmTZBuTQMCv+a53k7rrRpVhI5ZjjPnaJCa0RWYQX0=;
 b=XlQWanh+XePvkXAFHylmcNK39QMjinzFX4ICvUZcjzFZOqfFoatvwoU0UqJ3VrL32Y
 0BHeuTj9xZjHT1GyvjcGPYu7teGvjfBqyHpeIDqzYg1EaCruOXZvns/LJdjzBpC+TTuK
 VsQ+oJBo+PpHQMaNvBWipEIHUxKcLFn3O6bzCskhmz/D8qL9SByqNujcSL+zfg5gX4V3
 CzU6aSL3jzY2jxt/754HFFbgYd4uS3lQKhorWv9rC1NuBxBhi9HuYP+6gOVAydV3IhJ+
 mzpUE7SZaeWlcy+EsLmavmWjhMvgdgsTw3opusVOhCz27oN/YOEHv4E/+PqSTN4UawLu
 5lLQ==
X-Gm-Message-State: AFqh2kpTJKvlV1u9YR83lcjvNAyTeTjmW2UC4b3HX0GUljy/ygisTUe9
 v6mZBzYK8DKMK7qVT/t1bwUi7ZaGKIj12ynX
X-Google-Smtp-Source: AMrXdXuvyGiB9EX+bgrhJhCnQWG2SJmDjU25TeTA3VIfdiK7Mc/mA2xere+6qXV37MfrvRVG5zismg==
X-Received: by 2002:a62:be17:0:b0:582:b089:d9be with SMTP id
 l23-20020a62be17000000b00582b089d9bemr25382537pff.13.1673384930238; 
 Tue, 10 Jan 2023 13:08:50 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 y24-20020aa79438000000b00574ebfdc721sm8832626pfo.16.2023.01.10.13.08.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 Jan 2023 13:08:49 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/3] misc: Spelling fixes
Date: Tue, 10 Jan 2023 15:08:33 -0600
Message-Id: <20230110210835.1246128-2-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20230110210835.1246128-1-development@efficientek.com>
References: <20230110210835.1246128-1-development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=development@efficientek.com; helo=mail-pf1-x432.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 10 Jan 2023 21:09:01 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/gdb/i386/idt.c    | 2 +-
 grub-core/gdb/i386/signal.c | 2 +-
 include/grub/partition.h    | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/grub-core/gdb/i386/idt.c b/grub-core/gdb/i386/idt.c
index 69bfcb089c..43bde51a01 100644
--- a/grub-core/gdb/i386/idt.c
+++ b/grub-core/gdb/i386/idt.c
@@ -1,4 +1,4 @@
-/* idt.c - routines for constructing IDT fot the GDB stub */
+/* idt.c - routines for constructing IDT for the GDB stub */
 /*
  *  Copyright (C) 2006  Lubomir Kundrak
  *
diff --git a/grub-core/gdb/i386/signal.c b/grub-core/gdb/i386/signal.c
index 1ac3bbd183..b169c6b230 100644
--- a/grub-core/gdb/i386/signal.c
+++ b/grub-core/gdb/i386/signal.c
@@ -1,4 +1,4 @@
-/* idt.c - routines for constructing IDT fot the GDB stub */
+/* idt.c - routines for constructing IDT for the GDB stub */
 /*
  *  Copyright (C) 2006  Lubomir Kundrak
  *
diff --git a/include/grub/partition.h b/include/grub/partition.h
index 8208cc7881..c4d71d0eea 100644
--- a/include/grub/partition.h
+++ b/include/grub/partition.h
@@ -87,7 +87,7 @@ struct grub_partition
   /* The type partition map.  */
   grub_partition_map_t partmap;
 
-  /* The type of partition whne it's on MSDOS.
+  /* The type of partition when it's on MSDOS.
      Used for embedding detection.  */
   grub_uint8_t msdostype;
 };
-- 
2.34.1


