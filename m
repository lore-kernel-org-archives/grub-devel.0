Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kkT8n-0001IA-5S
	for mharc-grub-devel@gnu.org; Wed, 02 Dec 2020 09:29:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:53996)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <patrick.rudolph@9elements.com>)
 id 1kkPP5-0005Ba-4n
 for grub-devel@gnu.org; Wed, 02 Dec 2020 05:30:31 -0500
Received: from mail-wm1-x344.google.com ([2a00:1450:4864:20::344]:54698)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <patrick.rudolph@9elements.com>)
 id 1kkPOy-0007gm-SM
 for grub-devel@gnu.org; Wed, 02 Dec 2020 05:30:30 -0500
Received: by mail-wm1-x344.google.com with SMTP id d3so5751936wmb.4
 for <grub-devel@gnu.org>; Wed, 02 Dec 2020 02:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=9elements.com; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=yCT1jE/PqepTpjQpSiWv70aoW7Sn2NhUI4MxeLo+UZQ=;
 b=Ut8Bo8i/Ka5O0KeYpSHHXpWRy0K+yXJA02axtO8FA6Zyd3Jmqg1n3eiCx5QnZlDPYe
 BbVIha4ixjsnaShJHg/0jBIpI7S+ftzwDRuxswOHATU0EKwMbiFnryQzeyEDKPEzQM1w
 QtHPOhp3PAfZNwAJGKMj8fQ+FWZF3M1x8NUcbJWBXbkOiqKqEJJDqIdoEvWUWbP57alN
 uYPdE8Ysu4sMaIPIGqY7JYf4RymxK6ago+eEMoSCyTttmsjA0KilqxWbB7cMZh21i6O4
 jfcHn+lsr363oyi1zE6jdH2mBIRO1KBxc05SLz8LZhPFQBFGEi7pJrthPjOMviEhX4sB
 EDHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=yCT1jE/PqepTpjQpSiWv70aoW7Sn2NhUI4MxeLo+UZQ=;
 b=NmK4M6tIFmReOUiiuS5HpdRx1KzrQ2chlDdaNq2DvgrGKup3hP1ytVmTPLkf5tL3+j
 pUb86mWO8LmtxNE5F6FNPaC8aEcIq3ROm4qkBpewkfBeCUDSNgpj6q5aR4Vl80zk2dDj
 ntk5JAaupLDMpFqI35l1NFvODfQWtiB4TK97EMMaevLXnc4G09idzWPSUPQptuqsgXHu
 Qu5d7cfW//hY5kk5vQKgl03EowmOvn+lGDBxwBzdqOcgqPsJUvkWDnZBrbYDCsRl395M
 Ise3rUxatd7DNdsdViXsikqi6fJXYyPiqe+R4Qn9ZpZAyc9znQzan/rBMuzNuMKLR/WW
 0V4w==
X-Gm-Message-State: AOAM533Du8RM2nOd4+d/oaRzWItm/f2ga8g6XU2cva0YnFJHwsRi8+kf
 a6mQ8BrCurqo4pKhqQcUwJ/IiKIFeE4S6GFe
X-Google-Smtp-Source: ABdhPJxDWQ7S0EeStnrsxz1PpM4l2aiQnmoBNHAI3QAXE5Q91QilceBNXIZs7r1yIkD87vYtmUkYPQ==
X-Received: by 2002:a1c:5603:: with SMTP id k3mr2379558wmb.151.1606905017197; 
 Wed, 02 Dec 2020 02:30:17 -0800 (PST)
Received: from rudolphp-notebook.9e.network (b2b-78-94-0-50.unitymedia.biz.
 [78.94.0.50])
 by smtp.gmail.com with ESMTPSA id f17sm1493859wmh.10.2020.12.02.02.30.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2020 02:30:16 -0800 (PST)
From: Patrick Rudolph <patrick.rudolph@9elements.com>
To: grub-devel@gnu.org
Cc: Patrick Rudolph <patrick.rudolph@9elements.com>
Subject: [PATCH 2/6] usb: Add enum for xHCI
Date: Wed,  2 Dec 2020 11:29:23 +0100
Message-Id: <20201202102927.643312-3-patrick.rudolph@9elements.com>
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
X-List-Received-Date: Wed, 02 Dec 2020 10:30:31 -0000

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


