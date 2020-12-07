Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kmB9x-0004cN-6Z
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2020 02:42:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54128)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <patrick.rudolph@9elements.com>)
 id 1kmB9s-0004WA-AQ
 for grub-devel@gnu.org; Mon, 07 Dec 2020 02:42:08 -0500
Received: from mail-wm1-x343.google.com ([2a00:1450:4864:20::343]:32817)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <patrick.rudolph@9elements.com>)
 id 1kmB9o-0007lr-7x
 for grub-devel@gnu.org; Mon, 07 Dec 2020 02:42:08 -0500
Received: by mail-wm1-x343.google.com with SMTP id w206so8963348wma.0
 for <grub-devel@gnu.org>; Sun, 06 Dec 2020 23:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=9elements.com; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=fy3UXqpLdmsZmoazBw25MLEXbU3C6fBADhScZG5OaYI=;
 b=RCxQmTkH+QtR8V0CnnRiEDohileoI5gQP3D1LrRe+OQXedHyZOs5R4GkZjSi6o2Hhw
 VRZLsezvNswQ1zE0ztAXjYjKXp9zq1uiPPVDVLdlLiipIuYSnLbVHTBmIyzlwOEE/JTJ
 fS/zXlJXiWpd9xeUkq16fsnMtt5RkJ3RE0MkKkQf8+FvFbHKjQXWFZ3p4ZCJyk+I2Kra
 bEn56Yl+zq/B/Quq/gcQjSz8E+OMbdBhkoW1VZQQRTdBqggNtLIbpquLjE+Mrttpb6tK
 LQcYVwNh00TxlKGwSdAxVnX6G6HTW+kNWJP/q8S5jAsJxdKc7WRsNp6843uvX8GuC0y/
 rrfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=fy3UXqpLdmsZmoazBw25MLEXbU3C6fBADhScZG5OaYI=;
 b=ZOow/NSECRxuVI+uPx96gemCS/7EwE7adl+U2aouZIvjxoVZxh3T1TizQi7/gAp2iB
 2f7CMIBqsCV6lVjzuvx3jrKwHvqiXO3ztWJkHmXC8Bgp0ED2jUM7lsR1Iz6Wtgk67wTJ
 NPixAU7aut7dJOa4GOWy4eSOv6+J28ox497G69T/eyjby48A7pKRVb8JzdQPz/t6nEhD
 i5deMXJkyZ8o8ByE+8Ywj8SpP0RG1u4diXAQrHfqDxawv3YrWVtg6WNWnBD2cQ90pkW0
 kxy4/QzPriITcZWtn44AS4sYVW+p2xrbzGJlFQB0KLhb1tBY74wfipTj6s5theCHPaPo
 dfog==
X-Gm-Message-State: AOAM533hV/2xfhlTtb1SoasVZEA9QY0wMZYdXkd73Lkj+v8RZnfaOrhy
 ZJN+IgjDGEarWWKY0XCiFdw5DTAJPOWhyWPS
X-Google-Smtp-Source: ABdhPJypb9ukFY+dYMqWYJPTfZN8BVIHcbH2xGI3YbFYSAQ6/dNMgJgaz4iEDLJlEvNUZIBVL61JiQ==
X-Received: by 2002:a7b:ce17:: with SMTP id m23mr17048473wmc.117.1607326921564; 
 Sun, 06 Dec 2020 23:42:01 -0800 (PST)
Received: from rudolphp-notebook.9e.network (b2b-78-94-0-50.unitymedia.biz.
 [78.94.0.50])
 by smtp.gmail.com with ESMTPSA id h83sm13979687wmf.9.2020.12.06.23.42.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2020 23:42:01 -0800 (PST)
From: Patrick Rudolph <patrick.rudolph@9elements.com>
To: grub-devel@gnu.org
Cc: Patrick Rudolph <patrick.rudolph@9elements.com>
Subject: [PATCH v2 3/7] usbtrans: Set default maximum packet size
Date: Mon,  7 Dec 2020 08:41:23 +0100
Message-Id: <20201207074127.59286-4-patrick.rudolph@9elements.com>
X-Mailer: git-send-email 2.26.2
In-Reply-To: <20201207074127.59286-1-patrick.rudolph@9elements.com>
References: <20201207074127.59286-1-patrick.rudolph@9elements.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::343;
 envelope-from=patrick.rudolph@9elements.com; helo=mail-wm1-x343.google.com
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
X-List-Received-Date: Mon, 07 Dec 2020 07:42:08 -0000

Set the maximum packet size to 512 for SuperSpeed devices.

Signed-off-by: Patrick Rudolph <patrick.rudolph@9elements.com>
---
 grub-core/bus/usb/usbtrans.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/grub-core/bus/usb/usbtrans.c b/grub-core/bus/usb/usbtrans.c
index 85f081fff..72eb9b598 100644
--- a/grub-core/bus/usb/usbtrans.c
+++ b/grub-core/bus/usb/usbtrans.c
@@ -128,8 +128,12 @@ grub_usb_control_msg (grub_usb_device_t dev,
   setupdata_addr = grub_dma_get_phys (setupdata_chunk);
 
   /* Determine the maximum packet size.  */
-  if (dev->descdev.maxsize0)
+  if (dev->descdev.maxsize0 && dev->speed != GRUB_USB_SPEED_SUPER)
     max = dev->descdev.maxsize0;
+  else if (dev->descdev.maxsize0 && dev->speed == GRUB_USB_SPEED_SUPER)
+    max = 1UL << dev->descdev.maxsize0;
+  else if (dev->speed == GRUB_USB_SPEED_SUPER)
+    max = 512;
   else
     max = 64;
 
-- 
2.26.2


