Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kmB9x-0004cq-DJ
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2020 02:42:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54146)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <patrick.rudolph@9elements.com>)
 id 1kmB9s-0004X3-Sf
 for grub-devel@gnu.org; Mon, 07 Dec 2020 02:42:08 -0500
Received: from mail-wm1-x344.google.com ([2a00:1450:4864:20::344]:35922)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <patrick.rudolph@9elements.com>)
 id 1kmB9p-0007m3-UY
 for grub-devel@gnu.org; Mon, 07 Dec 2020 02:42:08 -0500
Received: by mail-wm1-x344.google.com with SMTP id y23so1100210wmi.1
 for <grub-devel@gnu.org>; Sun, 06 Dec 2020 23:42:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=9elements.com; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=Gjsanv0kqtuH6yh3NP9eZHSZVBMiT9LjA7CK3ZysXrU=;
 b=DXnp9HS/6JXQjOXPzPA/7W0S7KbNTmjFoEnnP7kvHpQbTGXb+MuFShvHKw+gmP5199
 /F0l5StH6SFUWLqeBuyqFRMV7ZbPHwBd7aoX//bDOAUEDSrxOb3s/kamJjwS2Su7T6EM
 b97mgmocns6uC4x/Gm2vEdEwhjrma6c21/WFFEA76DVII/em7YbTB0CHcn6Fgw4xQl7A
 msEyyUYIoytRu1jNy+G9CTI+vU6k2IA89VYirwBhdl+zn7JC+WrlYqIVIxnFzgJKmBu+
 ONAIooPGOQ/FUUXwx6OKmRtUeGdB553VHOVSfO8wJlOSl2Vs1cMYswgnDUMr7+98IIiq
 KTxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=Gjsanv0kqtuH6yh3NP9eZHSZVBMiT9LjA7CK3ZysXrU=;
 b=BGQfixZx82Togk0h8XD2DH03y+SaMJcI+zerUeBVYXL6wne8GGlWjL+JAFtb35Z9CV
 BAXdSrMg3dGmQUYlLMA2PAcW5pfxP0dVEqunoVH8WUTCrpqsURO2dXURpS987aKBtSK2
 I6NcPsUyBZ2c2AXvlEB2LawaoALNIcuqlnGIQzTMVN3nLpUZpN0abxO5efSAGE4y4UHr
 TzRmGTSBJ+dG5QBddRj/JSTycFGuY2V43KYJaR6/e4KmcrgnjQDI2S5sVmwgPDR+q3Ry
 yGQpY0LVhxivg/LSIgQlMalt5N9cE5e84zYa4ZspT1kGz0jAL+NLWY2SOLyjp2FZm+WH
 Sswg==
X-Gm-Message-State: AOAM532UaCmQA1GXbSEsX3vQGzdhuSYxorbqz7wNWlZASyuSaDfNmiXK
 X69hhKe/mN8FHQh2urYOOqP6oyP8er7wfYK8
X-Google-Smtp-Source: ABdhPJwBeLkNzJ4GbEjVMwGT8X5ONtxFMWceICw6xLX8G2/Cj9QGIpKMmtqbEfhfdLNwWW2kAAySSg==
X-Received: by 2002:a1c:6746:: with SMTP id b67mr16736482wmc.8.1607326923362; 
 Sun, 06 Dec 2020 23:42:03 -0800 (PST)
Received: from rudolphp-notebook.9e.network (b2b-78-94-0-50.unitymedia.biz.
 [78.94.0.50])
 by smtp.gmail.com with ESMTPSA id h83sm13979687wmf.9.2020.12.06.23.42.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2020 23:42:02 -0800 (PST)
From: Patrick Rudolph <patrick.rudolph@9elements.com>
To: grub-devel@gnu.org
Cc: Patrick Rudolph <patrick.rudolph@9elements.com>
Subject: [PATCH v2 5/7] grub-core/bus/usb/usbhub: Add new private fields for
 xHCI controller
Date: Mon,  7 Dec 2020 08:41:25 +0100
Message-Id: <20201207074127.59286-6-patrick.rudolph@9elements.com>
X-Mailer: git-send-email 2.26.2
In-Reply-To: <20201207074127.59286-1-patrick.rudolph@9elements.com>
References: <20201207074127.59286-1-patrick.rudolph@9elements.com>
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
X-List-Received-Date: Mon, 07 Dec 2020 07:42:09 -0000

Store the root port number, the route, consisting out of the port ID
in each nibble, and a pointer to driver private data.

Signed-off-by: Patrick Rudolph <patrick.rudolph@9elements.com>
---
 grub-core/bus/usb/usbhub.c | 14 ++++++++++----
 include/grub/usb.h         |  5 +++++
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/grub-core/bus/usb/usbhub.c b/grub-core/bus/usb/usbhub.c
index df1913aee..63bee1d1a 100644
--- a/grub-core/bus/usb/usbhub.c
+++ b/grub-core/bus/usb/usbhub.c
@@ -49,7 +49,9 @@ static grub_usb_controller_dev_t grub_usb_list;
 static grub_usb_device_t
 grub_usb_hub_add_dev (grub_usb_controller_t controller,
                       grub_usb_speed_t speed,
-                      int split_hubport, int split_hubaddr)
+                      int split_hubport, int split_hubaddr,
+                      int root_portno,
+                      grub_uint32_t route)
 {
   grub_usb_device_t dev;
   int i;
@@ -65,6 +67,8 @@ grub_usb_hub_add_dev (grub_usb_controller_t controller,
   dev->speed = speed;
   dev->split_hubport = split_hubport;
   dev->split_hubaddr = split_hubaddr;
+  dev->root_port = root_portno;
+  dev->route = route;
 
   if (controller->dev->attach_dev) {
     err = controller->dev->attach_dev (controller, dev);
@@ -245,7 +249,7 @@ attach_root_port (struct grub_usb_hub *hub, int portno,
      and full/low speed device connected to OHCI/UHCI needs not
      transaction translation - e.g. hubport and hubaddr should be
      always none (zero) for any device connected to any root hub. */
-  dev = grub_usb_hub_add_dev (hub->controller, speed, 0, 0);
+  dev = grub_usb_hub_add_dev (hub->controller, speed, 0, 0, portno, 0);
   hub->controller->dev->pending_reset = 0;
   npending--;
   if (! dev)
@@ -673,10 +677,12 @@ poll_nonroot_hub (grub_usb_device_t dev)
 		    split_hubport = dev->split_hubport;
 		    split_hubaddr = dev->split_hubaddr;
 		  }
-		
+
+
 	      /* Add the device and assign a device address to it.  */
 	      next_dev = grub_usb_hub_add_dev (&dev->controller, speed,
-					       split_hubport, split_hubaddr);
+					       split_hubport, split_hubaddr, dev->root_port,
+					       dev->route << 4 | (i & 0xf));
 	      if (dev->controller.dev->pending_reset)
 		{
 		  dev->controller.dev->pending_reset = 0;
diff --git a/include/grub/usb.h b/include/grub/usb.h
index 5c5fb5ec4..5a3325b7d 100644
--- a/include/grub/usb.h
+++ b/include/grub/usb.h
@@ -233,6 +233,11 @@ struct grub_usb_device
   int split_hubport;
 
   int split_hubaddr;
+
+  /* xHCI specific information */
+  int root_port;
+  grub_uint32_t route;
+  void *xhci_priv;
 };
 
 
-- 
2.26.2


