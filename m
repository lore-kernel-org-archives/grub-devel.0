Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pxk6H-00074H-HC
	for mharc-grub-devel@gnu.org; Sat, 13 May 2023 03:55:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pxk6E-00072b-Ld
 for grub-devel@gnu.org; Sat, 13 May 2023 03:55:30 -0400
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pxk6D-0003Yj-61
 for grub-devel@gnu.org; Sat, 13 May 2023 03:55:30 -0400
Received: by mail-qk1-x732.google.com with SMTP id
 af79cd13be357-7576e0b14ceso430621285a.1
 for <grub-devel@gnu.org>; Sat, 13 May 2023 00:55:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1683964528;
 x=1686556528; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Ua25hs8FIGiCPs6a62UNe0KEL0ZgUsgEq7/yqAdi53w=;
 b=U7PoOIlQyvcCHoNgkFeHDVGFbqrlJHTYx3eiz0HSk3A4si2/+997+DrO1lHVoQ647+
 rbXNzuI+a/KfH+KtEFcW3QbHhybyJo4QLXc4uc+jq+rHSmznVOw4y9C822cz0T/7K0e/
 9SYdXrh/VPBJ1jpSn17+aXLzc0BItF7QMztxljOt2x7EkjKU2TQvVHeNh25H8lfAjt8b
 qP3x9qWMRQGLgsTAWmswFv3ejLJEVHQbfAEY6M26xcHfdZILMXmx3AF8ia8A5lgaBH5r
 TFyz0tRummd6IfLvfPX6GVkuMZwPs/uS81Atefq2WcOedRhE6mLXuf0jhFl9GpnE6wYd
 2QwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1683964528; x=1686556528;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Ua25hs8FIGiCPs6a62UNe0KEL0ZgUsgEq7/yqAdi53w=;
 b=V+A8YmFTfqZu8v3Gq9p/yXVysfA5MMLqGJ70i9hf3u15xjMfllJ/1Fr6YfHBz56RBn
 wJLkgl8F7D0w31bXUS3gcZtKfZ3CaOXSKaRbz4f3iZyCWp7dgn5vrF1Q/bp+McutA5a1
 JxfMs8rD9kn5/P8QbwaGd1aaqJg+7oWb6ETitYppzfxyoJzaMjJs8NqVB4AC2IM03btu
 8llhSRJJNOGmUVd84Re3T+fBAmbVZ4UmXf/M/Pa+OyIE9+1L7yOZCnFu8jq/LOgytb6p
 biVQ7bNRFpq3dazRxrKEFd5UlTTIRIAunw3uzWGFerUGcXYRyABpU+pFBLSxUXGxbOp1
 vTzg==
X-Gm-Message-State: AC+VfDyiSMlbAIVB/PbBUSLI9QpLphInqQI7krIG+fMk1XRqUoGU0l9s
 /7txC1YyXWavZRPE4emLl8y30Ore1byqzor6rc4=
X-Google-Smtp-Source: ACHHUZ6oo7P199+biQ1ero0o4vpC9DyvUSYiqTgza1O6OuXxh6EIBA5C6exvHmamZYlBrji0h+cBYg==
X-Received: by 2002:a05:6214:27e8:b0:61b:5a60:329c with SMTP id
 jt8-20020a05621427e800b0061b5a60329cmr35623457qvb.39.1683964527929; 
 Sat, 13 May 2023 00:55:27 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 w16-20020a0cc250000000b00604ee171d99sm3470761qvh.106.2023.05.13.00.55.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 13 May 2023 00:55:27 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Peter Zijlstra <peterz@infradead.org>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 2/2] pci: Rename GRUB_PCI_CLASS_*
Date: Sat, 13 May 2023 02:54:52 -0500
Message-Id: <0eb2d7c01d9b6e4fed68a6736a453b470bd4023c.1683963581.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1683963580.git.development@efficientek.com>
References: <cover.1683963580.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::732;
 envelope-from=development@efficientek.com; helo=mail-qk1-x732.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sat, 13 May 2023 07:55:30 -0000

From: "peterz@infradead.org" <peterz@infradead.org>

Glenn suggested to rename the existing PCI_CLASS defines to have
explicit class and subclass names.

Suggested-by: Glenn Washburn <development@efficientek.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
---
 grub-core/kern/i386/qemu/init.c     | 4 ++--
 grub-core/video/efi_uga.c           | 2 +-
 grub-core/video/radeon_fuloong2e.c  | 2 +-
 grub-core/video/radeon_yeeloong3a.c | 2 +-
 grub-core/video/sis315pro.c         | 2 +-
 grub-core/video/sm712.c             | 2 +-
 include/grub/pci.h                  | 4 ++--
 7 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/grub-core/kern/i386/qemu/init.c b/grub-core/kern/i386/qemu/init.c
