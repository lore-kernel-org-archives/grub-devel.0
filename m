Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lCw1T-00062d-V5
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2021 22:00:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:38056)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCw1Q-0005zD-Nk
 for grub-devel@gnu.org; Thu, 18 Feb 2021 22:00:00 -0500
Received: from mail-qk1-x733.google.com ([2607:f8b0:4864:20::733]:36740)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCw1P-0005Re-1D
 for grub-devel@gnu.org; Thu, 18 Feb 2021 22:00:00 -0500
Received: by mail-qk1-x733.google.com with SMTP id v206so4365356qkb.3
 for <grub-devel@gnu.org>; Thu, 18 Feb 2021 18:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=GhKkhfj5xzdinNc0LmLGLbUc24VE/KbeI4dWAdvXAyY=;
 b=MpYZwvfcJhkvFoU/y1kgkv5G9wJZeuVA2SJQg+J2h5lSVcwoKBZMsmVYc9s9BtpcFW
 GMHaLmhkU1fw1IPrFZIJRUgjIaE+Jxbesp8GnJdyz1GbEws9iw/2JSbMrsww3VbMXr6B
 wZgL34ruzdqXrnyoHbCK9NKA35Sv+j/cyLBoZH+2P9GqMT+tRe34K7rdPGjiaFyHjghb
 PCg23K/F95/q7jY/5l2Vrhf1y85PxSlB/KeV4yCl2gfZXJyx8ldcndX/S48Ha6wo8xuV
 gFDAJi+O2RV75VB8BURGcVGb58UxCXFWISJ72Pok6wNsnyl96nUOrm9OUwRJuTRWTbaY
 3U/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=GhKkhfj5xzdinNc0LmLGLbUc24VE/KbeI4dWAdvXAyY=;
 b=S0owvD7oYYgOJqBrKGQSso1OwePRjnDA5ZFIY+5vuW8d9pia0Wq2AzQAllnpEazIjO
 MR7BaaKK+qc6DO05sXSdsDb6+VDNt4ocqCrBWPBEhTrt+GsRWNzElTvEMaPIdDx0ZYgm
 Cm4frF5sin0O3NSKWnpPS2zTTh3L7v/LtZr4SAS3qAAvfDvSUn29tNT5e+RnYbfRYDcb
 u3zPJNVo3h31fraPJNWDKGAnPRdohO81wBcTLI7SzDl6q8KrDd45ukmV2j1UIA939EB4
 gDk612uefn1qEJjgL3lAv12zVtfVEofXpjOrsAV0fO6wPqAvnW9iWDN82WoDm7+B9Oxp
 NtNQ==
X-Gm-Message-State: AOAM530L3+9nw3y9CK5HkvVZuPBicjKADmTWN8bkA/tuh6DU1xnOIM4l
 ISb6t7eYnR/bcVwBW15htq/voABAZQ2PZA==
X-Google-Smtp-Source: ABdhPJwGgivw4HepydlENji2UjkBwlXwa8puoTOBB6owjYU+UHxYZlH4foQGKjVdz8mTNeEffN98xA==
X-Received: by 2002:a37:620f:: with SMTP id w15mr7431611qkb.63.1613703597961; 
 Thu, 18 Feb 2021 18:59:57 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:c323:c101:d96b:34f1])
 by smtp.gmail.com with ESMTPSA id b17sm2468294qtq.56.2021.02.18.18.59.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 18 Feb 2021 18:59:57 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [CI 02/17] tests: Fix partmap_test for arm*-efi,
 disk numbering has changed
Date: Thu, 18 Feb 2021 20:59:21 -0600
Message-Id: <7f5584897677910fc92e677b8f2578597e7d1902.1613698435.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1613698435.git.development@efficientek.com>
References: <cover.1613698435.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::733;
 envelope-from=development@efficientek.com; helo=mail-qk1-x733.google.com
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
X-List-Received-Date: Fri, 19 Feb 2021 03:00:01 -0000

Perhaps using a newer UEFI firmware is the reason for the created test disk
showing up as hd2 instead of hd3.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/partmap_test.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/partmap_test.in b/tests/partmap_test.in
index 6ef518b0a..7353dc70e 100644
--- a/tests/partmap_test.in
+++ b/tests/partmap_test.in
@@ -89,7 +89,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
 	disk=arc/scsi0/disk0/rdisk0
 	;;
     arm*-efi)
-	disk=hd3
+	disk=hd2
 	;;
     *)
 	disk=hd0
-- 
2.27.0


