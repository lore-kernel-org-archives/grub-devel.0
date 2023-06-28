Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qEPlQ-0003J3-3H
	for mharc-grub-devel@gnu.org; Wed, 28 Jun 2023 03:38:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qEPlO-0003Ia-Ku
 for grub-devel@gnu.org; Wed, 28 Jun 2023 03:38:54 -0400
Received: from mail-vk1-xa34.google.com ([2607:f8b0:4864:20::a34])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qEPlN-0002Nr-5b
 for grub-devel@gnu.org; Wed, 28 Jun 2023 03:38:54 -0400
Received: by mail-vk1-xa34.google.com with SMTP id
 71dfb90a1353d-47184397ab4so518335e0c.1
 for <grub-devel@gnu.org>; Wed, 28 Jun 2023 00:38:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1687937931;
 x=1690529931; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=rOq22fRmsQvh15Ktgo62KD8R3EtFIFXGYWnt76OVJk0=;
 b=qaQXOvT/mEI1UNLoI6EOAZLnsvhj/nv/qYn9GyexHwbPb92fqT++lTJ4SH8tIaWVoH
 +5arE/+tU54r1ZtyFlVbJHAdIobv273zbt+Eq8tSI3VUfdwwhnNdroTzkYnSZ/s+RvpE
 RvSaRCG9638oinqT27iiIOLLc+X5ol484hyTS57NsAnbBwigR7S0rx1US00MbBUtUBc3
 AI34T2BXrGwcLtULgJh7k/VhmFZzmBqjlCr6476hXquQiLvgCIBkLUeAian3ibKb4wdE
 8RZ+3PoNQtQFIYGHqZVncC5MiSeIz3Jog4uKHOOLgIkApliYvLedCLtDgAB9WihJvDMr
 gnxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687937931; x=1690529931;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=rOq22fRmsQvh15Ktgo62KD8R3EtFIFXGYWnt76OVJk0=;
 b=GwmoAXYDV99sVcqPL5kdty7NVjbhsbsWm3JMoqbiRDD6ejpJbfIIy4PaBRqKkodMJJ
 IJzBbRO6JOsNDgjyw0tcIic5roSm2ku5uvTqK8PEqBL+G0Duj9C+d9Eirsi94MTMJ5eL
 CIiYr7x8iQBpO2AeSGl7tOf31GuxRvjzlU9Irm9gW1SPqE3uyS7CDdFQ4yLOPHzTWTAD
 o/zuJ96bNC4XBOmo4drqNe9/GvtA9H6VOHmhla3qfHu94w7deZi9sprobON4//BF0NhM
 6gJtvihSj9dqKNK73WA9si6L3z5A3d1g4mp9VgqF7GxxMTQTMoMlryvpvdg4HR6qXybv
 3Nug==
X-Gm-Message-State: AC+VfDzFnStLaEW7cAdXXlx12c33zyiTpGXCQykgkpj5X2eOI+KNv1Zr
 5zc8M0M4TLw8PFaOwf1fF9NVh3msB92wFKKQh9GXlw==
X-Google-Smtp-Source: ACHHUZ4wuLR/Yw3zzSAqv340GS/1nkQZOnkXDAwQXQ1vz5MSrxyD09tZROr2n2vbQhexym2yrnArFw==
X-Received: by 2002:ac5:cfe6:0:b0:458:8ee3:cad9 with SMTP id
 m38-20020ac5cfe6000000b004588ee3cad9mr177498vkf.8.1687937931765; 
 Wed, 28 Jun 2023 00:38:51 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 t126-20020a1f7884000000b00456bc456eaasm1860329vkc.8.2023.06.28.00.38.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 28 Jun 2023 00:38:50 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Gary Lin <glin@suse.com>,
	Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/3] include/grub/types.h: Add PRI*GRUB_OFFSET and
 PRI*GRUB_DISK_ADDR
Date: Wed, 28 Jun 2023 02:38:23 -0500
Message-Id: <c761613275d5867337a259144730bb1f28fa4af5.1687937299.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1687937299.git.development@efficientek.com>
References: <cover.1687937299.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::a34;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa34.google.com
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
X-List-Received-Date: Wed, 28 Jun 2023 07:38:54 -0000

These are currently always the same as PRI*GRUB_UINT64_T, but they may
not be in the future.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 include/grub/types.h | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/include/grub/types.h b/include/grub/types.h
index 9f43a5580935..0d96006fe2a2 100644
--- a/include/grub/types.h
+++ b/include/grub/types.h
@@ -182,10 +182,13 @@ typedef grub_uint64_t grub_properly_aligned_t;
 #define GRUB_PROPERLY_ALIGNED_ARRAY(name, size) grub_properly_aligned_t name[((size) + sizeof (grub_properly_aligned_t) - 1) / sizeof (grub_properly_aligned_t)]
 
 /* The type for representing a file offset.  */
-typedef grub_uint64_t	grub_off_t;
+typedef grub_uint64_t		grub_off_t;
+#define PRIxGRUB_OFFSET		PRIxGRUB_UINT64_T
+#define PRIuGRUB_OFFSET		PRIuGRUB_UINT64_T
 
 /* The type for representing a disk block address.  */
-typedef grub_uint64_t	grub_disk_addr_t;
+typedef grub_uint64_t		grub_disk_addr_t;
+#define PRIxGRUB_DISK_ADDR	PRIxGRUB_UINT64_T
 
 /* Byte-orders.  */
 static inline grub_uint16_t grub_swap_bytes16(grub_uint16_t _x)
-- 
2.34.1


