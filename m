Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1neJr1-0006ro-Pa
	for mharc-grub-devel@gnu.org; Tue, 12 Apr 2022 12:58:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34026)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1neJqv-0006lM-Pl
 for grub-devel@gnu.org; Tue, 12 Apr 2022 12:58:53 -0400
Received: from mail-qk1-x72c.google.com ([2607:f8b0:4864:20::72c]:42608)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1neJqu-00031E-0Z
 for grub-devel@gnu.org; Tue, 12 Apr 2022 12:58:53 -0400
Received: by mail-qk1-x72c.google.com with SMTP id j6so14219171qkp.9
 for <grub-devel@gnu.org>; Tue, 12 Apr 2022 09:58:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=w8pO7ZY/40WVJoD7aVnScurZ8A6FYsgkW/EwxRfSISc=;
 b=qRmYvtpSBr9F3NS4t5oRPQXMST2wYUBvT35aaToQEC2rGiyBmKdnOdUM2onjhc5eaa
 v6en3/HdmLKQ6hq8X5POXfYU7LI8CF9YpiyFUWuLHtVj8nUMenxw54h2DAEQV+27XqpN
 ZMmEZpcpfrGkxtbWlAmzo3BVDhmM5vVlEp+FskSnKJoXdpMANdskT77Wu/kHohgOIxEb
 vy6Fg1QxRshlx4aiF8HCrzLvxO4A45GZkQQVYGFZ6wgSHasqL7M8aNCDSfSNwB3CNcXS
 OAxopf5oYFVO5Eq1Kvbmj0lmD6AQfQbk8L4opmEZE8rSmvp5Ef+fG67a+7BD+M6eeIzw
 Fs6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=w8pO7ZY/40WVJoD7aVnScurZ8A6FYsgkW/EwxRfSISc=;
 b=5JqCCtAX/Qymq+p2UEqLodGxoxj2Z7nX1kE6Om1Fl69h2L7kuIYsUKzbPhk6S7CWB0
 J3uJgFnv2bYZKg4GpkphY7KkyiEjfFYYfHbp6SZEn9wrs8XavSEobXhUEatsHoFHyJYm
 WmulpY47vIQL768dsmXZyn2tOMerYv2Z+UlzRK+2/Foeh2QI2/6wpTzWYb8Hqi4LMQTB
 Gppnw0PIO65w4rMHg6nKJUOtmwyjRmeI1M3/6NtDf3iNyMmQqS4ezk9AgL/BWPIxHNWC
 oGjIzuDR/XHG/ef0BwaUNug6Xb/nfWggsMUFxc5ZZ7twnpsosHxhxEkhnSEuMrZFmUnG
 IN9w==
X-Gm-Message-State: AOAM5306hNTqd+M0D200yYNjBS1KZ5FuIw7Skn+dP7Ed0N0+rBrzzU0X
 asCLXRsWb6tmXg7cqWwOSt3kOBP/2ciWyQ==
X-Google-Smtp-Source: ABdhPJwU8Q4m1m/KJyWu7qdOD+sFdugHbC1rScLaCcUAefcAqx/J5aP8s8C+3uMTRGeq0Vk47z7xcg==
X-Received: by 2002:a37:a00b:0:b0:69c:880:3625 with SMTP id
 j11-20020a37a00b000000b0069c08803625mr3814725qke.683.1649782730974; 
 Tue, 12 Apr 2022 09:58:50 -0700 (PDT)
Received: from localhost.localdomain (yal.riseup.net. [199.58.83.9])
 by smtp.gmail.com with ESMTPSA id
 8-20020ac85948000000b002e1cd3fa142sm29279666qtz.92.2022.04.12.09.58.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 12 Apr 2022 09:58:50 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 3/3] docs: Use correct list format
Date: Tue, 12 Apr 2022 16:56:20 +0000
Message-Id: <8115daac7967c01f8db8b203f5be98873b648a69.1649782409.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1649782409.git.development@efficientek.com>
References: <cover.1649782409.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::72c;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72c.google.com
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
X-List-Received-Date: Tue, 12 Apr 2022 16:58:54 -0000

Using '*' to prefix list items leads to undesirable display output for
at least the generation of the html documentation. Use the @itemize and
@item directives to get itemized list output.

Also fix some wording and punctuation issues.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 docs/grub.texi | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index e4124dea88..6fc8245f1c 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -836,22 +836,29 @@ use difficult disk access methods like ahci. Hence GRUB will warn if attempted
 to install into small MBR gap except in a small number of configurations
 that were grandfathered. The grandfathered config must:
 
-* use biosdisk as disk access module for @file{/boot}
-* not use any additional partition maps to access @file{/boot}
-* @file{/boot} must be on one of following filesystems:
-   * AFFS, AFS, BFS, cpio, newc, odc, ext2/3/4, FAT, exFAT,
+@itemize @bullet
+@item
+use biosdisk as disk access module for @file{/boot}
+
+@item
+not use any additional partition maps to access @file{/boot}
+
+@item
+@file{/boot} must be on one of following filesystems:
+   AFFS, AFS, BFS, cpio, newc, odc, ext2/3/4, FAT, exFAT,
    F2FS, HFS, uncompressed HFS+, ISO9660, JFS, Minix, Minix2, Minix3, NILFS2,
    NTFS, ReiserFS, ROMFS, SFS, tar, UDF, UFS1, UFS2, XFS
+@end itemize
 
 MBR gap has few technical problems.  There is no way to reserve space in
 the embedding area with complete safety, and some proprietary software is
 known to use it to make it difficult for users to work around licensing
-restrictions. GRUB works it around by detecting sectors by other software and
+restrictions. GRUB works around it by detecting sectors by other software and
 avoiding them and protecting its own sectors using Reed-Solomon encoding.
 
-GRUB team recommends having MBR gap of at least 1000 KiB
+GRUB team recommends having MBR gap of at least 1000 KiB.
 
-Should it be not possible GRUB has support for a fallback solution which is
+Should it not be possible, GRUB has support for a fallback solution which is
 heavily recommended against. Installing to a filesystem means that GRUB is
 vulnerable to its blocks being moved around by filesystem features such as
 tail packing, or even by aggressive fsck implementations, so this approach
-- 
2.25.1


