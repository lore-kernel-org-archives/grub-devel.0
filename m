Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nYimx-0006AK-RX
	for mharc-grub-devel@gnu.org; Mon, 28 Mar 2022 02:23:39 -0400
Received: from eggs.gnu.org ([209.51.188.92]:50386)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nYimt-00062z-CG
 for grub-devel@gnu.org; Mon, 28 Mar 2022 02:23:35 -0400
Received: from [2607:f8b0:4864:20::102a] (port=53034
 helo=mail-pj1-x102a.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nYimq-0005In-Gw
 for grub-devel@gnu.org; Mon, 28 Mar 2022 02:23:34 -0400
Received: by mail-pj1-x102a.google.com with SMTP id v4so13073913pjh.2
 for <grub-devel@gnu.org>; Sun, 27 Mar 2022 23:23:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=BhmNrn1E/7sIzEDPc1jcjbNcvdGiWD45DbUqYsgKw5k=;
 b=n0LCdYlrBNPpusngyafA595RBgfcAMz0rLQlCbGswE1sZuzpVjxSUi6hXbq1wox6xj
 Y+Jnx/7WeZ1bHl6GDNrlIFWAT8KQJdLn1iM1RpCAiv/SgfSXpV9WMrA1u2kdrDCMtqTb
 ez5xBMBtDHiWqG/OSUu+2oPOjaBC23JKITY7o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=BhmNrn1E/7sIzEDPc1jcjbNcvdGiWD45DbUqYsgKw5k=;
 b=hiqoA+lBRwTXhHnDzOZl3UEdyI7zQu/7p5xw5JpU8OCgciFMCRDvzzOJyVL3f02V1v
 +qpAfXDdzrSv6a+0SO3DkU0oouq4CYeb91S/QGt8/Ee11hDeujrV7y/ENBEH6jz7N441
 IlMv3ULy3FxRtwgGDReMtz27bFx5eBaSo2ur0SWYJJbDwkPzlXWGVcrvW4Xrck5uQlKt
 gQPoQ8mM2GP1OAgXXyEdHFRBqBBTM5gkOVIRXPZtHCarEVd341bTJENwgI5NKScvgK2I
 +BmKGaq5oU6l6+lptauvLgIly2QaE2KUgq4BMtq3vRmy9iU3plbtxh37S9jBaZKZKtMU
 Td4g==
X-Gm-Message-State: AOAM532ELjdIZBKR8qf2p8rs8jgG+hAEDI1OwYbANc00tdFyWYFuUrPl
 QrGCaH+3+IHVbEhMNC5RKNDpHE8ViZyZlw==
X-Google-Smtp-Source: ABdhPJwwcdj4ixS1ihwh9cAKfY+n+TlS0UKLDwTat/7lgguoDHRufpivPgbxwXfYM7pFQ0riQTN7Cg==
X-Received: by 2002:a17:903:2d0:b0:14d:8a8d:cb1 with SMTP id
 s16-20020a17090302d000b0014d8a8d0cb1mr24546337plk.50.1648448611007; 
 Sun, 27 Mar 2022 23:23:31 -0700 (PDT)
Received: from localhost ([2001:4479:e000:e400:743e:bc3e:ec72:bf20])
 by smtp.gmail.com with ESMTPSA id
 x29-20020aa79a5d000000b004f0ef1822d3sm14405072pfj.128.2022.03.27.23.23.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Mar 2022 23:23:30 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: leif@nuviainc.com, stefanb@linux.ibm.com, ps@pks.im, dkiper@net-space.pl,
 Daniel Axtens <dja@axtens.net>
Subject: [PATCH v2 12/15] ieee1275: drop len -= 1 quirk in heap_init
Date: Mon, 28 Mar 2022 17:22:37 +1100
Message-Id: <20220328062240.878781-13-dja@axtens.net>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20220328062240.878781-1-dja@axtens.net>
References: <20220328062240.878781-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::102a
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::102a;
 envelope-from=dja@axtens.net; helo=mail-pj1-x102a.google.com
X-Spam_score_int: -6
X-Spam_score: -0.7
X-Spam_bar: /
X-Spam_report: (-0.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-List-Received-Date: Mon, 28 Mar 2022 06:23:35 -0000

This was apparently 'required by some firmware': commit dc9468500919
("2007-02-12  Hollis Blanchard  <hollis@penguinppc.org>").

It's not clear what firmware that was, and what platform from 14 years ago
which exhibited the bug then is still both in use and buggy now.

It doesn't cause issues on qemu (mac99 or pseries) or under PFW for Power8.

I don't have access to old Mac hardware, but if anyone feels especially
strongly we can put it under some feature flag. I really want to disable
it under pseries because it will mess with region merging.

Signed-off-by: Daniel Axtens <dja@axtens.net>
---
 grub-core/kern/ieee1275/init.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/grub-core/kern/ieee1275/init.c b/grub-core/kern/ieee1275/init.c
index d44efd99cfca..eeb11dd40ded 100644
--- a/grub-core/kern/ieee1275/init.c
+++ b/grub-core/kern/ieee1275/init.c
@@ -166,7 +166,6 @@ heap_init (grub_uint64_t addr, grub_uint64_t len, grub_memory_type_t type,
 	  addr = 0x180000;
 	}
     }
-  len -= 1; /* Required for some firmware.  */
 
   /* Never exceed HEAP_MAX_SIZE  */
   if (*total + len > HEAP_MAX_SIZE)
-- 
2.32.0


