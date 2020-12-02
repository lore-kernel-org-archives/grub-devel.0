Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kkT8n-0001IV-D4
	for mharc-grub-devel@gnu.org; Wed, 02 Dec 2020 09:29:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54124)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <patrick.rudolph@9elements.com>)
 id 1kkPPB-0005F6-7c
 for grub-devel@gnu.org; Wed, 02 Dec 2020 05:30:37 -0500
Received: from mail-wm1-x344.google.com ([2a00:1450:4864:20::344]:55980)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <patrick.rudolph@9elements.com>)
 id 1kkPP3-0007hv-72
 for grub-devel@gnu.org; Wed, 02 Dec 2020 05:30:36 -0500
Received: by mail-wm1-x344.google.com with SMTP id x22so5656762wmc.5
 for <grub-devel@gnu.org>; Wed, 02 Dec 2020 02:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=9elements.com; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=LLIuzp2HP1qeW8NZMoMMuBFa0BSOn5gFOzn5mRUxIJY=;
 b=Lu0qMdE+xVqyd1e87YjChtyjebIGvlLRIT/tBlh/jDc4e63eP8o1RClHwoVMYrOKgq
 2BY6yzQyk9jQjj0smBGG/pOQi8/1MtkUHFNYP/LTYnsfUZE+DnJqC4MObBGgd7MXf17/
 Zuc0yUONp/UQLZExQTsN8MN0Me6MbNKcx/61LKYy/ZhVuJ/EMWWPOFK0wMkLIKaGtU1x
 xggj5YnUyOYPaj+ULlfeA5OgL8HXJX5ncY1x9U/cuKdWJ0miaeo4flQbHKBTNRnEwCXW
 sio71LKSm1TNRMJTRV6YickdGzIDn/8C9kCPN+Jz8XzDjhbMpomksGSVwg44RVh97bS4
 uRTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=LLIuzp2HP1qeW8NZMoMMuBFa0BSOn5gFOzn5mRUxIJY=;
 b=jynkCzGWjeiQCI8jmAGrkV9cfwNUn+oTIQ0T0O6xjXyNSoFR4+1ER+iO7KS7yx7QXn
 Mtqh/8+tN0QhFSELH/PXdd4eNoY/i/c8c9ouvH7SiaUl183Es2N0lN1OpkJy1h55gMc1
 2iWMpMjF/ImGdQft1dh01WsdKYEL7TZdlItrYFX/VwZoPgq/OLP1RVJeTxMuAbXAh0L+
 SZqNTp8RB2PJXO3eg6bQ0aZqztsSrK+cXr46XC0fwaU/BWAlk07qLNXiM3b8xwe3/9Cj
 gD32wFtF3zEl2eYasIJPKUNK+JwuJxpQe6YRl3ovV+uviHxcDQCXEhuCD3nUbP/v6ucU
 HlFw==
X-Gm-Message-State: AOAM530zmEvceX7x54METnHlcHmSBZMwnRF/twl/v8/4osoH6IWZxXor
 8wECAY/goNl0cujP+fPFRdKa/EI7ZIG+4rh+
X-Google-Smtp-Source: ABdhPJxz39aoIgdmdpEMX4JU+wbo6eK5K8ATIjL52wDJjN8o4MPLTonRMURiHQyZK5wMPSnrItU0mQ==
X-Received: by 2002:a1c:7909:: with SMTP id l9mr2394331wme.120.1606905022682; 
 Wed, 02 Dec 2020 02:30:22 -0800 (PST)
Received: from rudolphp-notebook.9e.network (b2b-78-94-0-50.unitymedia.biz.
 [78.94.0.50])
 by smtp.gmail.com with ESMTPSA id f17sm1493859wmh.10.2020.12.02.02.30.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2020 02:30:22 -0800 (PST)
From: Patrick Rudolph <patrick.rudolph@9elements.com>
To: grub-devel@gnu.org
Cc: Patrick Rudolph <patrick.rudolph@9elements.com>
Subject: [PATCH 3/6] usbtrans: Set default maximum packet size
Date: Wed,  2 Dec 2020 11:29:24 +0100
Message-Id: <20201202102927.643312-4-patrick.rudolph@9elements.com>
X-Mailer: git-send-email 2.26.2
In-Reply-To: <20201202102927.643312-1-patrick.rudolph@9elements.com>
References: <20201202102927.643312-1-patrick.rudolph@9elements.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::344;
 envelope-from=patrick.rudolph@9elements.com; helo=mail-wm1-x344.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 02 Dec 2020 09:29:55 -0500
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
X-List-Received-Date: Wed, 02 Dec 2020 10:30:37 -0000

Set the maximum packet size to 512 for SuperSpeed devices.

Signed-off-by: Patrick Rudolph <patrick.rudolph@9elements.com>
---
 grub-core/bus/usb/usbtrans.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/grub-core/bus/usb/usbtrans.c b/grub-core/bus/usb/usbtrans.c
index 85f081fff..5b68f17f9 100644
--- a/grub-core/bus/usb/usbtrans.c
+++ b/grub-core/bus/usb/usbtrans.c
@@ -130,6 +130,8 @@ grub_usb_control_msg (grub_usb_device_t dev,
   /* Determine the maximum packet size.  */
   if (dev->descdev.maxsize0)
     max = dev->descdev.maxsize0;
+  else if (dev->speed == GRUB_USB_SPEED_SUPER)
+    max = 512;
   else
     max = 64;
 
-- 
2.26.2


