Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kpJnL-0000dV-0X
	for mharc-grub-devel@gnu.org; Tue, 15 Dec 2020 18:31:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54438)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kpJnH-0000Zo-2Z
 for grub-devel@gnu.org; Tue, 15 Dec 2020 18:31:47 -0500
Received: from mail-qt1-x833.google.com ([2607:f8b0:4864:20::833]:38018)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kpJnF-00013x-Bg
 for grub-devel@gnu.org; Tue, 15 Dec 2020 18:31:46 -0500
Received: by mail-qt1-x833.google.com with SMTP id y15so15985694qtv.5
 for <grub-devel@gnu.org>; Tue, 15 Dec 2020 15:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=su0w8pRtZr6v6Bnz3WRIMbYYQDDEnkpcSTZWYXy+J+U=;
 b=dEf+p4OE31ldGxh87ozryup848FZa2d0vlmZE7Fto8rSuNbGRmEr/Ks8PIMTiE5Vhq
 tNMuyEp+gdDH/dte/RZ+DlY6BJOEqxQAoW0wxrPFzymyRD0RsFC4IE5wyFeyl0V4rnFF
 LdZS2BU0K1wzXBat+/AUSr5ZT4eDwzMoQjTw9oamiAmbDQ8V7sWwl94KGUacSjQWYOwb
 Pud+c/KXwGnhMuC2NMwXisoWrXduOEiuE8miaGEdtZmt6n2bNcYNfmBZ78ylfWU/etH6
 HGg8MLmMmshwf5Dq/+ipjAOI6yl/VnBaU0izBOzSWH7sbEBmk6qupWin0xBXvNziiqPR
 7Whg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=su0w8pRtZr6v6Bnz3WRIMbYYQDDEnkpcSTZWYXy+J+U=;
 b=IiB5YxbB2Ldjtd6BtPyJwXZ/ykYN7/gW8GuH0o+j3UNDQd4NCdyS7v+5k2yL1jvB+W
 PsxXJ9xnBzqZU35VlwtvudDwoG9L7GnFcnvdysD4F+XKiV/ECvI5MwYZx2ajA/pNJGzp
 9PFhBCgK339XEqxLr2qzuwPYmLGJa1HS581LGhcDHHPs3KVbmlj+DPyceAHEt8u5JzST
 SGkYWfWmNVXXgddHO2x5S4ynzLcD5E0ZQfPLZqVjz9XPa+0d5Gay+ljPIqgxXEMKuwY/
 Kf5ep0x78lQCVLgfUKyKFyhaRSREoto94mjOMvW5IYVeGsRxnFy4Rnov9SnO95DgWePd
 eBzw==
X-Gm-Message-State: AOAM533ZRfe9OKzQcYekTSQ+qIE6l4DtTohADfzrc5b3z3RUP1O1AG+W
 gQWg4CNGQ4SZpzFC7MqGC6UjJbKBx0mMUw==
X-Google-Smtp-Source: ABdhPJy0CCh0f4WGyRIO/O+cR25DfHa9CSspKr3/l9k4AnGMY3t3DhoBJaGQ/9hdaIv+lilPMrfhVQ==
X-Received: by 2002:ac8:5808:: with SMTP id g8mr40000328qtg.208.1608075104205; 
 Tue, 15 Dec 2020 15:31:44 -0800 (PST)
Received: from localhost.localdomain ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id x49sm45583qtx.6.2020.12.15.15.31.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2020 15:31:43 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v9 5/6] misc: Add grub_log2ull macro for calculating log base
 2 of 64-bit integers
Date: Tue, 15 Dec 2020 17:31:10 -0600
Message-Id: <02c702fbfde5ef90ef15e6deb32f4b247f75a2f3.1608074337.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1608074336.git.development@efficientek.com>
References: <cover.1608074336.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::833;
 envelope-from=development@efficientek.com; helo=mail-qt1-x833.google.com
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
X-List-Received-Date: Tue, 15 Dec 2020 23:31:47 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 include/grub/misc.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/grub/misc.h b/include/grub/misc.h
index 780a34e90..73a514eb1 100644
--- a/include/grub/misc.h
+++ b/include/grub/misc.h
@@ -482,4 +482,7 @@ void EXPORT_FUNC(grub_real_boot_time) (const char *file,
 #define grub_max(a, b) (((a) > (b)) ? (a) : (b))
 #define grub_min(a, b) (((a) < (b)) ? (a) : (b))
 
+#define grub_log2ull(n) (GRUB_TYPE_BITS (grub_uint64_t) \
+                         - __builtin_clzll (n) - 1)
+
 #endif /* ! GRUB_MISC_HEADER */
-- 
2.27.0


