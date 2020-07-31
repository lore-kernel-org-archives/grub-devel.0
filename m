Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k1TkN-000711-DW
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45306)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1TkL-0006vM-7t
 for grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:45 -0400
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c]:34788)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1TkJ-0005WJ-JC
 for grub-devel@gnu.org; Fri, 31 Jul 2020 08:02:44 -0400
Received: by mail-pl1-x62c.google.com with SMTP id o1so17198375plk.1
 for <grub-devel@gnu.org>; Fri, 31 Jul 2020 05:02:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=JNDJH35zFhDf7hY8edRpytkmXZ7R8zCpL7dUzsiWmQ4=;
 b=eA9VFjKOVV4L8xk8FFtEX8vQ9shL1HTZnVou4sib9Ludi4926JCvjpYH5MZqvFXHTK
 WABDnRSulT+RhTk6Jtlac6aTTUc4t3NfAWtlBLki1qmB92gF7NH79fcwZrfAUx+zJayp
 tR9enjquFfO0KDDcHnDaHKb+a1u5W8SA2mLunp7tMFkjpQjvPPfRejDOGLuPk8U/GkV4
 CdTTt06G7X4oH/5wN7uSGt6tT+qRtZlq01esWb6ykFHzeT/8yNtQXzAhn/3Lbm2cg66W
 ++rF4MmKJz4BRgG//T2I4L+J0B+jYxFHSU0czDUp2kGiKIkF2uoIVtwqAEJQWmFiiwQP
 /vAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=JNDJH35zFhDf7hY8edRpytkmXZ7R8zCpL7dUzsiWmQ4=;
 b=mEAVeDMHUVPQDHHCVLNMf7BSAmOZZuGynAV2dPpYG6Ah34uSI+16L/hmGFZwM8TxaA
 jhsC5c8DfWpm72Lm2yzUHmHpCBisn0HvPOwEobRWfFpW5o78zMIeB4ZCKlzIgul6f8fV
 FIQHl/l8PXijLLMboU9TO7kqveS8B43FRIKnqclyVJgzHsaj7+9mhPPjHLHnqFS/NQb1
 /+ZLV1XAYZhaGsy8AvbA1BbvUWPfU6G//17O4c0ilMscITedwo9wgbNFN2h8EAo0/NM0
 9y8TXSW+yUtW7lGrIJUszTb1Ux5pdx9n/UAAYeLvUdH+z7p8JO74XbtDf81ewhwsjFGD
 4+4w==
X-Gm-Message-State: AOAM530+NR7JqsdhmsHo8fx9TwJpQR6ZX4fJzmELliPOKH9VpXKALLoC
 YXDU2eBN9zAXp1Ql7eGxjJejLgmDyCg=
X-Google-Smtp-Source: ABdhPJy4Q0EgUnBtsNglaQf8jT4S8bQ5GCNQbP9LESV1IUDKYMPxiZyR/sK/X5+zAb3RRYHV+oaNOA==
X-Received: by 2002:a63:e017:: with SMTP id e23mr3384700pgh.125.1596196961662; 
 Fri, 31 Jul 2020 05:02:41 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id o4sm9781590pfd.25.2020.07.31.05.02.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 31 Jul 2020 05:02:41 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Patrick Steinhardt <ps@pks.im>
Subject: [CRYPTO-LUKS v1 09/19] cryptodisk: Unregister cryptomount command
 when removing module.
Date: Fri, 31 Jul 2020 07:01:50 -0500
Message-Id: <344477fd36484d42c34e0d0aa9ddb194aae4ff46.1596196383.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1596196383.git.development@efficientek.com>
References: <cover.1596196383.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=development@efficientek.com; helo=mail-pl1-x62c.google.com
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
X-List-Received-Date: Fri, 31 Jul 2020 12:02:45 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index e7a4b8082..263ca2e1a 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -1319,5 +1319,6 @@ GRUB_MOD_FINI (cryptodisk)
 {
   grub_disk_dev_unregister (&grub_cryptodisk_dev);
   cryptodisk_cleanup ();
+  grub_unregister_extcmd (cmd);
   grub_procfs_unregister (&luks_script);
 }
-- 
2.25.1


