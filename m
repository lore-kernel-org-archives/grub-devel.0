Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lRkx1-0007lj-4w
	for mharc-grub-devel@gnu.org; Wed, 31 Mar 2021 20:12:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33640)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lRkww-0007h7-OE
 for grub-devel@gnu.org; Wed, 31 Mar 2021 20:12:38 -0400
Received: from mail-oi1-x230.google.com ([2607:f8b0:4864:20::230]:43683)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lRkwv-0001M3-2P
 for grub-devel@gnu.org; Wed, 31 Mar 2021 20:12:38 -0400
Received: by mail-oi1-x230.google.com with SMTP id n8so26392oie.10
 for <grub-devel@gnu.org>; Wed, 31 Mar 2021 17:12:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=tFfGeal1yUGj2TZxAhhR8HhPbDRZKjbdQRL0LfGHNTo=;
 b=GgCd4134DYEfYiHtQxkfXtLNK6QXji0wt2+q9goqdYZWwQQXLybB04ECea72FDhc4V
 HSY9/gB0rUlLOypkZj0tMdSo0p8UUtKyfNZf1/5dg3j6obrI8tcuBzeoYseMAz1cEIpc
 ScuBp5ELZSAjuEKSpNABmz1969Z8qNkdQrTScsbtVG1RmFXqCa0p6LJGsRlgGkHmmbgg
 bZ278V9x/Geux+CdsTxurtDxdY+kFflY8ZlaN5WKuK3mYJpGXAAQABA+Zk8Qu85ELwnk
 WHqwR6sk79t9ih2q8HDutw216WbYO8d77izTrdfYpQuWHQ0GMDn+QYn6/driPofVnEyE
 mmZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=tFfGeal1yUGj2TZxAhhR8HhPbDRZKjbdQRL0LfGHNTo=;
 b=hmzloRLpaZ74If7+2dzIa8YCArm2PyJhpdqhW2UIV0JquL485UgyOEPyI5gtMmCJRF
 gFHP5ieSMm7nyJLbj7+LBFV8ImdaQBkvSNwnHNwOt+BRKFcIgdrPzjAj1LEaPmCtN4Ox
 b88wFX43GS4VNJOVkbt4URLYwUDMQ8Ha0KzaVmHi9VmPLtk4zg7MzwDSk172Io6Gm4j8
 S2+Mb18/W6OFVUA958aLKUmesZlrLJ/A6tu6ZSFhGAzaHwr7fsbskmmgfjTQK8+Ooyp7
 BeFQsO97bRmeuvjgEEiMC/BE5+UaRFffctAg8EA8jQ8T5ANzyQLNy/4pPllT95zv87o4
 G5UA==
X-Gm-Message-State: AOAM530FXM5mX1rFMUivJmJ74Td4tTTmjIgI839rPNmFwdgW8loumRxt
 ExvwXfHtNAWJDqBBW16WTa5fOY1PPHk+8g==
X-Google-Smtp-Source: ABdhPJxbZSftm83n4geOvYprBF77/Um2fnheVt+hRCzV+07AL3PtUy8T4d49Y66vq0fxvzrErDu/nA==
X-Received: by 2002:aca:eb82:: with SMTP id j124mr3959508oih.57.1617235955733; 
 Wed, 31 Mar 2021 17:12:35 -0700 (PDT)
Received: from localhost.localdomain
 ([2605:a601:ab16:db00:1cb0:2038:b70a:65b5])
 by smtp.gmail.com with ESMTPSA id h18sm746900oov.43.2021.03.31.17.12.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 31 Mar 2021 17:12:35 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/2] docs: Conform badmem and cutmem description indentations
 with other commands
Date: Wed, 31 Mar 2021 19:11:53 -0500
Message-Id: <0fbdbd3a737afe5f8d4fb2534a8154d813c6def9.1617235760.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1617235760.git.development@efficientek.com>
References: <cover.1617235760.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::230;
 envelope-from=development@efficientek.com; helo=mail-oi1-x230.google.com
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
X-List-Received-Date: Thu, 01 Apr 2021 00:12:38 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 docs/grub.texi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 93ae12a88..e2c58415a 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -4125,7 +4125,6 @@ can be changed only when using @samp{gfxterm} for terminal output.
 
 @deffn Command badram addr,mask[,addr,mask...]
 Filter out bad RAM.
-@end deffn
 
 This command notifies the memory manager that specified regions of
 RAM ought to be filtered out (usually, because they're damaged).  This
@@ -4147,6 +4146,7 @@ The command is similar to @command{cutmem} command.
 Note: The command is not allowed when lockdown is enforced (@pxref{Lockdown}).
       This prevents removing EFI memory regions to potentially subvert the
       security mechanisms provided by the UEFI secure boot.
+@end deffn
 
 @node blocklist
 @subsection blocklist
@@ -4317,7 +4317,6 @@ specified without dash separators.
 
 @deffn Command cutmem from[K|M|G] to[K|M|G]
 Remove any memory regions in specified range.
-@end deffn
 
 This command notifies the memory manager that specified regions of RAM ought to
 be filtered out. This remains in effect after a payload kernel has been loaded
@@ -4330,6 +4329,7 @@ The command is similar to @command{badram} command.
 Note: The command is not allowed when lockdown is enforced (@pxref{Lockdown}).
       This prevents removing EFI memory regions to potentially subvert the
       security mechanisms provided by the UEFI secure boot.
+@end deffn
 
 @node date
 @subsection date
-- 
2.27.0


