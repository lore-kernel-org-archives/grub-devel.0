Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k0tzg-00038w-P9
	for mharc-grub-devel@gnu.org; Wed, 29 Jul 2020 17:52:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50848)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k0tzd-00030U-LV
 for grub-devel@gnu.org; Wed, 29 Jul 2020 17:52:09 -0400
Received: from mail-qt1-x844.google.com ([2607:f8b0:4864:20::844]:46843)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k0tzb-0006Lz-VS
 for grub-devel@gnu.org; Wed, 29 Jul 2020 17:52:09 -0400
Received: by mail-qt1-x844.google.com with SMTP id o22so18619802qtt.13
 for <grub-devel@gnu.org>; Wed, 29 Jul 2020 14:52:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=f9jf1b8I1XCQPh2UYGBw9xADrqTsciXXvQOWFfhja6c=;
 b=YP45f+hbnuB2lviCbBmM5rstI64DToceZuGKplGWENyTNI02AR+qzLRjCsPBw2DnQl
 E2Jrw18G7C68i5qkBM3CvMuTQTBMzxdjQO1afTgmBj70tCUIpXSPuvgBtAxfDvMobjpm
 XTNx5BOG4D2pRx8mBQJPobtCy2KkxgKtZlJzvxRYcx7G4s3hSJ4I4iUV4Op9xlnPdwfK
 R/z7lZyM5xMJltfvESY39ylxbNvDPvjqjMx9bw5rtxH1DIdcDohJGgAmuO96sA7keWHA
 Sg68E81KRfVNKE+ooyKwO8ubRMbLD4Rgn2/DwubTbf7kCnb0MdeKz2FA3VaVKsmYgpPz
 Km2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=f9jf1b8I1XCQPh2UYGBw9xADrqTsciXXvQOWFfhja6c=;
 b=pmWBtXFTntfRq7VEBM4I6zQQnxSYX5wvaXTxD5dX/ieQIaS8ubSf6kdh8LVng5w761
 h8lIYrsgviXqs4vsdUl5NA0g6G5ToZdJ/aI1idiMsZ+fBIukA9U/ralVlv2tqZKMRYTE
 8ezev0aOaI/eo7VJ2xQcrsNoqZEwNgzUYQGYZ1Co2G4+WQA0p+edoDGqCxeBSxw0k+CV
 +eKBrOBUrhysogJMfWd/8DFFQrYA0k7tmQFzz66LM4hUA26LOUtGlqgQAzQC4aqJvcuB
 wN86OtdLesGVFYAO/oq+xhtTD4rqKTlHMa14+yv+GuUkKTXlMHdYd7uAuQuDmWYEFfRt
 hQhw==
X-Gm-Message-State: AOAM532pTe1ueKJnXAG65tJu+hv9NPIRyjfNRamTjK/W2bqis3nD+T95
 MtSCdZiRAtrweFGnHkHasuU8aQMfLVo=
X-Google-Smtp-Source: ABdhPJz+gkm9s73G8oVysI326EqK98fLmksdTpgnFwJALDbvl4jolNSvbyHheo1Cp4ZWSr13Qaimbg==
X-Received: by 2002:ac8:b01:: with SMTP id e1mr39193qti.98.1596059525975;
 Wed, 29 Jul 2020 14:52:05 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id n127sm2804165qke.29.2020.07.29.14.52.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 29 Jul 2020 14:52:05 -0700 (PDT)
From: development@efficientek.com
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Patrick Steinhardt <ps@pks.im>
Subject: [PATCH 16/17] luks2: Ensure that bit fields of grub_luks2_digest_t in
 luks2_parse_digest are initialized before returning.
Date: Wed, 29 Jul 2020 16:50:21 -0500
Message-Id: <9510df901bd44ae6353031c8ed3d0a9de904dc41.1596056714.git.development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1596056714.git.development@efficientek.com>
References: <cover.1596056714.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::844;
 envelope-from=development@efficientek.com; helo=mail-qt1-x844.google.com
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
X-List-Received-Date: Wed, 29 Jul 2020 21:52:10 -0000

From: Glenn Washburn <development@efficientek.com>

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/luks2.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 0089d169c..44a73d2b8 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -230,6 +230,7 @@ luks2_parse_digest (grub_luks2_digest_t *out, const grub_json_t *digest)
     return grub_error (GRUB_ERR_BAD_ARGUMENT,
 		       "Digest references no segments", type);
 
+  out->segments = 0;
   for (i = 0; i < size; i++)
     {
       if (grub_json_getchild (&o, &segments, i) ||
@@ -242,6 +243,7 @@ luks2_parse_digest (grub_luks2_digest_t *out, const grub_json_t *digest)
     return grub_error (GRUB_ERR_BAD_ARGUMENT,
 		       "Digest references no keyslots", type);
 
+  out->keyslots = 0;
   for (i = 0; i < size; i++)
     {
       if (grub_json_getchild (&o, &keyslots, i) ||
-- 
2.25.1


