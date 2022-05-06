Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nmtbn-000556-Dz
	for mharc-grub-devel@gnu.org; Fri, 06 May 2022 04:46:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59330)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nmtbl-000511-Nf
 for grub-devel@gnu.org; Fri, 06 May 2022 04:46:41 -0400
Received: from mail-vs1-xe30.google.com ([2607:f8b0:4864:20::e30]:44856)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nmtbk-0003x8-Bv
 for grub-devel@gnu.org; Fri, 06 May 2022 04:46:41 -0400
Received: by mail-vs1-xe30.google.com with SMTP id x8so6511612vsg.11
 for <grub-devel@gnu.org>; Fri, 06 May 2022 01:46:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=29o4lEw/O29Rd8fTfPZ44IMy179Hrk9Y1NRPcJI5kro=;
 b=FF2wVvrlsBWHl3euQy77TP7Jnx1qIn4lGFzNJsYPC8WOSiV9S/xO1/4zlXRV4GbVBB
 9gXAaMnE5+Blo56B03UG05ATEbGnBDvjtENPcriSTJdcwcEomAzfjIaY3IgpykAZ4j4i
 4GnJev6ARGIGNsJZtUy+AP5ZcGwult0MduqDtHc3g7p6bBCJEYdQFnkm9c7m1Vto1aT5
 7OxzDi0qC3Fid2Vg0sJMxz7QdSzBkA7eFJQlSxwsvY4pLujn7QgbJASsFvUsOyiulH+E
 HTX5Cr6H+j7sDRwZhzt/v1oCrn9uWh0aQJsUILBt2hd9LAPM5yaCBv39cDgTlXQZ6Dyo
 2Ieg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=29o4lEw/O29Rd8fTfPZ44IMy179Hrk9Y1NRPcJI5kro=;
 b=1LiZIH5HJmMh+plUljEdZ75HJTCJbZYDWnGSdxkopRdqlBJwpAONb0B45D6CN0TAhk
 xi5KLaE8u0cSfw2Lf4SIUVuTbv3F5soEmpEePdlq3FhPSu0w/tO/w49JR1HjItm1SVzU
 dU+usaz2ABpjeWAKpgdwSf+cS79jZQ0mN+nMLjOkK6DtlxdFw9ECvwNto8yreTDQr9r5
 /9LSItF/+Pe45uaLo2dH+QSJ6ZwuwOgLkkjf4RyiDwjGWC73mnrBMp9u8GA3JnjzT9LG
 8AnvWQPAJSgI1ROcFr+tk1ObwM+/wKiKE5bra9Zzwjd7zPj5QmtVVyj49NIKKxdtw7KW
 +26w==
X-Gm-Message-State: AOAM532+dKOZ4onFd21OGPpdVPXmus2Dt8NHwYsteZ1Z4UHoWtz+5753
 PAuhsHbE/sio916RTPRoWYpP3eigQ10LoJAX
X-Google-Smtp-Source: ABdhPJxqGb3jhXpKW4GWrHE2DrBeyifZYLzGNH258lRi2mJhtDESQtKawdsunxMWZ7Xtp/Qpp+hdwg==
X-Received: by 2002:a67:ed55:0:b0:31a:9544:cf86 with SMTP id
 m21-20020a67ed55000000b0031a9544cf86mr639139vsp.3.1651826799442; 
 Fri, 06 May 2022 01:46:39 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 t19-20020ab06993000000b00362c5d5a021sm657136uaq.32.2022.05.06.01.46.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 May 2022 01:46:38 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, John Lane <john@lane.uk.net>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 2/4] cryptodisk: geli: Unify grub_cryptodisk_dev function names
Date: Fri,  6 May 2022 03:45:58 -0500
Message-Id: <2324ad09639d2669129419411ddf20f44dd24dfb.1651825861.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1651825861.git.development@efficientek.com>
References: <cover.1651825861.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e30;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe30.google.com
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
X-List-Received-Date: Fri, 06 May 2022 08:46:42 -0000

From: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>

Signed-off-by: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
Reviewed-by: Patrick Steinhardt <ps@pks.im>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/disk/geli.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/grub-core/disk/geli.c b/grub-core/disk/geli.c
index 445a66878..91eb10122 100644
--- a/grub-core/disk/geli.c
+++ b/grub-core/disk/geli.c
@@ -240,7 +240,7 @@ grub_util_get_geli_uuid (const char *dev)
 #endif
 
 static grub_cryptodisk_t
-configure_ciphers (grub_disk_t disk, grub_cryptomount_args_t cargs)
+geli_scan (grub_disk_t disk, grub_cryptomount_args_t cargs)
 {
   grub_cryptodisk_t newdev;
   struct grub_geli_phdr header;
@@ -395,7 +395,7 @@ configure_ciphers (grub_disk_t disk, grub_cryptomount_args_t cargs)
 }
 
 static grub_err_t
-recover_key (grub_disk_t source, grub_cryptodisk_t dev, grub_cryptomount_args_t cargs)
+geli_recover_key (grub_disk_t source, grub_cryptodisk_t dev, grub_cryptomount_args_t cargs)
 {
   grub_size_t keysize;
   grub_uint8_t digest[GRUB_CRYPTO_MAX_MDLEN];
@@ -567,8 +567,8 @@ recover_key (grub_disk_t source, grub_cryptodisk_t dev, grub_cryptomount_args_t
 }
 
 struct grub_cryptodisk_dev geli_crypto = {
-  .scan = configure_ciphers,
-  .recover_key = recover_key
+  .scan = geli_scan,
+  .recover_key = geli_recover_key
 };
 
 GRUB_MOD_INIT (geli)
-- 
2.34.1


