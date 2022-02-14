Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nJSHR-0007dY-3B
	for mharc-grub-devel@gnu.org; Sun, 13 Feb 2022 22:44:01 -0500
Received: from eggs.gnu.org ([209.51.188.92]:57702)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nJSHP-0007aH-RP
 for grub-devel@gnu.org; Sun, 13 Feb 2022 22:43:59 -0500
Received: from [2607:f8b0:4864:20::f2c] (port=37859
 helo=mail-qv1-xf2c.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nJSHN-0005ZO-TR
 for grub-devel@gnu.org; Sun, 13 Feb 2022 22:43:59 -0500
Received: by mail-qv1-xf2c.google.com with SMTP id a19so13846928qvm.4
 for <grub-devel@gnu.org>; Sun, 13 Feb 2022 19:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=05eYYbQZwM9uRzjK1X7SyBO7/quRNGs+cBtQx55wCAw=;
 b=3o9rD/SlJh+2iQmVhNK8j6v9QjBhLHdNeRxpWQWbk1nz2JuFFhoaZXEYR0J94zCBSe
 YvtKp/fszdZyRns7c6hPKE3FCPh81X9gNDjjIuJLKlZDSzVdHpTdZmNfSiYEhWweS68l
 2f2YUt3LAwo0IYZsV9M4yOqzVEdEPCyOqCvjh1aiRKtKmhHMmzjUmvXxPwjWHkAz57kF
 m/qhefF9GBHxmPn4Bafoz2KiyZEEcBAU9+wuaPHnMTlsCpPo0w5XMJyQ2jgUJYkr8xyB
 E/qPn0CNBOQ09M6jy6fZpIBMW6FGElDbeimoWITgptU+N/pYeaRBVsCDY/BGQJHTDvv5
 NYbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=05eYYbQZwM9uRzjK1X7SyBO7/quRNGs+cBtQx55wCAw=;
 b=VhG8s/HKA9977nPcgtPc/x3D2AJiD/tYof+A/a3gPpwhHSPbsuhr+gVoDC5VQrjMvD
 MryoUV4NJvVphu/WAXLfAQV1v3EPhbGG6dSYIQono6UZLxVUUZXoa/4sS6UY2bVjrTuQ
 AvZIy8G+3P/T0NuRtvo77Ot95xHOWViLmDXBoQwJlksvIsdnkxpIk2u4D+abhoqesIlh
 V/nfo+9QrV9p0IZ0oqmEEBO13Xe5kBhrZ4BYb1p82Ymyk728fiYo6Mwne8WmsdOHLgTb
 J7ZFyBLkzY5WMdmz7ewlSEdNCf+AzAsaVyoGSyQDfgXeWs6neyGYM9WcUoxtzvp575VY
 S8OA==
X-Gm-Message-State: AOAM531Uv5ZN5IL9LBCgGfiup/1XnSmuhFQi2a1pdABqoTHTQO+Ec9UY
 41/GMlsinWvnkJUuBHQEJzvYUg==
X-Google-Smtp-Source: ABdhPJw7/+6GlvxvuyQ9Kb0eiDaHB9/c9BSMtn7nbJucs5HURpN+M1fx+sHDoR4OYOK22kJ+6UPMYA==
X-Received: by 2002:a05:6214:765:: with SMTP id
 f5mr8181878qvz.23.1644810237153; 
 Sun, 13 Feb 2022 19:43:57 -0800 (PST)
Received: from localhost.localdomain (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id z19sm17755800qtj.77.2022.02.13.19.43.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Feb 2022 19:43:56 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>, Robbie Harwood <rharwood@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 3/8] gdb: Do not lazy load module symbols
Date: Sun, 13 Feb 2022 21:42:40 -0600
Message-Id: <b3b7bd24f786f9edc1d8c17632f0b5a420baf36a.1644738995.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1644738995.git.development@efficientek.com>
References: <cover.1644738995.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f2c
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2c;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2c.google.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.785, RCVD_IN_DNSWL_NONE=-0.0001,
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
X-List-Received-Date: Mon, 14 Feb 2022 03:44:00 -0000

When loading module symbols, tell GDB to load them all right away. GDB by
default will lazy load symbols as needed in the background. However, this
process will output to GDB's stdout some messages. This fixes a bug where
output from the loading process gets printed to the .segments.tmp file
causing gmodule.pl to write a bad .loadsym.gdb that GDB chokes on.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/gmodule.pl.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/gmodule.pl.in b/grub-core/gmodule.pl.in
index 78aa1e64e..c74eedf4a 100644
--- a/grub-core/gmodule.pl.in
+++ b/grub-core/gmodule.pl.in
@@ -11,7 +11,7 @@ use strict;
 while (<>) {
 	my ($name, %sections) = split;
 
-	print "add-symbol-file $name.module";
+	print "add-symbol-file -readnow $name.module";
 
 	open (READELF, "readelf -S $name.mod |") or die;
 	while (<READELF>) {
-- 
2.27.0


