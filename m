Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ns8Mo-0004Lo-3w
	for mharc-grub-devel@gnu.org; Fri, 20 May 2022 15:32:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53764)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1ns8Ml-0004HC-Ui
 for grub-devel@gnu.org; Fri, 20 May 2022 15:32:52 -0400
Received: from mail-vs1-xe2e.google.com ([2607:f8b0:4864:20::e2e]:45900)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1ns8Mk-0000lb-DY
 for grub-devel@gnu.org; Fri, 20 May 2022 15:32:51 -0400
Received: by mail-vs1-xe2e.google.com with SMTP id e19so9299051vsu.12
 for <grub-devel@gnu.org>; Fri, 20 May 2022 12:32:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=fieWzEt336LdQo32sTlDpfn1LCU70cFXLyKpBMchVtQ=;
 b=ye/dYbO9JN9Hb+djwK/28rOinBJ63YXeNChCIiRloZNLvT2g31/+/CjzjkCy8TvR6H
 Sd3u2cEwAW60qYehRKsjjGH5191e0MnbMvlyZaKNm76frvH+x7Cv0hmnWN/h4EP28mX7
 j6I1U5dnznEP08NeXZP1zkhPnZ+S6jUOd+EVuGYCKqw9ywwsRG2ytsaW6qZ3O7Ok0I/R
 wFpLlBLrG5ZoKwp4QEhBCR4VNlaYzCnrqQdfxtL3q2+PhhsfLyCDM1EahNR8Kg8OZpzz
 QrTQSS5KA/yZpeQymglbwaXviLi9ZEu/hGUyxale6poL2sxF4YfqHWXODp+vbCf0pBYJ
 Hy6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=fieWzEt336LdQo32sTlDpfn1LCU70cFXLyKpBMchVtQ=;
 b=1GuVln74puTYuqYMxgyFOolSN9kPF+SmgIOcdBNxXoi8uqEs7jnYKhk0pKmzg6reB7
 Zt6H/yvLTLysU5VNot+6Ht9P6VCE6DU6vwvnzbsJlX6Hjiz1aa8x+NW653jGLVTiECSq
 I51KAuuFE3RQ0PRY9c3o/qbkDRALk/HkiCiCKLhIQ9hbr6wLQ06x9kf88uDHx6e8rXI+
 eUe2mZUc9U/qG7qyRks0vM4t+xAwME/r4OyQpIaiFiB9OzHfmgFdcEhl/r2S9vVJUE7y
 sBYXWvz3pAH2DmuwdmsiKgXCvGZZifBsSk9xdjj+Wl+R8J4JYv4F8h5WzVMTbcwwx6W2
 CNIA==
X-Gm-Message-State: AOAM532JQuxALxkrLB2M6IQV1kNu0cO4J6cO4q6PAV3SvzQPoBYc81EM
 Ke1TpeZF+wZNfqywSr0OV2JHTKw2PhORIg==
X-Google-Smtp-Source: ABdhPJwhWdXSdWvXcNBn3QT0UhYSuT1s82YGtvXeMayDuUw97DeH/16qyw3v2HoL7zr2+7IjiNBarw==
X-Received: by 2002:a67:c08d:0:b0:32d:64a9:bab with SMTP id
 x13-20020a67c08d000000b0032d64a90babmr4522264vsi.7.1653075169339; 
 Fri, 20 May 2022 12:32:49 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 g27-20020a056102081b00b00335baca067dsm519143vsb.2.2022.05.20.12.32.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 20 May 2022 12:32:48 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, John Lane <john@lane.uk.net>,
 Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 1/5] cryptodisk: luks: Unify grub_cryptodisk_dev function
 names
Date: Fri, 20 May 2022 14:32:15 -0500
Message-Id: <3f426b04d4e0cc9182207c2d5eea38a91e79e6c9.1653074546.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1653074546.git.development@efficientek.com>
References: <cover.1653074546.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2e;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe2e.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 20 May 2022 19:32:52 -0000

From: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>

Signed-off-by: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
Reviewed-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Glenn Washburn <development@efficientek.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/disk/luks.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/disk/luks.c b/grub-core/disk/luks.c
index 46ae734ef..7f837d52c 100644
--- a/grub-core/disk/luks.c
+++ b/grub-core/disk/luks.c
@@ -63,7 +63,7 @@ gcry_err_code_t AF_merge (const gcry_md_spec_t * hash, grub_uint8_t * src,
 			  grub_size_t blocknumbers);
 
 static grub_cryptodisk_t
-configure_ciphers (grub_disk_t disk, grub_cryptomount_args_t cargs)
+luks_scan (grub_disk_t disk, grub_cryptomount_args_t cargs)
 {
   grub_cryptodisk_t newdev;
   const char *iptr;
@@ -297,7 +297,7 @@ luks_recover_key (grub_disk_t source,
 }
 
 struct grub_cryptodisk_dev luks_crypto = {
-  .scan = configure_ciphers,
+  .scan = luks_scan,
   .recover_key = luks_recover_key
 };
 
-- 
2.34.1


