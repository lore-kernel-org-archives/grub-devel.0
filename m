Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1noz0T-0005VZ-1B
	for mharc-grub-devel@gnu.org; Wed, 11 May 2022 22:56:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36218)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1noz0S-0005Tb-8q
 for grub-devel@gnu.org; Wed, 11 May 2022 22:56:48 -0400
Received: from mail-vs1-xe33.google.com ([2607:f8b0:4864:20::e33]:44648)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1noz0Q-0008Fo-LG
 for grub-devel@gnu.org; Wed, 11 May 2022 22:56:47 -0400
Received: by mail-vs1-xe33.google.com with SMTP id x8so3834875vsg.11
 for <grub-devel@gnu.org>; Wed, 11 May 2022 19:56:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=n/dpj1za9lRtwemcnd/Ph/LcQJIFe9c0+oMhdIHF6Bk=;
 b=rvoHHucBdinzPS0nh90d68VSgqDxq8NMy1k0/5jxZWKRfKa0IIHeXs9cVqHyw3jYrg
 dz+IFHQZW1PiYh6Je/b+LAVsrZmbZg+Ae5/y5TZ2XydH60mJfPAIo/gbgVXlMz4NKBWH
 s/Mo2VjUaJock/b2NentiU3qIVEHr+J6Kn2ZDokhjK7FKRCTZ9MFRUuBoou9j9WRAlJk
 vrJS94XKH9sP14Dq0jAzP7qfECxQCuIPxHPqYLERqPaZ7dV00nzsitjA/FVlH62HxIHp
 SFAGD4KnH8jnO+oJxd3VGgESqbCpQT0413N4fuq0xhKXFlm7UE5VnOVC4gsckOeontQl
 loqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=n/dpj1za9lRtwemcnd/Ph/LcQJIFe9c0+oMhdIHF6Bk=;
 b=GhLNDXwOGyyhNS+DzmVJErlVG6iKlz8PJdtB19TQuEf19uUIs749+wwvSHZ9h01Rbb
 2TT06unUIvy4KqThjuNsaGFn72edHE6zCiy2Eakkzv/6xXfCxHRLfZ8PammkqCToLY/G
 oiUrIdr2MOHDx1guqIJw6PImeDGlyD8XVzolpYE7Lq5Im0ySVi4zH/WODR8DhWZRmky8
 UF3MYRfj+tl5u2oF/4dDROxXT0yrTOx8hMvwrDrSePQf23H4eNzvaZCM250qtU+rSC2r
 f5MdPAUaFl/F08VW20L0NsWJCNwKuFTuhv5IewaLfyFp6giqZLsrWVzgDfFucjPGPjrl
 Hu+A==
X-Gm-Message-State: AOAM531frQ7NYimeDt9VrUBOxLgkfn5l2G/J857XB6D1ryS3Kvr1012f
 E17+NjCLt+LH/eksLgCZpufqljRnktq/sBL0
X-Google-Smtp-Source: ABdhPJxM9qI+wbhZZeeudJt4WAdG9KKjf17NhV4XhYEN/lhyqUOoix4XrSe/1FlAsEf2dF+8NFjfVA==
X-Received: by 2002:a05:6102:eca:b0:331:4882:870c with SMTP id
 m10-20020a0561020eca00b003314882870cmr11574601vst.45.1652324205452; 
 Wed, 11 May 2022 19:56:45 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 m7-20020a05612210e700b0034e6f1fd05esm490769vko.40.2022.05.11.19.56.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 May 2022 19:56:44 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/7] docs: Fix spelling typo and remove unnecessary spaces
Date: Wed, 11 May 2022 21:56:18 -0500
Message-Id: <5573619b695d1b1a6175c5304347e464fdef0f6e.1652323528.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1652323528.git.development@efficientek.com>
References: <cover.1652323528.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e33;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe33.google.com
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
X-List-Received-Date: Thu, 12 May 2022 02:56:48 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 docs/grub-dev.texi | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi
index 617e155a0..47a8e3826 100644
--- a/docs/grub-dev.texi
+++ b/docs/grub-dev.texi
@@ -967,13 +967,13 @@ If it works next stage is to have heap, console and timer.
 
 To have the heap working you need to determine which regions are suitable for
 heap usage, allocate them from firmware and map (if applicable). Then call
-grub_mm_init_region (vois *start, grub_size_t s) for every of this region.
+grub_mm_init_region (void *start, grub_size_t s) for every of this region.
 As a shortcut for early port you can allocate right after _end or have
 a big static array for heap. If you do you'll probably need to come back to
 this later. As for output console you should distinguish between an array of
 text, terminfo or graphics-based console. Many of real-world examples don't
 fit perfectly into any of these categories but one of the models is easier
-to be used as base. In second and third case you should add your platform to 
+to be used as base. In second and third case you should add your platform to
 terminfokernel respectively videoinkernel group. A good example of array of
 text is i386-pc (kern/i386/pc/init.c and term/i386/pc/console.c).
 Of terminfo is ieee1275 (kern/ieee1275/init.c and term/ieee1275/console.c).
@@ -1930,7 +1930,7 @@ use in GRUB at this time:
 @item BDF 
 Inefficient storage; uses ASCII to describe properties and 
 hexadecimal numbers in ASCII for the bitmap rows.
-@item PCF  
+@item PCF
 Many format variations such as byte order and bitmap padding (rows
 padded to byte, word, etc.) would result in more complex code to
 handle the font format.
@@ -2051,8 +2051,8 @@ bit in the byte.  For the sake of compact storage, rows are not padded
 to byte boundaries (i.e., a single byte may contain bits belonging to
 multiple rows).  The last byte of the bitmap @strong{is} padded with zero
 bits in the bits positions to the right of the last used bit if the
-bitmap data does not fill the last byte.  
-         
+bitmap data does not fill the last byte.
+
 The length of the @strong{bitmap data} field is (@var{width} * @var{height} + 7) / 8
 using integer arithmetic, which is equivalent to ceil(@var{width} *
 @var{height} / 8) using real number arithmetic.
-- 
2.34.1


