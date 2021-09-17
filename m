Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mRMuO-0005gQ-29
	for mharc-grub-devel@gnu.org; Fri, 17 Sep 2021 19:04:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59250)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mRMuK-0005Ya-8Y
 for grub-devel@gnu.org; Fri, 17 Sep 2021 19:04:36 -0400
Received: from mail-io1-xd2e.google.com ([2607:f8b0:4864:20::d2e]:36675)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mRMuI-0005ps-LU
 for grub-devel@gnu.org; Fri, 17 Sep 2021 19:04:35 -0400
Received: by mail-io1-xd2e.google.com with SMTP id q3so14068223iot.3
 for <grub-devel@gnu.org>; Fri, 17 Sep 2021 16:04:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=4casivlJmQHcpjbctjK9esmoqNE2T2TBHBVzEHjf9a4=;
 b=yCkX9nOuc1Kqtyui3QQzgElqrws3JH6NenwSPoSLSh4407AwdtFYxDXZ6Xj60EwYxC
 jHSWo3WDT9lJZW6Af9zAiepbL5bhUB027+kOGWij8V4ns26+LNLc5nbNYbtMhUTdmZ5v
 nLfNlLqj74dk0j1MkkYzAGlJEcsKO5xnmofiyCwgb2eErdekknacXnOocJxQQ840gnQa
 SB3qD90ViF7hyPYh3+/bdaz0lBtY7ka3Pg8iqUbthp3MszD+4dkReJyD7MeQuoFJMrP/
 VVd2WiNrAqOpwr7DrhSsjL67qzO/4yH9Dol3oMSQmjVOxbrbdwZGhFftv8FNEHP/Ms6K
 YBCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=4casivlJmQHcpjbctjK9esmoqNE2T2TBHBVzEHjf9a4=;
 b=a27SP3+Sjwet1KATT4uUE/gQC1PWcruGBOz0VqxaDzvboKdM9xirI002MFrYKjEaiX
 8Qt2AFi27KZdlqFcbzqkiSAVfJgPN1gvy52811q4cWRyeFQqrVmV2rOHGZ6Uq5qJNKRw
 f8GrHDpvSOAJgmQKp3H/NMOoTdpagSahXHy/2fturG586kMkQ334DdRHLu/HuuCmCmmc
 JWFvitI/ZTZe+VgEIgP+dqodVZ9QSv+W2IWoBcZ1gfUWrxeXUqUI7hNMlXNelrJ7dV6i
 kUPB0uMoJB7BAGtsoBfo76SSUlnzKgisOANk9j3993AJxNrqoZxxA6myXpwsyV6aVTqK
 FRlg==
X-Gm-Message-State: AOAM532c3rxdy5M6ePA+JCiiA4NWG6ohl5HoMtquz1iLEDphrva+pTlA
 BqTcuJB3MLwlTVFIc3qM6Jl1YYWuVpq/XKKP
X-Google-Smtp-Source: ABdhPJwhVsuEq1/1qUuhOQcjsqZOdg623evB4OsT7eLsjRt/dYmK3SKVqtlicjWWs2dVIrUL2SZh3w==
X-Received: by 2002:a5e:c018:: with SMTP id u24mr6474613iol.129.1631919873168; 
 Fri, 17 Sep 2021 16:04:33 -0700 (PDT)
Received: from localhost.localdomain ([2806:103e:1d:2421:9e05:7c55:51:e84b])
 by smtp.gmail.com with ESMTPSA id s7sm4218127ioc.42.2021.09.17.16.04.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 Sep 2021 16:04:32 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 03/10] tests: Disable reiserfs tests for old format because
 newer kernels do not support them
Date: Fri, 17 Sep 2021 23:03:57 +0000
Message-Id: <20210917230404.1587915-4-development@efficientek.com>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20210917230404.1587915-1-development@efficientek.com>
References: <20210917230404.1587915-1-development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2e;
 envelope-from=development@efficientek.com; helo=mail-io1-xd2e.google.com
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
X-List-Received-Date: Fri, 17 Sep 2021 23:04:36 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 tests/reiserfs_test.in | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tests/reiserfs_test.in b/tests/reiserfs_test.in
index b5fed7635..ff703b203 100644
--- a/tests/reiserfs_test.in
+++ b/tests/reiserfs_test.in
@@ -16,5 +16,7 @@ if ! which mkfs.reiserfs >/dev/null 2>&1; then
 fi
 
 "@builddir@/grub-fs-tester" reiserfs
-"@builddir@/grub-fs-tester" reiserfs_old
+
+# Kernels since at least 4.15 can not mount reiser filesystems of the old format
+#"@builddir@/grub-fs-tester" reiserfs_old
 
-- 
2.32.0


