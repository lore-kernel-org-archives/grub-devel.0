Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lCw1g-0006SG-TC
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2021 22:00:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:38256)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCw1c-0006J3-6g
 for grub-devel@gnu.org; Thu, 18 Feb 2021 22:00:12 -0500
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830]:41884)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCw1a-0005ZN-45
 for grub-devel@gnu.org; Thu, 18 Feb 2021 22:00:11 -0500
Received: by mail-qt1-x830.google.com with SMTP id z32so3028667qtd.8
 for <grub-devel@gnu.org>; Thu, 18 Feb 2021 19:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=Wzj/mBNvJJOfsTGXpDQ0mzDBa00Wo/LOrTvPz0e8RpY=;
 b=JnjpkwV2yyECtkEt8aeDHqBtT1qNxkiwQEeuXNvmkr9SKoqWeMcE4GZMGq4IPjg0qT
 c4x2U2lLAiiDDjVXWtYmoVWFr8VG27DkiTZ/wGQDI1+a45OVYrEivn4H4xNVTsQv899m
 CAxlJhT2mUk2Ij4ozL1JMGN+LiD+crDBl5vLDdodZJp5WFDk9Ly1zozR9emyZtyrsG2v
 qQaACBLZPVZGjQ/+JqFz407ZIlTH48RrNyQLdggSOP2zxdp0Ugh0tbAEMmS/PZAIqpD2
 pp7DuvtwHvSUwXyJ56SnbmKvmlwzU0qsCDCQCzpjKbHfQNzJ4NUoM8oy6qPDnMMtXNqn
 4etw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=Wzj/mBNvJJOfsTGXpDQ0mzDBa00Wo/LOrTvPz0e8RpY=;
 b=k7U+DqiY7fy1CR1E047ZiyWgCdAsWYST5QDaMidU1fX9EQwC7DNbAuWhDup7pQLUmC
 PZztB4jXZ+/DPWz4GOOJ0cUhkcSazKPGLW4KVHcbHzsA9eqinQl3arykO2V9N2a8iAc1
 qAdvQPWSDL9zkvHGeh63sq5BpadGK8PTYQJKDqea9qK25I/ZA4Tz1TXg4Dnb2KWXUXP/
 mujE0yV+RREF9pbZafE5WqVEmWqtX6o6lakWqB7qUxHBVlD+nCGmecnH9O7hH0UuY/gY
 WCrDsZ7IJcuSxDRd4y36Cjn9wIQL9TflyM5etnM8agVaAktVBUITTif4xknxkxUSH7G6
 FEdg==
X-Gm-Message-State: AOAM533SB3GMtujfTnKcB20TTqMHpEy6LVN5XMetQZPspc9WxCfhz9sP
 i2UI8wa/eekgaArkmA2+IoNekMSj4ZgF2w==
X-Google-Smtp-Source: ABdhPJwxF2zuYVLNvqy8LCpN6bEdcrqO1+aKWa4+bMin+ZJPzvbQZglLfcqeZhohdkYZH6TVkCYEBA==
X-Received: by 2002:ac8:5a43:: with SMTP id o3mr7084607qta.222.1613703608859; 
 Thu, 18 Feb 2021 19:00:08 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:c323:c101:d96b:34f1])
 by smtp.gmail.com with ESMTPSA id b17sm2468294qtq.56.2021.02.18.19.00.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 18 Feb 2021 19:00:08 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [CI 14/17] grub-shell: Use malta qemu-mips machine type instead off
 non-existant indy
Date: Thu, 18 Feb 2021 20:59:33 -0600
Message-Id: <01819f68be1c75eca6e41a4ef5f806ac1de665f4.1613698435.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1613698435.git.development@efficientek.com>
References: <cover.1613698435.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::830;
 envelope-from=development@efficientek.com; helo=mail-qt1-x830.google.com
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
X-List-Received-Date: Fri, 19 Feb 2021 03:00:12 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-shell.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
index 211bfdb95..332fae704 100644
--- a/tests/util/grub-shell.in
+++ b/tests/util/grub-shell.in
@@ -119,7 +119,7 @@ case "${grub_modinfo_target_cpu}-${grub_modinfo_platform}" in
     mips-arc)
 	boot=cd
 	qemu=qemu-system-mips64
-	qemuopts="-M indy $qemuopts"
+	qemuopts="-M malta $qemuopts"
 	serial_port=arc/serial0/line0
 	console=
 	trim=1
-- 
2.27.0


