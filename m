Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nIHO0-0004H0-W9
	for mharc-grub-devel@gnu.org; Thu, 10 Feb 2022 16:53:58 -0500
Received: from eggs.gnu.org ([209.51.188.92]:50260)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nIHNt-0004Dv-Uj
 for grub-devel@gnu.org; Thu, 10 Feb 2022 16:53:50 -0500
Received: from [2607:f8b0:4864:20::f33] (port=37395
 helo=mail-qv1-xf33.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nIHNp-0008Ll-VQ
 for grub-devel@gnu.org; Thu, 10 Feb 2022 16:53:49 -0500
Received: by mail-qv1-xf33.google.com with SMTP id a19so6522253qvm.4
 for <grub-devel@gnu.org>; Thu, 10 Feb 2022 13:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=PAr38Ou38V+VXREGl7ytJJeQJtgAPLa1eA0X/o/n7/E=;
 b=zkGYlM66bnl3C0CWNbYMAsBmULq7hiYeG5CAeK74y5EFLmfQB0Yfc2Ar1aOjTEyDLj
 KwjGdgCIyrm1tQHs3zAYZWFDFrV01orIsKuBU6hDLX9AGWr4K56ZpmK16Z8pP2FlVGRc
 p5qmoF2uX1qohbm5E/32HyAtAGWQjeBJ2/FeTxcxiQ84xkuypPnokRCUnkDmyiXu8Zha
 /EVY3nZzNN9QmZkD5zcgZsCX+v9XabyqUpBi9JHOV78PjyjzLVoq9VSUhODi08qu/N1P
 TYSj6eOaKxLDAbqUtCraCePfvcTe/uWTbVMV4XPcIW5otg3HShlPtqM7GbM5ftBtEyoc
 JkSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=PAr38Ou38V+VXREGl7ytJJeQJtgAPLa1eA0X/o/n7/E=;
 b=GqmVXwBnH7QRY3R3963KJ/goR/RvV6yotej9CrZ6CyJIOvGxGY/PZ4M441wCOwAuCI
 RqZf8aPjrfWq3Y/cOEbnSQ2ehHpMuxK6QMEH/iOTRgpoT7tUkufYhOPWBPhdWidIzHHj
 P24cZtvboN9OZICBg29w9SiQ6l39jSdHzYoOXzs/fnN8k14yaiSkSsg0e55KrrJW+bJT
 8WCNeGMwym9eXxCLKRJeZIMPq4lmsinxLtTPh8i6FkNGBYbVidhPYdrRlQM3ah1biXTf
 SCvY28tUp6h7iJJnlxvBEUjR/7P1Ii3yGzmQkG5YVn7GCODomEcF0nDuKvvt3JcxJVoT
 LRfQ==
X-Gm-Message-State: AOAM533r7wU/xwCbwHjlqi5bWmAWs8KcFgnTgyWxvIFVItp3h1uQdwv3
 tyNqFHF7lFOZ+xLpDQAmoo/njw==
X-Google-Smtp-Source: ABdhPJweIP0Wtit3MEecBEinP4rvK1A5rJiI1Qg7KDsdQ17TQ+YdarWQYukQ+I42KsxKKZO9rDWBbA==
X-Received: by 2002:ad4:5bc8:: with SMTP id t8mr6636580qvt.118.1644530023982; 
 Thu, 10 Feb 2022 13:53:43 -0800 (PST)
Received: from localhost.localdomain (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id j15sm11740363qta.83.2022.02.10.13.53.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Feb 2022 13:53:43 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 14/15] grub-shell: Use malta qemu-mips machine type instead
 off non-existant indy
Date: Thu, 10 Feb 2022 15:51:31 -0600
Message-Id: <799fbdfd04be74545b726d9364739e74584197d5.1644528774.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1644528774.git.development@efficientek.com>
References: <cover.1644528774.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f33
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f33;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf33.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Thu, 10 Feb 2022 21:53:50 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/util/grub-shell.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/util/grub-shell.in b/tests/util/grub-shell.in
index 3e07b5679..3df74cbe2 100644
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


