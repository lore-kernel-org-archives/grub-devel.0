Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nWQBg-0002vq-GR
	for mharc-grub-devel@gnu.org; Mon, 21 Mar 2022 18:07:40 -0400
Received: from eggs.gnu.org ([209.51.188.92]:34786)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chkimes@github.com>)
 id 1nWQBf-0002r9-9E
 for grub-devel@gnu.org; Mon, 21 Mar 2022 18:07:39 -0400
Received: from [2607:f8b0:4864:20::732] (port=39470
 helo=mail-qk1-x732.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <chkimes@github.com>)
 id 1nWQBd-0004d7-BY
 for grub-devel@gnu.org; Mon, 21 Mar 2022 18:07:38 -0400
Received: by mail-qk1-x732.google.com with SMTP id b67so12760812qkc.6
 for <grub-devel@gnu.org>; Mon, 21 Mar 2022 15:07:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=github.com; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=RJWTqp4mIawi1XGQAYWBbmkswPcQN6n0XUcDTqqTTHY=;
 b=Eq1OSKKah9CzYkQ5On+KBA+y478TRRoGnw/UppEgN0N4Lq6gFizdkYfcraIPHfByvW
 tVBngJGk8GvoXjveVjAaug3mV3HKbLI0MOCSUlVWbbj1UF+cLuZvkA/ZDQ77yp/bGDOX
 TYkisKxa4nVYmOPfF0IRluTHIndWo44mWgNt28ZOHghJwxreVYE4fiIrrAOGXlYbRgH1
 YXaRigek8stc1tkVuRexnxErFh9h/h8i7wH32j3cqbYh17pMWco11uZXy8ndJ17b8sIm
 zV2+AM6A/N8vBLUHD0JMGm+vglsGEz3A6x8Istwbs/u6ziDrvtUox4s7i12YcjQWwpe0
 bEtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=RJWTqp4mIawi1XGQAYWBbmkswPcQN6n0XUcDTqqTTHY=;
 b=EM1SAfevwpXPl03sHS64dgV3Q8ph8O/NO85GtiXd6j6kLDk0RFK7cc8CPZkGDHYQk4
 1+YOWnEDLHyOPSnflYGkACS8lt5rvRCrg6iLdCymAXWtpw8m8lWnhgVHLgBCJrmS+Kzk
 3CjHpjhdMcp38UBAIIZoNVEavDVwYrzw/zSHWA16/4YOiLnaKHt8Jq/DFHM4SJs8szvH
 SoBaNNLiHMIQql9CSjRf8mUkasjQFQLyALdonyJCUOsvlktks73DoUkG0NmLMBN9REaA
 Y1XeQb5hIgIIUuomKZ5NBuE+TIMDzRIJ9zygwHrLIlzPgnZxQOJ/kBbDT5p32GCE5b8T
 38BQ==
X-Gm-Message-State: AOAM531+4zttEjrUgVLcc7dF2MQh242aHXcP5yiCoRPpGf523CY362hQ
 RbJ5/PtUoc14gVXcpvoCPA0bzqdsBsWMi06lAGBNBNF8ndKkbq9mmb88BaKyl3DWRh/BpMl4A7Y
 o5dsSS26Q9cjysZKojS0mNpD8qlFno3Zm5OuJn7NufvlUiuMbgJ9Hn4hJlZX7Ag==
X-Google-Smtp-Source: ABdhPJzQOiH+fC51T7dRbZ1AjBp6TklrEmsf3tTJ6JUU7w2mQI/3rvj/gq63/GJTZR1QpzRYmD6GNQ==
X-Received: by 2002:a05:620a:4720:b0:67d:7324:c30e with SMTP id
 bs32-20020a05620a472000b0067d7324c30emr14149489qkb.382.1647900456154; 
 Mon, 21 Mar 2022 15:07:36 -0700 (PDT)
Received: from a-Virtual-Machine.mshome.net ([136.56.89.57])
 by smtp.gmail.com with ESMTPSA id
 w1-20020ac857c1000000b002e1e899badesm12546529qta.72.2022.03.21.15.07.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Mar 2022 15:07:35 -0700 (PDT)
From: Chad Kimes <chkimes@github.com>
To: grub-devel@gnu.org
Cc: Chad Kimes <chkimes@github.com>
Subject: [PATCH v2 1/2] Print VLAN info in EFI device path
Date: Mon, 21 Mar 2022 18:07:31 -0400
Message-Id: <20220321220732.557752-2-chkimes@github.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20220321220732.557752-1-chkimes@github.com>
References: <20220321220732.557752-1-chkimes@github.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::732
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::732;
 envelope-from=chkimes@github.com; helo=mail-qk1-x732.google.com
X-Spam_score_int: -6
X-Spam_score: -0.7
X-Spam_bar: /
X-Spam_report: (-0.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Mon, 21 Mar 2022 22:07:39 -0000

Signed-off-by: Chad Kimes <chkimes@github.com>
---
 grub-core/kern/efi/efi.c | 7 +++++++
 include/grub/efi/api.h   | 9 +++++++++
 2 files changed, 16 insertions(+)

diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
index 18858c327..d60a0b3e6 100644
--- a/grub-core/kern/efi/efi.c
+++ b/grub-core/kern/efi/efi.c
@@ -832,6 +832,13 @@ grub_efi_print_device_path (grub_efi_device_path_t *dp)
 			     sata->lun);
 	      }
 	      break;
+	    case GRUB_EFI_VLAN_DEVICE_PATH_SUBTYPE:
+	      {
+		grub_efi_vlan_device_path_t *vlan;
+		vlan = (grub_efi_vlan_device_path_t *) dp;
+		grub_printf ("/Vlan(%u)", vlan->vlan_id);
+	      }
+	      break;
 
 	    case GRUB_EFI_VENDOR_MESSAGING_DEVICE_PATH_SUBTYPE:
 	      dump_vendor_path ("Messaging",
diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
index 6c8d06e15..b8ec19aab 100644
--- a/include/grub/efi/api.h
+++ b/include/grub/efi/api.h
@@ -903,6 +903,15 @@ struct grub_efi_sata_device_path
 } GRUB_PACKED;
 typedef struct grub_efi_sata_device_path grub_efi_sata_device_path_t;
 
+#define GRUB_EFI_VLAN_DEVICE_PATH_SUBTYPE		20
+
+struct grub_efi_vlan_device_path
+{
+  grub_efi_device_path_t header;
+  grub_efi_uint16_t vlan_id;
+} GRUB_PACKED;
+typedef struct grub_efi_vlan_device_path grub_efi_vlan_device_path_t;
+
 #define GRUB_EFI_VENDOR_MESSAGING_DEVICE_PATH_SUBTYPE	10
 
 /* Media Device Path.  */
-- 
2.25.1


