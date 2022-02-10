Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nI1v9-0007Cs-CN
	for mharc-grub-devel@gnu.org; Thu, 10 Feb 2022 00:23:07 -0500
Received: from eggs.gnu.org ([209.51.188.92]:39552)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nI1v3-0007Bm-I1
 for grub-devel@gnu.org; Thu, 10 Feb 2022 00:23:05 -0500
Received: from [2607:f8b0:4864:20::f36] (port=45746
 helo=mail-qv1-xf36.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nI1v1-0008Qn-EC
 for grub-devel@gnu.org; Thu, 10 Feb 2022 00:23:01 -0500
Received: by mail-qv1-xf36.google.com with SMTP id c14so3847238qvl.12
 for <grub-devel@gnu.org>; Wed, 09 Feb 2022 21:22:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=6yx57wSUKGZgryP70dWBy4XkYvTG7lQM4QUWYOSDVec=;
 b=OMGJGjd0C41sEY7m+bF/Sgi3gJCNLAY1lazZBTIzsLBK7AXcf63zV40M6MTSu5Tb16
 kn4C/9ihXlIH+VC4sFp6PcnyMJTIfoFoMJ5Th+RalfV0A/K22S5ljLtaubi6fA1ylRWl
 avflKki+QVqDgPBUHLpnGtSDgmx8/73ORKfUPclZfLqwzXzpPy48Me/HizfKctHo0mmc
 omiEv2mLY9K06iY7H48VDbb3sx8Rc4WDwIlR3KbMWm4H8aQGdU2IhRxGgiNpq4CrPMjj
 l1PPa48/GjUo557w5xvYBNYXOySUcExGmD2DZf8gMtBPWioznN3fLadAmxpdJdc1JhbS
 5Vfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=6yx57wSUKGZgryP70dWBy4XkYvTG7lQM4QUWYOSDVec=;
 b=CyQP4eJdlqwpoNUNvPVk6v4cv9blVePHYscMrtf0WvD+ARWtqNbhH6C7cpl76qxqIU
 XVvvLPxuFcGVK0APvL4uuDZxWFSTKJdP0YSnJMjFEddyqHxYLWzv5dMTd8hd3obkLsdX
 RvHY6dghxuHb4Zp5Mjb29+Awy66hUHab1Ma7I1+J9FhT9QfvvaMjiPeIfHAMJ84CYJDR
 b1Vb4peYfBNZcRgGvWsuRkJ24IMPrGcAVxg4J0RnB027KdG49cSTbXxJZOiJISnIB8kf
 fSjYGhFWdWEpTAH3o5mv8+qtSsc/cH+jye6AaHNygmHUz8hVsWsub35kmn8aYQOLyZGL
 WxAg==
X-Gm-Message-State: AOAM531H+UNBDDYb5qN/12PlebTzzTES+/BdEgeyNxHS2qCr+v8WTr/7
 51IUzu2xlytZ1MWF34MYkgy1nw==
X-Google-Smtp-Source: ABdhPJyZqAOU3IYaYmniEqYXpRz+U5k8VA0fyepWA9yNBJmSt3GTtvLETJH0Qp48lFBJg6UUAFo/dg==
X-Received: by 2002:a05:6214:caa:: with SMTP id
 s10mr3924679qvs.101.1644470578458; 
 Wed, 09 Feb 2022 21:22:58 -0800 (PST)
Received: from localhost.localdomain (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id s6sm10377501qtw.18.2022.02.09.21.22.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Feb 2022 21:22:57 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 1/2] luks, luks2: Force header.uuid to be NULL terminated
Date: Wed,  9 Feb 2022 23:22:13 -0600
Message-Id: <1a9d39684a919f8d3284825b08d868eaf2feb98a.1644470167.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1644470167.git.development@efficientek.com>
References: <cover.1644470167.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f36
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f36;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf36.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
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
X-List-Received-Date: Thu, 10 Feb 2022 05:23:06 -0000

According to the LUKS specification the uuid header field is of data type
"char[]", which is defined as "a string stored as null terminated sequence
of 8-bit characters". So enforce this by adding a null byte as the last byte
of the uuid. The LUKS2 specification defers to the LUKS1 specification in
this regard.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/luks.c  | 3 +++
 grub-core/disk/luks2.c | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/grub-core/disk/luks.c b/grub-core/disk/luks.c
index f0feb3844..d74f004b6 100644
--- a/grub-core/disk/luks.c
+++ b/grub-core/disk/luks.c
@@ -87,6 +87,9 @@ configure_ciphers (grub_disk_t disk, grub_cryptomount_args_t cargs)
       return NULL;
     }
 
+  /* According to the spec the uuid field is NULL terminated, so enforce it. */
+  header.uuid[sizeof(header.uuid)-1] = '\0';
+
   /* Look for LUKS magic sequence.  */
   if (grub_memcmp (header.magic, LUKS_MAGIC, sizeof (header.magic))
       || grub_be_to_cpu16 (header.version) != 1)
diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
index ccfacb63a..2c13246f2 100644
--- a/grub-core/disk/luks2.c
+++ b/grub-core/disk/luks2.c
@@ -342,6 +342,9 @@ luks2_read_header (grub_disk_t disk, grub_luks2_header_t *outhdr)
       header = &secondary;
   grub_memcpy (outhdr, header, sizeof (*header));
 
+  /* According to the spec the uuid field is NULL terminated, so enforce it. */
+  header->uuid[sizeof(header->uuid)-1] = '\0';
+
   return GRUB_ERR_NONE;
 }
 
-- 
2.27.0


