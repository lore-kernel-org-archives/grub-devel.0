Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mvN13-0002QA-9M
	for mharc-grub-devel@gnu.org; Thu, 09 Dec 2021 12:15:34 -0500
Received: from eggs.gnu.org ([209.51.188.92]:44864)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mvN0v-0002HJ-A7
 for grub-devel@gnu.org; Thu, 09 Dec 2021 12:15:25 -0500
Received: from [2607:f8b0:4864:20::72d] (port=38841
 helo=mail-qk1-x72d.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mvN0t-00058O-Er
 for grub-devel@gnu.org; Thu, 09 Dec 2021 12:15:25 -0500
Received: by mail-qk1-x72d.google.com with SMTP id w14so5478129qkf.5
 for <grub-devel@gnu.org>; Thu, 09 Dec 2021 09:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=io5cTClTwfdmvkRpGqKnrs3pjdEIXb81/1rVjb1VYqI=;
 b=JrbBVUbf1p7WoTw3eG3V+3OhZz2QcchoEeKUcfxur9KliV3ws8C9SWYuJx0PNby8+Q
 Jo8gTNTY9bRfm52VPs5nIpNw0KIg5fA1KMY1AuqV0xYvnvUhHsP/jjs4Qk60gqRfGYRF
 GlDrvY6leo350xVmA65OzNqjZ2wEzxRFT7aZMqgkJxduHaAfe2akzoT2EE5A19iHuBHY
 EwsnV+pipVkb7Ho4js15I0nTKag1EUtAN/nwkaEoPfmWBIAsxRKF0ZuGnVTQ0BYmm5q0
 kJ2fbYNZRvLL21c0MshS+HMyHEgVqal7iA+WE8XaUI86yfuT1rtDMeDivKU4UOKPOXiR
 q35A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=io5cTClTwfdmvkRpGqKnrs3pjdEIXb81/1rVjb1VYqI=;
 b=rtMGoh6k4EsbMe/caxaVQS2qUoW3D2B3uzSFRzzOuki/jwROBazwP//nMM21A5X7LQ
 fXUDWGfMxj20Ya7nBuHejclBXoNZX88bqHuO3FggcW+6re+88sNN3cNbONZrkLfaQjdW
 Ey6Ff8ANDyP1PGYsE4U9l3i+Gex5lnRrG9PDCq285QfmhX+jHCqnxAELiPF5Ywa7EhGU
 sL+rpY5YTH/RcNBXDo8mkKraTx6pARyuDo57u9eSKSZSnu50qrYYmQi+DqoZXlBXF1Zm
 7U6KWXYFPT/EsDaMn1M+nzcmhKIfr8ntU/S9Clr4lgqsIS3yXyw9V6tiaL3nMn6GmQXY
 jOsQ==
X-Gm-Message-State: AOAM533MhoBakI0zmCqkyKaHczi+kfQab3VF/CFQbYmXwz0R5ICur6X2
 pLLxyrPZVpkltqazRscVWAv9Xo/tFqMPMg==
X-Google-Smtp-Source: ABdhPJzIprb6Pj3uVQGkh4wkO9qCPss1+2/nXu6qxhJDebC6C/MX6npl1XK3dyW5QrVIK5eVTtJBVA==
X-Received: by 2002:a37:c404:: with SMTP id d4mr14904898qki.120.1639070119928; 
 Thu, 09 Dec 2021 09:15:19 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id m9sm151839qkn.59.2021.12.09.09.15.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 09 Dec 2021 09:15:19 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v5 3/9] cryptodisk: Return failure in cryptomount when no
 cryptodisk modules are loaded
Date: Thu,  9 Dec 2021 11:14:52 -0600
Message-Id: <224d7f9bcb3ef9299127146e48f933b823c1c231.1639069499.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1639069499.git.development@efficientek.com>
References: <cover.1639069499.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::72d
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::72d;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72d.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 09 Dec 2021 17:15:25 -0000

This displays an error notifying the user that they'll want to load a
backend module to make cryptomount useful.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/cryptodisk.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index 9df3d310f..27491871a 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -1125,6 +1125,9 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
   if (argc < 1 && !state[1].set && !state[2].set)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name required");
 
+  if (grub_cryptodisk_list == NULL)
+    return grub_error (GRUB_ERR_BAD_MODULE, "no cryptodisk modules loaded");
+
   if (state[0].set)
     {
       int found_uuid;
-- 
2.27.0


