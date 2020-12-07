Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kmB9s-0004WY-JF
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2020 02:42:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54078)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <patrick.rudolph@9elements.com>)
 id 1kmB9q-0004U1-Nw
 for grub-devel@gnu.org; Mon, 07 Dec 2020 02:42:06 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f]:40699)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <patrick.rudolph@9elements.com>)
 id 1kmB9o-0007ln-7i
 for grub-devel@gnu.org; Mon, 07 Dec 2020 02:42:06 -0500
Received: by mail-wm1-x32f.google.com with SMTP id a3so12680948wmb.5
 for <grub-devel@gnu.org>; Sun, 06 Dec 2020 23:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=9elements.com; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=yCT1jE/PqepTpjQpSiWv70aoW7Sn2NhUI4MxeLo+UZQ=;
 b=SLr7ki4Cp8lvXQfdEG9o/dIakTmwuJaz9fsh7SNLa+eZ9NBwA+J7J+MGPA7OVNHJXW
 BoaoRDORwK2DgiPZnorSI7MzHrtOS7vLrFa4cdOE/WThnqVfaFWN2SsYEVuRmZ7GP19X
 iMlJIH3j7f6iRkhpofDtnzGD/s32vhD0xVv3wx5FbTghKnq+CMycq41yxzZHLRVeioRV
 pEzilDKtJ+E5vupfr89oSjs7KQ99hYfbcQZ5/x8fdVZHPX/MtySecS9VLgQ35+gkkVeG
 OYKB4yB/D0MAw12cI/ChUFDKZd6eE2UHvkO106X2ZF0/IBZot2QLOV0IhMSBucbSnEGw
 iGdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=yCT1jE/PqepTpjQpSiWv70aoW7Sn2NhUI4MxeLo+UZQ=;
 b=M6HjtyGhrZhCP37QVyD7jofwybgPsqu8GGCtkpKtxdAjy5jsPYLJfmYfYJijx6QxR0
 pK3eLY97Nh1AMekpIu5cbKksJ1GqgDngO8xCUVGUSHvgZXURC48Q5EaNRiATmFIY9i5P
 yRHxq/0OohS3E2c93iijQM5vVrVkbM/qh46Z+v6A39jZKCQLrNIt9+VIkL7yrfMnMgRT
 GC1hrRRLW9TdkrQxyznKQH79InExdb4o48SnJ4Fwc6qT1cVvKepkQOZVKaMX8Q0RM9cV
 mXHJ+1M05eV/IMb2YyzAWgcSyQmEAvEkKEE5l+Bk02qD9cD49/fRDeMFefIlfn4u1MFe
 pe2g==
X-Gm-Message-State: AOAM530XWsTev6MGskzvOgEUXFrOwY7ql5tvJAua/ptgtJhazcwRey2j
 wdvnXyoQzbqYqRrKdb5gJgNypcM62zHZw/Ac
X-Google-Smtp-Source: ABdhPJyx7pdSto6jrc5ff8fkoxzVYxfOKAfDedodHhO4W8YXHpD54T7Hr9bpmD0D2aO2aw40ZXLrDw==
X-Received: by 2002:a1c:e901:: with SMTP id q1mr17161953wmc.148.1607326920762; 
 Sun, 06 Dec 2020 23:42:00 -0800 (PST)
Received: from rudolphp-notebook.9e.network (b2b-78-94-0-50.unitymedia.biz.
 [78.94.0.50])
 by smtp.gmail.com with ESMTPSA id h83sm13979687wmf.9.2020.12.06.23.42.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2020 23:42:00 -0800 (PST)
From: Patrick Rudolph <patrick.rudolph@9elements.com>
To: grub-devel@gnu.org
Cc: Patrick Rudolph <patrick.rudolph@9elements.com>
Subject: [PATCH v2 2/7] usb: Add enum for xHCI
Date: Mon,  7 Dec 2020 08:41:22 +0100
Message-Id: <20201207074127.59286-3-patrick.rudolph@9elements.com>
X-Mailer: git-send-email 2.26.2
In-Reply-To: <20201207074127.59286-1-patrick.rudolph@9elements.com>
References: <20201207074127.59286-1-patrick.rudolph@9elements.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=patrick.rudolph@9elements.com; helo=mail-wm1-x32f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 07 Dec 2020 07:42:07 -0000

Will be used in future patches.

Signed-off-by: Patrick Rudolph <patrick.rudolph@9elements.com>
---
 include/grub/usb.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/include/grub/usb.h b/include/grub/usb.h
index 0527a3e2b..f65ac4f5d 100644
--- a/include/grub/usb.h
+++ b/include/grub/usb.h
@@ -47,7 +47,8 @@ typedef enum
     GRUB_USB_SPEED_NONE,
     GRUB_USB_SPEED_LOW,
     GRUB_USB_SPEED_FULL,
-    GRUB_USB_SPEED_HIGH
+    GRUB_USB_SPEED_HIGH,
+    GRUB_USB_SPEED_SUPER
   } grub_usb_speed_t;
 
 typedef int (*grub_usb_iterate_hook_t) (grub_usb_device_t dev, void *data);
-- 
2.26.2


