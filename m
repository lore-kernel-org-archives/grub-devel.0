Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k7Sec-0007Xc-0f
	for mharc-grub-devel@gnu.org; Sun, 16 Aug 2020 20:05:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39550)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k7Sea-0007WF-Ih
 for grub-devel@gnu.org; Sun, 16 Aug 2020 20:05:32 -0400
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f]:45362)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k7SeY-00063f-5K
 for grub-devel@gnu.org; Sun, 16 Aug 2020 20:05:32 -0400
Received: by mail-pl1-x62f.google.com with SMTP id bh1so6619192plb.12
 for <grub-devel@gnu.org>; Sun, 16 Aug 2020 17:05:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=cV+F/CKWJIvjXGBU5d1Jxl6BsUoVRBHewDVofv+Ywt8=;
 b=ytzVesA9LgaqJNTRniwJS1sqoB6Svw3yl7VCpjKu3oV3nD2MHYtJl6L2eLbJ+FYgeL
 ej19buhsM2OT+derPlYODvLexZq01rvC8X2ED5GvXkxxDGro549uMfXbqbnGUhXaRLYK
 TURVYHKE28xJm6V3kscdtM/AbfH9VNiEAhzBYka8FBMa8e3K/H69fU7Bi1FLb5E9lxDo
 ySbeZyqcCVVMokxYXAeTQMkfIgybW0Nm4TQbWU4MdhJM/R+QcDABIFBFmRwNLDvQKLYB
 t4QdL8k27TRRZQlbruzvxQYqhXCcHzZMaFHCh1JTzAk3Olj1WE7omt5tRXkcPZUoNEEc
 WdKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=cV+F/CKWJIvjXGBU5d1Jxl6BsUoVRBHewDVofv+Ywt8=;
 b=dVqnvZhJ4fL+tBtYyYdfBYK9TBSlnIUrKAhYfYepLt0mnFqg/V094siQC2+j5C0ky7
 ECX5B/jDNHrYIFz3Xxbz2IGx79YXtKylcSfbiuWQGQZdvfEOBtdqQJbLdP391jqWttye
 WSKgNQ7AQHLxBPerNbe655khorKJWnbLkz9nU/LpPEJ5rdlXHjLdjRoE1R02FHX6xnKL
 QkVgZh9xrgsLSfPhZKfD8gMBmGePROzCnot0RPvyPhxLqXpjurVC5l3dNwweRLMH42xm
 reopsij3edg7VoHX4XMrla6Q8074jvryGZGd+MHEsgl6SXrD9bQhq5zcSn63HGWlOijV
 Lx/g==
X-Gm-Message-State: AOAM530WGDE1lLWy+gR8Unp2nXo4MbYdb5W297G0v/RyykPY9id6/GpB
 2XMtN7TvBtoCxuSQjTMVu86ShQgR4hPCRQ==
X-Google-Smtp-Source: ABdhPJzaQl9N9Za3Bm/A1ZVnT0/ZQd87DNVuSJ92MpYdAsLrRj8eChosCytsuTaWINsUD/Oh4j6U8g==
X-Received: by 2002:a17:902:eb51:: with SMTP id
 i17mr9507370pli.278.1597622728599; 
 Sun, 16 Aug 2020 17:05:28 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2.lan ([136.49.44.103])
 by smtp.gmail.com with ESMTPSA id h19sm14967000pjv.41.2020.08.16.17.05.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 16 Aug 2020 17:05:28 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [CRYPTOMOUNT-TEST 1/7] cryptodisk: Improve cryptomount short help
 string.
Date: Sun, 16 Aug 2020 19:05:12 -0500
Message-Id: <20200817000518.4006518-2-development@efficientek.com>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=development@efficientek.com; helo=mail-pl1-x62f.google.com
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
X-List-Received-Date: Mon, 17 Aug 2020 00:05:32 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index dd94736d3..031e9dd97 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -1403,7 +1403,8 @@ GRUB_MOD_INIT (cryptodisk)
 {
   grub_disk_dev_register (&grub_cryptodisk_dev);
   cmd = grub_register_extcmd ("cryptomount", grub_cmd_cryptomount, 0,
-			      N_("SOURCE|-u UUID|-a|-b|-H file"),
+			      N_("SOURCE [-H file] [-k keyfile] [-O keyoffset]"
+				 " [-S keysize]|-u UUID|-a|-b"),
 			      N_("Mount a crypto device."), options);
   grub_procfs_register ("luks_script", &luks_script);
 }
-- 
2.25.1


