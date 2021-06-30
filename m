Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lyVm5-00006I-MS
	for mharc-grub-devel@gnu.org; Wed, 30 Jun 2021 04:40:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53678)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1lyVm3-0008WK-Ia
 for grub-devel@gnu.org; Wed, 30 Jun 2021 04:40:47 -0400
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b]:41544)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1lyVm1-0003Si-Sj
 for grub-devel@gnu.org; Wed, 30 Jun 2021 04:40:47 -0400
Received: by mail-pg1-x52b.google.com with SMTP id m26so1549751pgb.8
 for <grub-devel@gnu.org>; Wed, 30 Jun 2021 01:40:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=36YqXBuyQgyBvVfy56scyGz9xOWWU/PuYwX4DVEFAVc=;
 b=mDgHNHsaNsT+nj33txQB3/LXJ48o96M5yY9foKOA4tJcAWy1c+ucgXodl6G3d7ZrUp
 9ZBfT8ccBxeVTuhIGggpFCI6LCe6afP4MDMnxnXy88rXmcsgZUQ/lRSCxqRe6/x5SjOS
 UNIS1/aPNqNWvXJs+l1k9W7qLSCjKehLeuY7g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=36YqXBuyQgyBvVfy56scyGz9xOWWU/PuYwX4DVEFAVc=;
 b=LP5H12qsPD9ZQNSx5rAwn5otKLHEbp5mJFAuDcGMHKOoExKIT5kLLS5Zh6e44XmMTu
 /xB3CywYa1JW2jX/1DZoyrq4naedohtVMMKGhs21nFA19LynvEoJl6ZiOEJ3Hktb8byX
 fhjLyAgXLmBNAZEbPN2aATPLQnvPdRbpkV18smsI4Be5OI86YO9gfNSlVpWFsp7N5aMO
 8Eug2nh3aG0ki57m61BiqeaoeJ3UfoZiyqUNk/JjlTJ6zNJ+OdEPlXjhnPULwFdO7krS
 chtekXKNuTilNkzY9MCeVxDFO1pHyZJksYjUH74R6OzWAqauMLFfeyH2Pp0n49cxxOjS
 0Big==
X-Gm-Message-State: AOAM5302TECVO9Wq8xUOWP0J8si6caIvp9B4n33du436ODqXnGvwIhhn
 ANc21qr0HU7mMjmH8Vaxc3+Cpzc9Xn/aHw==
X-Google-Smtp-Source: ABdhPJyj3Pf1WHQoQFXRE0qqzPiRKM0DP/uIAzCQBmD47iglvqqOdho60BckDY6z8ynQVapWSs45sQ==
X-Received: by 2002:a63:445b:: with SMTP id t27mr33038377pgk.413.1625042444252; 
 Wed, 30 Jun 2021 01:40:44 -0700 (PDT)
Received: from localhost ([203.206.29.204])
 by smtp.gmail.com with ESMTPSA id g123sm15685621pfb.187.2021.06.30.01.40.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Jun 2021 01:40:43 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: rashmica.g@gmail.com, alastair@d-silva.org, nayna@linux.ibm.com,
 Daniel Axtens <dja@axtens.net>
Subject: [PATCH v2 01/22] ieee1275: drop HEAP_MAX_ADDR, HEAP_MIN_SIZE
Date: Wed, 30 Jun 2021 18:40:10 +1000
Message-Id: <20210630084031.2663622-2-dja@axtens.net>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20210630084031.2663622-1-dja@axtens.net>
References: <20210630084031.2663622-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=dja@axtens.net; helo=mail-pg1-x52b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-List-Received-Date: Wed, 30 Jun 2021 08:40:48 -0000

HEAP_MAX_ADDR is confusing. Currently it is set to 32MB, except
on ieee1275 on x86, where it is 64MB.

There is a comment which purports to explain it:

/* If possible, we will avoid claiming heap above this address, because it
   seems to cause relocation problems with OSes that link at 4 MiB */

This doesn't make a lot of sense when the constants are well above 4MB
already. It was not always this way. Prior to
commit 7b5d0fe4440c ("Increase heap limit") in 2010, HEAP_MAX_SIZE and
HEAP_MAX_ADDR were indeed 4MB. However, when the constants were increased
the comment was left unchanged.

It's been over a decade. It doesn't seem like we have problems with
claims over 4MB on powerpc or x86 ieee1275. (sparc does things completely
differently and never used the constant.)

Drop the constant and the check.

The only use of HEAP_MIN_SIZE was to potentially override the
HEAP_MAX_ADDR check. It is now unused. Remove it.

Signed-off-by: Daniel Axtens <dja@axtens.net>
---
 grub-core/kern/ieee1275/init.c | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/grub-core/kern/ieee1275/init.c b/grub-core/kern/ieee1275/init.c
index d483e35eed2b..c5d091689f29 100644
--- a/grub-core/kern/ieee1275/init.c
+++ b/grub-core/kern/ieee1275/init.c
@@ -45,9 +45,6 @@
 #include <grub/machine/kernel.h>
 #endif
 
-/* The minimal heap size we can live with. */
-#define HEAP_MIN_SIZE		(unsigned long) (2 * 1024 * 1024)
-
 /* The maximum heap size we're going to claim */
 #ifdef __i386__
 #define HEAP_MAX_SIZE		(unsigned long) (64 * 1024 * 1024)
@@ -55,14 +52,6 @@
 #define HEAP_MAX_SIZE		(unsigned long) (32 * 1024 * 1024)
 #endif
 
-/* If possible, we will avoid claiming heap above this address, because it
-   seems to cause relocation problems with OSes that link at 4 MiB */
-#ifdef __i386__
-#define HEAP_MAX_ADDR		(unsigned long) (64 * 1024 * 1024)
-#else
-#define HEAP_MAX_ADDR		(unsigned long) (32 * 1024 * 1024)
-#endif
-
 extern char _start[];
 extern char _end[];
 
@@ -183,12 +172,6 @@ heap_init (grub_uint64_t addr, grub_uint64_t len, grub_memory_type_t type,
   if (*total + len > HEAP_MAX_SIZE)
     len = HEAP_MAX_SIZE - *total;
 
-  /* Avoid claiming anything above HEAP_MAX_ADDR, if possible. */
-  if ((addr < HEAP_MAX_ADDR) &&				/* if it's too late, don't bother */
-      (addr + len > HEAP_MAX_ADDR) &&				/* if it wasn't available anyway, don't bother */
-      (*total + (HEAP_MAX_ADDR - addr) > HEAP_MIN_SIZE))	/* only limit ourselves when we can afford to */
-     len = HEAP_MAX_ADDR - addr;
-
   /* In theory, firmware should already prevent this from happening by not
      listing our own image in /memory/available.  The check below is intended
      as a safeguard in case that doesn't happen.  However, it doesn't protect
-- 
2.30.2


