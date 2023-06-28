Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qES8N-0003Je-IE
	for mharc-grub-devel@gnu.org; Wed, 28 Jun 2023 06:10:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qES8L-0003JA-Us
 for grub-devel@gnu.org; Wed, 28 Jun 2023 06:10:45 -0400
Received: from mail-vs1-xe2e.google.com ([2607:f8b0:4864:20::e2e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qES8K-0008BO-Ex
 for grub-devel@gnu.org; Wed, 28 Jun 2023 06:10:45 -0400
Received: by mail-vs1-xe2e.google.com with SMTP id
 ada2fe7eead31-44363f4f128so596007137.1
 for <grub-devel@gnu.org>; Wed, 28 Jun 2023 03:10:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1687947043;
 x=1690539043; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=XCdRYMk0l+g1n14A2GwQOdn1/Q9/jGmth/XSjvpQo8M=;
 b=3B6fFDqD+eD/1biRkG2tet+d6lQ+ZyPA+WsknSENISLANjZSxDEQtQCp421ZaXxiBB
 7IOU9p3/9o9rjjZSbDDjjUSq7CIixYyptzS+YEByPT9MDv2aqu8K1ovg75H8X3VYHUwD
 ErUcfWmia8WkshV0Z+XCMJdZeBxVsfnKtg421V8J9vZBZwxkzv3kvjcFMutkkOZziVsl
 eKTWmp9n4b6LQ0bIUh5+zTZdKqYUAIAb96+zDElJ7DEpX8iYMBL+WvtEA5k9MGqQ/NCW
 vWyC/EZwpo+8jf1iAs/BeTLf2VdzhUABqeSHDX51g1nrRttkm2e0hijV2tO814uDxTvS
 8NEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687947043; x=1690539043;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=XCdRYMk0l+g1n14A2GwQOdn1/Q9/jGmth/XSjvpQo8M=;
 b=iRUWqdEB3Nva1/E4GCtdAxm9qTEvf1m3TNMnTy3cwOb43z6/kQQLD1KnBXRW1gxu93
 WwlU5flxt2iyU9wF5Fip35y4vj6Q/gqS25oOy+zlaRNRgURgn4UOqsmf7IXCFeGIFtsC
 Tbi+s7u86saB+NnbxBh2b2/FXfM8Tj9NvkRhFXs1z8cfkAJw3ys6zjucgG4eHUKyBGPU
 3nNmMuTYkRtwb5wqoFjjL5wGwFr5J/5xqDwNISQytgzYWtCVVH75IrsFUtVo2avQiuMA
 Cw0+u5GgU6c5C5Iysg4P5o3xA/zI7k6VOqok6uFWL7upK+E3xPPvJuB4MAqTutgGsTGS
 ZLoQ==
X-Gm-Message-State: AC+VfDwxsKTXl1a8rAdCcA4JjCgAWd+XMWxKS2G+roUBgcvFRxLq32bf
 ORo/CgfkvNtUIX9stlaB/QRNQmQOleFPTmBVpzr5DA==
X-Google-Smtp-Source: ACHHUZ6Ya8kQBPhWW/jAg6S0pripKleW0vDomSUTj68hSO1uBQKzCju2GzgeSKrnYkCjESyQufJ1SQ==
X-Received: by 2002:a67:e0c4:0:b0:443:7f9d:c68c with SMTP id
 m4-20020a67e0c4000000b004437f9dc68cmr215686vsl.12.1687947042890; 
 Wed, 28 Jun 2023 03:10:42 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 g4-20020ab016c4000000b0078cc4e0d7e3sm1833211uaf.27.2023.06.28.03.10.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 28 Jun 2023 03:10:40 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Oskari Pirhonen <xxc3ncoredxx@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 3/4] docs: Minor corrections
Date: Wed, 28 Jun 2023 05:10:09 -0500
Message-Id: <288bcbda0d0b452733fe6a2196564987420e1b1a.1687946750.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1687946750.git.development@efficientek.com>
References: <cover.1687946750.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2e;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe2e.google.com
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
X-List-Received-Date: Wed, 28 Jun 2023 10:10:46 -0000

When referring to initrd16 the link for initrd16 should be used, not a link
for initrd. Also, correct the spelling of additionally and add a comma after
it to correct its grammatical usage.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 docs/grub.texi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 5741b47989a1..b39b72230c6f 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -1012,11 +1012,11 @@ is discovered. This is achieved by GRUB loading a specially made
 small image and passing it as ramdisk to the kernel. This is achieved
 by commands @command{kfreebsd_module}, @command{knetbsd_module_elf},
 @command{kopenbsd_ramdisk}, @command{initrd} (@pxref{initrd}),
-@command{initrd16} (@pxref{initrd}), @command{multiboot_module},
+@command{initrd16} (@pxref{initrd16}), @command{multiboot_module},
 @command{multiboot2_module} or @command{xnu_ramdisk}
 depending on the loader. Note that for knetbsd the image must be put
 inside miniroot.kmod and the whole miniroot.kmod has to be loaded. In
-kopenbsd payload this is disabled by default. Aditionally behaviour of
+kopenbsd payload this is disabled by default. Additionally, behaviour of
 initial ramdisk depends on command line options. Several distributors provide
 the image for this purpose or it's integrated in their standard ramdisk and
 activated by special option. Consult your kernel and distribution manual for
-- 
2.34.1


