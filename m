Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n3rwA-00017M-Nl
	for mharc-grub-devel@gnu.org; Sat, 01 Jan 2022 22:53:38 -0500
Received: from eggs.gnu.org ([209.51.188.92]:40218)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n3rw9-00012O-06
 for grub-devel@gnu.org; Sat, 01 Jan 2022 22:53:37 -0500
Received: from [2607:f8b0:4864:20::72a] (port=40843
 helo=mail-qk1-x72a.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n3rw7-0007HM-FB
 for grub-devel@gnu.org; Sat, 01 Jan 2022 22:53:36 -0500
Received: by mail-qk1-x72a.google.com with SMTP id w27so22150954qkj.7
 for <grub-devel@gnu.org>; Sat, 01 Jan 2022 19:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=yhKnQtVPaseVBI13k8UqROOl80S7/Gl3Di8I8aOLTxc=;
 b=NSzDRB5nSoBxl+e4oI1owwHHwdy0XokCOKfMRRZ7WdxzRjHOQEGTn7SkquWjG6cc8J
 dWllCavv0ZrqeBOgKh++djXuCzqny7dmpGqbYw3+jOr+7RZZNAhP5uFOI8+nLrjLqu2J
 xbRi/CiSbyG6wFKymZlir74b3k4S0C3tg6sdeZJrOkvDiD7cq6hinmWYXzmY3oPTq+QS
 cfLZt3HvmcZ84tLUF8394InuIP382kc/05lGCvHy5Q+B+4ee3mYIsGZ9aaLtrP/dwmDB
 KtU7/hDiszbNSPJoiDNgXkEZ7w9KJvJZK2j+Sw1uZa6kR6ajaqWbftfelAtK6YR+0UAt
 RlUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=yhKnQtVPaseVBI13k8UqROOl80S7/Gl3Di8I8aOLTxc=;
 b=JS47FchVP9bvVCoBGXshec05Oapn5t2IOZ7MMyEM0YSgGOiFaWZktlyFk1QFM38Bjo
 MDCRxAAwcGvTEEKLW7pTbSv763dWryGXFxEoYihPCIfbrwBaPyc9SV1rFg8RebwNnDOJ
 6zKxdB8EQ49hd/KCsZYpGxApI1ZTp84qlaO9vXZo8vw9CDaCbfEl0CPdNSNd2rRyxXCl
 NKGHLE98I/+2JjiOokLwQo6HE66WkZnGNmys9nXH0Nqy6Wbqf26Qia/zJzZv0Q0eswot
 //4AgeYT+HfH5FONu6yzFso4R4poStmeDla8OqWpxnm74ChGgo0E+7Yc7LToCxIxG603
 8aRg==
X-Gm-Message-State: AOAM53067/9dA7ma8Fx2l70F9gLP876KTtxWociqzgIeqriSd5ZgXCpf
 ocR7TBkGjEUsKO9ZRXtdlkIkEQV0WDflTQ==
X-Google-Smtp-Source: ABdhPJz1Q1h1A2k4D7hadOvF+O8Cp/ho6E5LRVzRcR7Oj4XoNy5bpnu0Bo13RSjNFI6B6Vand7I42w==
X-Received: by 2002:a37:9204:: with SMTP id u4mr29344439qkd.199.1641095614663; 
 Sat, 01 Jan 2022 19:53:34 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id bm25sm25187775qkb.4.2022.01.01.19.53.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 01 Jan 2022 19:53:34 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, John Lane <john@lane.uk.net>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v8 6/7] cryptodisk: Improve cryptomount short help string
Date: Sat,  1 Jan 2022 21:52:59 -0600
Message-Id: <62f04499cc926cdc7a38309abefe13738bd0bfed.1641092534.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1641092534.git.development@efficientek.com>
References: <cover.1641092534.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::72a
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::72a;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72a.google.com
X-Spam_score_int: 8
X-Spam_score: 0.8
X-Spam_bar: /
X-Spam_report: (0.8 / 5.0 requ) DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Sun, 02 Jan 2022 03:53:37 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index ea8ed20e2..319c84a6c 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -1481,7 +1481,9 @@ GRUB_MOD_INIT (cryptodisk)
 {
   grub_disk_dev_register (&grub_cryptodisk_dev);
   cmd = grub_register_extcmd ("cryptomount", grub_cmd_cryptomount, 0,
-			      N_("[-p password] [-H file] <SOURCE|-u UUID|-a|-b>"),
+			      N_("[-p password] [-k keyfile] [-O keyoffset]"
+				 " [-S keysize] [-H file]"
+				 " <SOURCE|-u UUID|-a|-b>"),
 			      N_("Mount a crypto device."), options);
   grub_procfs_register ("luks_script", &luks_script);
 }
-- 
2.27.0


