Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lCvpV-0006ca-TC
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2021 21:47:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35782)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCvpQ-0006Qq-2D
 for grub-devel@gnu.org; Thu, 18 Feb 2021 21:47:36 -0500
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734]:34350)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCvpK-00009c-EY
 for grub-devel@gnu.org; Thu, 18 Feb 2021 21:47:35 -0500
Received: by mail-qk1-x734.google.com with SMTP id t63so4353706qkc.1
 for <grub-devel@gnu.org>; Thu, 18 Feb 2021 18:47:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=oc80lgwa4IQWsMU+p3qjN/Uym0t0VOFRlUqraKhmfZE=;
 b=rlJ0rcw26Q6/RakISOijBRzQcHPvEmzzYgap5p3bHpNtT77HPP2aFmR1os9KkmZ7FZ
 VJlGZXXtGN7fVpHebzRkwHYO2BlKOZhCUSnhS4LWJZ5lXCz9fbQiBD+w9FWibcPwMm05
 fWn3Nu9b+Z8Bqx60eM6JUAr/kqG1P2Jk+jWJoogtc2qZT/JQU4kD3PzxxD5fUvorzEW1
 WO9PSRwvj+d483DHEvbXMOlaZhaXQ0168rq9mtWCDYQUxjCrGg1rGv78c1ikM5Sr4VPz
 NQU3Kqm1CJOq/vEBQ87Yo5/9XghhvFT3RS0Px4xBxO1uH0s9KhWjmUEiIppLJCzqCL4p
 N2AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=oc80lgwa4IQWsMU+p3qjN/Uym0t0VOFRlUqraKhmfZE=;
 b=L9fnE1GUuWKH02UHZQX7DFJpvM0w6rTdYZC4IHiB809a9R8y2I0dxPJjJyNnE+PvQB
 HOaFsvcvodkFxKzOMg/D+xMXmgTpyPqmjtqAzfLyTDTJdEsa5LDySMQysIxhR7sXLH43
 bGogLQv1FU13WbHmmqAiyJny3GFTQuTaYf8N/KTvetv6oYie5Y5Nj0Yx6Hlwiry/cJoV
 reEWQv6qt55ZEX3YxGO1mR5TshGnlNlcLAdEAPpxN/BTWLDMdr2cnQE+hCUSnrjaeFtL
 r2p57Q9bN3damcRIfs/58yVVmya5nu5PV+C5PMV433C8rlfQ1QX72LECPK+0dyEMcCay
 qF7g==
X-Gm-Message-State: AOAM532HizmJ6EO+iJt3K6kqJxr4Ma0FYCnCjaC11TOeV7TiW0VFA0k+
 T8s7Y74GkULGStdHcHi/dYrPGsmUdhnrEA==
X-Google-Smtp-Source: ABdhPJxomvM7HX41Y6ABJa3AuM1XXo1SeQLj9FrsxK8Y9CuXbSg7mvnnv5Qix7HOylJJ81PvZuG3eQ==
X-Received: by 2002:a37:82c4:: with SMTP id e187mr7644802qkd.181.1613702849044; 
 Thu, 18 Feb 2021 18:47:29 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:c323:c101:d96b:34f1])
 by smtp.gmail.com with ESMTPSA id y2sm5341515qkj.56.2021.02.18.18.47.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 18 Feb 2021 18:47:28 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 11/13] error: Use format code PRIuGRUB_UINT64_T for 64-bit
 typed fileblock in grub_error
Date: Thu, 18 Feb 2021 20:47:12 -0600
Message-Id: <4b8b7ecee324f59fab3f21d48d10a155b6f9fb7d.1613700218.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1613700218.git.development@efficientek.com>
References: <cover.1613700218.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::734;
 envelope-from=development@efficientek.com; helo=mail-qk1-x734.google.com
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
X-List-Received-Date: Fri, 19 Feb 2021 02:47:36 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/fs/hfsplus.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/grub-core/fs/hfsplus.c b/grub-core/fs/hfsplus.c
index 9c4e4c88c..b538f52e0 100644
--- a/grub-core/fs/hfsplus.c
+++ b/grub-core/fs/hfsplus.c
@@ -188,7 +188,8 @@ grub_hfsplus_read_block (grub_fshelp_node_t node, grub_disk_addr_t fileblock)
 	  || !nnode)
 	{
 	  grub_error (GRUB_ERR_READ_ERROR,
-		      "no block found for the file id 0x%x and the block offset 0x%x",
+		      "no block found for the file id 0x%x and the block"
+		      " offset 0x%"PRIuGRUB_UINT64_T,
 		      node->fileid, fileblock);
 	  break;
 	}
-- 
2.27.0


