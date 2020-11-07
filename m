Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kbG98-00015s-42
	for mharc-grub-devel@gnu.org; Fri, 06 Nov 2020 23:48:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45550)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kbG97-00012o-0a
 for grub-devel@gnu.org; Fri, 06 Nov 2020 23:48:13 -0500
Received: from mail-oi1-x234.google.com ([2607:f8b0:4864:20::234]:40831)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kbG94-0002zr-RN
 for grub-devel@gnu.org; Fri, 06 Nov 2020 23:48:12 -0500
Received: by mail-oi1-x234.google.com with SMTP id m143so3774375oig.7
 for <grub-devel@gnu.org>; Fri, 06 Nov 2020 20:48:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=ORbC1mOemgWuyCPkPbEY1dEw5egMa6o5jofZ1Bxx4pw=;
 b=U9SdpMjyVE3SdZnfP+7kk5b7hrSjVPKLbEQNrjGvAiNEF36JGpt7zWn9H+ffEetfW1
 +cfoPlzR26JRcVsLBVR/CcEd8zPrR0EhgyOlV8+ciXCfRlL5vNis93ob9BObQzoXGg7b
 9W3Eo/DQWHiVO1OFy/ZH3mzhGuX09KgIIS66Be0UFM8BXoRwahGKsR4/nyVYzysN17Ts
 qhGKK4MZTYwpiFdTDHxa6htBi05Sy3/+ccPhP/n5xTr6MfoWu9+X11bDb+2BG9Pm2c1/
 virgVkTH+sHItPJeROkuu4ym6kdVaQagdUMzWx8O0n3Xf9PyZIRsosK9uhfzNmxDrkWq
 uB+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=ORbC1mOemgWuyCPkPbEY1dEw5egMa6o5jofZ1Bxx4pw=;
 b=ZbBbcoXj5ysblO2LHo2oisIbIe32rnyMmauirvbyNS/T8ZEK/D8+yjmZMxRlRSn9X9
 cO4plebOU7YninSKLfXHE1woVj8m4jHOS06cKk+ejh5FytH1mxLiwhvGvo8IFZcRjLNw
 sP9gg6JJn2+kT+TqbWOkQZ2cW0ewfTiCawOiPvV5KF+apFNpzh+MYqKJ+UOosMX694Qr
 Mljn3cSVPnfb5MtsCZWzTrp8j4/WRifNa/dclX3RS5ADlfbRueodVgTPPVbfuPI3p1s8
 sRMaPw1kSHlTC61wgDbmE5Kx2jw9naiJEhnTXWVciBwntBIJCJ7Qm8fW2wRNyWEQ+ZDK
 WRHA==
X-Gm-Message-State: AOAM533LlIDYqmKJkX43NqRNDBUJh9YtJatpS1F5wC9tPadlugp7OZu6
 /R/Aq5bgfFhdauuDYDNm8jGF524VzAHKXbep
X-Google-Smtp-Source: ABdhPJyCDFNjFa5dpKcfvguaaei9twDAFE/waZlTqIR527VCuEpHq1JBreF3gdXaLu7Fx2s/lB0BLg==
X-Received: by 2002:aca:fc97:: with SMTP id a145mr3140938oii.178.1604724489591; 
 Fri, 06 Nov 2020 20:48:09 -0800 (PST)
Received: from localhost.localdomain ([136.49.44.103])
 by smtp.gmail.com with ESMTPSA id x25sm836888oie.17.2020.11.06.20.48.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 Nov 2020 20:48:09 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 15/15] luks2: Error check segment.sector_size.
Date: Fri,  6 Nov 2020 22:44:35 -0600
Message-Id: <6ef5c99654c98c6f127b3af3e74d807c49b2e4d6.1604723348.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1604723348.git.development@efficientek.com>
References: <cover.1603148098.git.development@efficientek.com>
 <cover.1604723348.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::234;
 envelope-from=development@efficientek.com; helo=mail-oi1-x234.google.com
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
X-List-Received-Date: Sat, 07 Nov 2020 04:48:13 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/luks2.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index 751b48d6a..b628043e0 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -622,6 +622,17 @@ luks2_recover_key (grub_disk_t source,
 
       grub_dprintf ("luks2", "Trying keyslot %"PRIuGRUB_UINT64_T"\n", keyslot.slot_key);
 
+      /* Sector size should be one of 512, 1024, 2048, or 4096. */
+      if (!(segment.sector_size == 512 || segment.sector_size == 1024 ||
+            segment.sector_size == 2048 || segment.sector_size == 4096))
+	{
+	  grub_dprintf ("luks2", "Segment \"%"PRIuGRUB_UINT64_T"\" sector"
+				 " size %"PRIuGRUB_UINT64_T" is not one of"
+				 " 512, 1024, 2048, or 4096.",
+				 segment.slot_key, segment.sector_size);
+	  continue;
+	}
+
       /* Set up disk according to keyslot's segment. */
       crypt->offset_sectors = grub_divmod64 (segment.offset, segment.sector_size, NULL);
       crypt->log_sector_size = grub_log2ull (segment.sector_size);
-- 
2.27.0


