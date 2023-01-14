Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pGgSP-0003fc-EB
	for mharc-grub-devel@gnu.org; Sat, 14 Jan 2023 08:20:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1pGgSN-0003fP-N8
 for grub-devel@gnu.org; Sat, 14 Jan 2023 08:20:23 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1pGgSL-0002fu-Eu
 for grub-devel@gnu.org; Sat, 14 Jan 2023 08:20:22 -0500
Received: by mail-pj1-x1035.google.com with SMTP id
 z1-20020a17090a66c100b00226f05b9595so11877413pjl.0
 for <grub-devel@gnu.org>; Sat, 14 Jan 2023 05:20:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=+i7z4eYnhFgd3ddwZgbrZpbbGY/1ZhNTpn+hUZvqjOI=;
 b=ISMbS+aD5DKRom83KmrmGe0hUyQRb40QS5tl7KIYuGo9jQjje9akBRAWfQG5d1CWVQ
 hJKaDGdE64rcN63LWs26SCxAEOuNK312W11/O5w8UuXY/GQRndvAlzRizLwSvDfqnIHu
 SagzYOEapB9GVHrjm699mdy/Cz00hZBkuZ5Ok=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=+i7z4eYnhFgd3ddwZgbrZpbbGY/1ZhNTpn+hUZvqjOI=;
 b=RgkmVKVvMkcj3oK1EVQ6t4ZSoqPdIO8oEoVVKlwdTiKgk+VlIRAapP+dxYfRR/clN9
 E5vvMVNNELemo8yvpiY9NWmZ1X56MprYPX6U3v37R7ihJ0qydP1gxoB7sWEK2fisXVic
 Mi6Rqf70K5MYS3FZujx24xty6pKtE89MT67ztEC6e37fULiv3P+wq4FQeJbNMLBncBzs
 /IrsStsEzGaAy9DS01vI8HW6z/b5JpR5smfep3sAJ7As0eFLezwEg8nTPEEz4ILshQi0
 +NxT1t/VKosEuDNAcqT9/44PsGhWNMyl+0mmJK35Q0b6pDNR8MwAC0n/+5JFcAHAXtLS
 sdbg==
X-Gm-Message-State: AFqh2krS2gxnRbqIWNZgKJ3Zj90Wt30KRi53bQItZ4jXsROocLGsmqzb
 Yo6GVsANweeM/0R8JxBvWV2NNjUO2BxnjL3L
X-Google-Smtp-Source: AMrXdXsZSfmIdYmA3YL9PfC9TK5W9luK3zWMrb8lCfJqaUXqT69zy//zM2U+p1Sb5FGNBFb3v8dxJw==
X-Received: by 2002:a17:902:70cb:b0:189:cada:4294 with SMTP id
 l11-20020a17090270cb00b00189cada4294mr79672083plt.5.1673702418192; 
 Sat, 14 Jan 2023 05:20:18 -0800 (PST)
Received: from linkitivity.lan ([2001:4479:e000:e400:5197:d2e4:3e92:2a71])
 by smtp.gmail.com with ESMTPSA id
 h7-20020a170902680700b001895f7c8a71sm15981992plk.97.2023.01.14.05.20.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 14 Jan 2023 05:20:17 -0800 (PST)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: sudhakar@linux.ibm.com, steve@einval.com, list@eworm.de,
 Daniel Axtens <dja@axtens.net>,
 =?UTF-8?q?=D0=BF=D1=80=D0=BE=D0=B3=D1=80=D0=B0=D0=BC=D0=BC=D0=B8=D1=81=D1=82=20=D0=BD=D0=B5=D0=BA=D1=82?=
 <programmer11180@programist.ru>
Subject: [PATCH] f2fs: fix off-by-one error in nat journal entries check
Date: Sun, 15 Jan 2023 00:19:50 +1100
Message-Id: <20230114131950.537565-1-dja@axtens.net>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=dja@axtens.net; helo=mail-pj1-x1035.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sat, 14 Jan 2023 13:20:24 -0000

Oops. You're allowed to have up to n = NAT_JOURNAL_ENTRIES entries
_inclusive_, because the loop below uses i < n, not i <= n. D'oh.

Fixes: 4bd9877f6216 ("fs/f2fs: Do not read past the end of nat journal entries")
Reported-by: программист нект <programmer11180@programist.ru>
Tested-by: программист нект <programmer11180@programist.ru>
Signed-off-by: Daniel Axtens <dja@axtens.net>
---
 grub-core/fs/f2fs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/fs/f2fs.c b/grub-core/fs/f2fs.c
index df6beb544cbd..855e24618c2b 100644
--- a/grub-core/fs/f2fs.c
+++ b/grub-core/fs/f2fs.c
@@ -650,7 +650,7 @@ get_blkaddr_from_nat_journal (struct grub_f2fs_data *data, grub_uint32_t nid,
   grub_uint16_t n = grub_le_to_cpu16 (data->nat_j.n_nats);
   grub_uint16_t i;
 
-  if (n >= NAT_JOURNAL_ENTRIES)
+  if (n > NAT_JOURNAL_ENTRIES)
     return grub_error (GRUB_ERR_BAD_FS,
                        "invalid number of nat journal entries");
 
-- 
2.25.1


