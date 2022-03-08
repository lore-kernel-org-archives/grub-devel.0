Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nRhGM-000678-4L
	for mharc-grub-devel@gnu.org; Tue, 08 Mar 2022 16:20:58 -0500
Received: from eggs.gnu.org ([209.51.188.92]:47970)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nRhGK-00065q-N7
 for grub-devel@gnu.org; Tue, 08 Mar 2022 16:20:56 -0500
Received: from [2607:f8b0:4864:20::829] (port=34567
 helo=mail-qt1-x829.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nRhGH-0006eu-Kp
 for grub-devel@gnu.org; Tue, 08 Mar 2022 16:20:56 -0500
Received: by mail-qt1-x829.google.com with SMTP id c4so302914qtx.1
 for <grub-devel@gnu.org>; Tue, 08 Mar 2022 13:20:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=kRClMpWPV13y9RWyAEITAfDaOiRC78G5tBSkNXhX4jI=;
 b=XSJf7ktLyLFxxEoQcJpW1gQUOyAQAToEYGEfSYsc1iMPqUC+ITYG6xbudBusHFivYp
 QibZJ0dH6vgIUDv3cok0Wb1zGPTt6Tyj5XwKcEjTs0Ix9b65AmwVAct4zWJ7pMZybFGX
 63cX/CLGQTv2O9zLLK6pFO5FgYNWIVuTndAnA7QaaK/7ej6kA8d/Ms6YProFxKzqzpJf
 wSipaANFQL5n4Kl9/b2+U+RetypWnGHiLd0JQEnIG1f4h+GZlbDG0bLJ/T/wZGab3EBM
 D9qprOd/Ki4brbNWWAShRkh4v2YDGYgKikumXHQxWkFcjUphcJigrOWh2xt9i5pDYjod
 5hbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=kRClMpWPV13y9RWyAEITAfDaOiRC78G5tBSkNXhX4jI=;
 b=FqHQP3I2flnyGM+KTjfRsB3lt9aaJylgdYSX/Vf52wpFWp/j9wCJ2eVe2Wtqz01vMQ
 iMETRLgd9VqVY/rjqWaE1/H3ZPDfRucmb7gizrL3Wpnx9XcvWl9+AW+3wvt08VIqkl39
 XI/fqkQRko/yP+Q+ou1RRBuLvQ6SDY31LIAI6JDvguNBurVJY+moVbiUahqbd+uhzbIl
 Oq2fFa5b8bj0zk1Bot3rjDn931xdpoy+llVM+AuFSCib7jBCzVUqjV4XZ6Y+LZmyRWSE
 p9Td4AryRrihMc8sIi+XoSs0JYwvYJZgaZHr8EZrZWQZtAO2uWIpILNYyNGrDpNjHmRK
 WGLg==
X-Gm-Message-State: AOAM532xFVOaZaph2hUYzVo/z3Y0/LyzBoLN6vMNsHPzot7ctniLQ75k
 Y5vc+YxNLFijI57redHwMui85Q==
X-Google-Smtp-Source: ABdhPJyMseio7FrSetASYq8i20DCVFe4JeC/YB3G21DlE4q8VriU/S4doGcMFjWptqZzrb6pLLIiqw==
X-Received: by 2002:ac8:5acb:0:b0:2e0:7272:dbce with SMTP id
 d11-20020ac85acb000000b002e07272dbcemr3458874qtd.675.1646774452164; 
 Tue, 08 Mar 2022 13:20:52 -0800 (PST)
Received: from localhost.localdomain (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id
 w17-20020ac857d1000000b002e19feda592sm38088qta.85.2022.03.08.13.20.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Mar 2022 13:20:51 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/3] net: Unset grub_net_poll_cards_idle when net module has
 been unloaded
Date: Tue,  8 Mar 2022 15:20:18 -0600
Message-Id: <324f068453f5acea9c94f45799507943eef7e860.1646679955.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1646679955.git.development@efficientek.com>
References: <cover.1646679955.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::829
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::829;
 envelope-from=development@efficientek.com; helo=mail-qt1-x829.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001,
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
X-List-Received-Date: Tue, 08 Mar 2022 21:20:56 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/net/net.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/net/net.c b/grub-core/net/net.c
index 4d3eb5c1a5..563dea9ec8 100644
--- a/grub-core/net/net.c
+++ b/grub-core/net/net.c
@@ -1948,5 +1948,5 @@ GRUB_MOD_FINI(net)
   grub_net_open = NULL;
   grub_net_fini_hw (0);
   grub_loader_unregister_preboot_hook (fini_hnd);
-  grub_net_poll_cards_idle = grub_net_poll_cards_idle_real;
+  grub_net_poll_cards_idle = NULL;
 }
-- 
2.27.0