index 4e84d3ba1e35..08f81d25e686 100644
--- a/grub-core/kern/i386/qemu/init.c
+++ b/grub-core/kern/i386/qemu/init.c
@@ -168,11 +168,11 @@ enable_cards (grub_pci_device_t dev,
 
   class = (grub_pci_read (addr) >> 16) & 0xffff;
 
-  if (class == GRUB_PCI_CLASS_SUBCLASS_VGA)
+  if (class == GRUB_PCI_CLASS_DISPLAY_VGA)
     cmd |= GRUB_PCI_COMMAND_IO_ENABLED
       | GRUB_PCI_COMMAND_MEM_ENABLED;
 
-  if (class == GRUB_PCI_CLASS_SUBCLASS_USB)
+  if (class == GRUB_PCI_CLASS_SERIAL_USB)
     return 0;
 
   addr = grub_pci_make_address (dev, GRUB_PCI_REG_COMMAND);
diff --git a/grub-core/video/efi_uga.c b/grub-core/video/efi_uga.c
index e74d6c235000..ac636caa28fc 100644
--- a/grub-core/video/efi_uga.c
+++ b/grub-core/video/efi_uga.c
@@ -100,7 +100,7 @@ find_card (grub_pci_device_t dev, grub_pci_id_t pciid, void *data)
   addr = grub_pci_make_address (dev, GRUB_PCI_REG_CLASS);
   subclass = (grub_pci_read (addr) >> 16) & 0xffff;
 
-  if (subclass != GRUB_PCI_CLASS_SUBCLASS_VGA)
+  if (subclass != GRUB_PCI_CLASS_DISPLAY_VGA)
     return 0;
 
   /* Enable MEM address spaces */
diff --git a/grub-core/video/radeon_fuloong2e.c b/grub-core/video/radeon_fuloong2e.c
index 40917acb765d..f1b4c591bbf3 100644
--- a/grub-core/video/radeon_fuloong2e.c
+++ b/grub-core/video/radeon_fuloong2e.c
@@ -72,7 +72,7 @@ find_card (grub_pci_device_t dev, grub_pci_id_t pciid, void *data)
   addr = grub_pci_make_address (dev, GRUB_PCI_REG_CLASS);
   class = grub_pci_read (addr);
 
-  if (((class >> 16) & 0xffff) != GRUB_PCI_CLASS_SUBCLASS_VGA
+  if (((class >> 16) & 0xffff) != GRUB_PCI_CLASS_DISPLAY_VGA
       || pciid != 0x515a1002)
     return 0;
 
diff --git a/grub-core/video/radeon_yeeloong3a.c b/grub-core/video/radeon_yeeloong3a.c
index 48631c1815df..61b70ef26b43 100644
--- a/grub-core/video/radeon_yeeloong3a.c
+++ b/grub-core/video/radeon_yeeloong3a.c
@@ -71,7 +71,7 @@ find_card (grub_pci_device_t dev, grub_pci_id_t pciid, void *data)
   addr = grub_pci_make_address (dev, GRUB_PCI_REG_CLASS);
   class = grub_pci_read (addr);
 
-  if (((class >> 16) & 0xffff) != GRUB_PCI_CLASS_SUBCLASS_VGA
+  if (((class >> 16) & 0xffff) != GRUB_PCI_CLASS_DISPLAY_VGA
       || pciid != 0x96151002)
     return 0;
 
diff --git a/grub-core/video/sis315pro.c b/grub-core/video/sis315pro.c
index 4d2f9999a9a7..ad3bb4dc7bd2 100644
--- a/grub-core/video/sis315pro.c
+++ b/grub-core/video/sis315pro.c
@@ -100,7 +100,7 @@ find_card (grub_pci_device_t dev, grub_pci_id_t pciid, void *data)
   addr = grub_pci_make_address (dev, GRUB_PCI_REG_CLASS);
   class = grub_pci_read (addr);
 
-  if (((class >> 16) & 0xffff) != GRUB_PCI_CLASS_SUBCLASS_VGA
+  if (((class >> 16) & 0xffff) != GRUB_PCI_CLASS_DISPLAY_VGA
       || pciid != GRUB_SIS315PRO_PCIID)
     return 0;
 
diff --git a/grub-core/video/sm712.c b/grub-core/video/sm712.c
index 65f59f84b11a..e8967308d54c 100644
--- a/grub-core/video/sm712.c
+++ b/grub-core/video/sm712.c
@@ -372,7 +372,7 @@ find_card (grub_pci_device_t dev, grub_pci_id_t pciid, void *data)
   addr = grub_pci_make_address (dev, GRUB_PCI_REG_CLASS);
   class = grub_pci_read (addr);
 
-  if (((class >> 16) & 0xffff) != GRUB_PCI_CLASS_SUBCLASS_VGA
+  if (((class >> 16) & 0xffff) != GRUB_PCI_CLASS_DISPLAY_VGA
       || pciid != GRUB_SM712_PCIID)
     return 0;
 
diff --git a/include/grub/pci.h b/include/grub/pci.h
index b228bb1b71fd..d4ce92b2d5f0 100644
--- a/include/grub/pci.h
+++ b/include/grub/pci.h
@@ -81,8 +81,8 @@
 #define  GRUB_PCI_STATUS_DEVSEL_TIMING_SHIFT 9
 #define  GRUB_PCI_STATUS_DEVSEL_TIMING_MASK 0x0600
 
-#define  GRUB_PCI_CLASS_SUBCLASS_VGA  0x0300
-#define  GRUB_PCI_CLASS_SUBCLASS_USB  0x0c03
+#define  GRUB_PCI_CLASS_DISPLAY_VGA           0x0300
+#define  GRUB_PCI_CLASS_SERIAL_USB            0x0c03
 #define  GRUB_PCI_CLASS_COMMUNICATION_SERIAL  0x0700
 #define  GRUB_PCI_CLASS_COMMUNICATION_MODEM   0x0703
 
-- 
2.34.1


