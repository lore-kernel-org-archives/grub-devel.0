Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lCvpM-0006MY-MG
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2021 21:47:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35680)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCvpH-0006Kk-ET
 for grub-devel@gnu.org; Thu, 18 Feb 2021 21:47:28 -0500
Received: from mail-qk1-x730.google.com ([2607:f8b0:4864:20::730]:32820)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCvpC-00006g-Gt
 for grub-devel@gnu.org; Thu, 18 Feb 2021 21:47:27 -0500
Received: by mail-qk1-x730.google.com with SMTP id b14so4371509qkk.0
 for <grub-devel@gnu.org>; Thu, 18 Feb 2021 18:47:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=FjNrzWyCD1wqzzwLDmSBuyy/UksqukrZdVlB1Gvc2Xw=;
 b=t6Ag5NBwsefR+n1V566d9d8TsnLEzPnPdBzwtbsxqXgpnEYV7/gplw3jb8UMUfXar2
 3Lf9WUVtgJ4i9FtAJZjdvGkwX/c2/Ogdcu788lqmPU6Jszpr6DH2A28JrJb+goHsLKL6
 riI9hsJ/FCUhykqtF/UZGlOQIyJNtBuLocEf0J+opKAhtgOWii0QGV3xfA6Ss4DI5JgP
 SfF1CUixAonbO8NHiorZ/vC0orzg41YYqghya/rJX/4lYgR7U2D07OJJaV1gv3JGlAhg
 oHhV5LqiDyStv37hVmuEh3g6I4RFmMBydtFO7+KnYnnqyXdj9tC5APF/xhosq1f/D1BW
 1u2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=FjNrzWyCD1wqzzwLDmSBuyy/UksqukrZdVlB1Gvc2Xw=;
 b=ULuYBF7H7e9CXB9qa5usrso/UmICJUAk9TslzFu+j8dh+5CdweUSjvhUhkjs48Qwmt
 8yO+X3MNntg5tl1uK0jtIXNba51wlfv+VnZW5zDRaYA4dsObEs7GODwg7C/mvej1EJVw
 1k4YjtbO7II10gA3PAG+gbF5faUaNZa7HSORPvrC9FORM3agGOj++agNVCIEGfVDP7J1
 DH+H9Wx/cu3y8KsQ/sNpU0xhNH9ag1WO94xzu1qa1Np8HQJjRYW5cP3nVTeBn9qpNVWE
 90FoRmeEt0UqW6/tgRfbJ8y7sKzHC/o6LPBgicKktVBiKwSYJmRdbFK7hSQKaS1nFiHT
 /uBQ==
X-Gm-Message-State: AOAM533ABZsonfaXSez34T18JkO7cD9Wr3RR4LHT1QM8Z4BfYygiLqFb
 JHOQedjBReZEDtHNUCtingi1dznLAV+p9w==
X-Google-Smtp-Source: ABdhPJzoYRqgcUZC55edHio14mUAo6ro3Sf5I3dPtJI9PnIXhm4+Udhq145OdzkEF2w6ktY16ehDfg==
X-Received: by 2002:a05:620a:20ce:: with SMTP id
 f14mr4467635qka.163.1613702841569; 
 Thu, 18 Feb 2021 18:47:21 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:c323:c101:d96b:34f1])
 by smtp.gmail.com with ESMTPSA id y2sm5341515qkj.56.2021.02.18.18.47.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 18 Feb 2021 18:47:21 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 03/13] error: grub_error format string add missing format
 code
Date: Thu, 18 Feb 2021 20:47:04 -0600
Message-Id: <34ef75b20148c5643a4b57ac83ec6c23dfd3dcee.1613700218.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1613700218.git.development@efficientek.com>
References: <cover.1613700218.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::730;
 envelope-from=development@efficientek.com; helo=mail-qk1-x730.google.com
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
X-List-Received-Date: Fri, 19 Feb 2021 02:47:29 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/video/bochs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/video/bochs.c b/grub-core/video/bochs.c
index 7a249eb21..30ea1bd82 100644
--- a/grub-core/video/bochs.c
+++ b/grub-core/video/bochs.c
@@ -249,11 +249,11 @@ grub_video_bochs_setup (unsigned int width, unsigned int height,
     }
 
   if (width > BOCHS_MAX_WIDTH)
-    return grub_error (GRUB_ERR_IO, "width must be at most",
+    return grub_error (GRUB_ERR_IO, "width must be at most %d",
 		       BOCHS_MAX_WIDTH);
 
   if (height > BOCHS_MAX_HEIGHT)
-    return grub_error (GRUB_ERR_IO, "height must be at most",
+    return grub_error (GRUB_ERR_IO, "height must be at most %d",
 		       BOCHS_MAX_HEIGHT);
 
   if (width & (BOCHS_WIDTH_ALIGN - 1))
-- 
2.27.0


