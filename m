Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lCvpP-0006Q5-9W
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2021 21:47:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35712)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCvpK-0006Ln-Ov
 for grub-devel@gnu.org; Thu, 18 Feb 2021 21:47:30 -0500
Received: from mail-qk1-x72f.google.com ([2607:f8b0:4864:20::72f]:46994)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCvpG-00008F-Uk
 for grub-devel@gnu.org; Thu, 18 Feb 2021 21:47:30 -0500
Received: by mail-qk1-x72f.google.com with SMTP id w19so4280626qki.13
 for <grub-devel@gnu.org>; Thu, 18 Feb 2021 18:47:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=rsmP2NJb7BRyyIeH4e7fFh6+fSiXmMvATtL26kkMzms=;
 b=VdAR15t7VkFSHTHVEHqHOTb7iCjVy4XOqbGXegMKNIzxn0wWvtqAgVykSDGE1xM83G
 hcpfD7XtTngdcir5X0m/SXDWhYm8bUxLRqKlL5YSEEtK3qCkaGhZ1Ay96BxB0yno9esj
 64shgXh+zIneTYlwedEkp3EkjzrwtIjYd3jWe9fX6L2xNhzljaq+kCWsd6XNNbq6G2eq
 V0EHePiVVUTWOBUDKyGrG8W1aUa9DxNbXc8eJ46LbOuWWo/JEY4++ueVXHRh/Xl7lxIb
 X/3rq8RgPy0zMC7yT017O46kKT9Ep5Fq+iMiW9nT13Hf8Em7OTVwaD0kxlBNthbBxSCx
 cKEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=rsmP2NJb7BRyyIeH4e7fFh6+fSiXmMvATtL26kkMzms=;
 b=h9c5SRDnaNrNwXMbkQ6Ed8u5//AhPM9BNBMxxpQ3P8PbKpCyoWuLD16sdDhJU62gBY
 E7n3pHTfQ+6XD2fwe9SH8DO/ZawlJd5MDkQvvD1XCtKMO/4eNapvr+R9HSl+iOTrHPHz
 mxoCTetsNfb9s/Bbzs56cWBO0TkZiPPIDkYgYRhLkGMUzmEd81joxAquTuhIb9/OuEu+
 uKZKsnsvlbh4P3p34AKL1EV4RP/GBckSRvMom2c3JYHp8LY7ZQS+d6o0U0r8Qi0o60uw
 MDBQMgHtBYlxcuw/d2f3njwejzyAS11JEPBuoTdC3uExMeeDONUFlbaC3y1D3B+wnpyV
 3uRg==
X-Gm-Message-State: AOAM5328fXvJhGzxAdmabO8psU5iW8FoDLPT9DWshdAoWd2y4cN0t3uu
 sthESqNjjEXX+qrOaxDEfg+zUg5RHusyJw==
X-Google-Smtp-Source: ABdhPJyeSQtT8N1lvv+En30WmA7muD4IRKBaRB4GdU/GZt7ahuRaDFQdt64dzunEuMJ9iSXHI3mPtQ==
X-Received: by 2002:a37:454:: with SMTP id 81mr7797410qke.383.1613702845708;
 Thu, 18 Feb 2021 18:47:25 -0800 (PST)
Received: from localhost.localdomain
 ([2605:a601:aac5:3700:c323:c101:d96b:34f1])
 by smtp.gmail.com with ESMTPSA id y2sm5341515qkj.56.2021.02.18.18.47.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 18 Feb 2021 18:47:25 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 07/13] efi: Format string error in grub_error
Date: Thu, 18 Feb 2021 20:47:08 -0600
Message-Id: <8289ff5805f1c97e7979b4b43279dc8f696f972e.1613700218.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1613700218.git.development@efficientek.com>
References: <cover.1613700218.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::72f;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 19 Feb 2021 02:47:31 -0000

The second format string argument, GRUB_EFI_MAX_USABLE_ADDRESS, is a macro
to a number literal. However depending on what the target architecture, the
type can be 32 or 64 bits. Cast to a 64-bit integer.  Also, change the
format string literals %llx to use PRIxGRUB_UINT64_T.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/kern/efi/mm.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index 457772d57..9d3d279fd 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -127,8 +127,9 @@ grub_efi_allocate_pages_real (grub_efi_physical_address_t address,
   if (address > GRUB_EFI_MAX_USABLE_ADDRESS)
     {
       grub_error (GRUB_ERR_BAD_ARGUMENT,
-		  N_("invalid memory address (0x%llx > 0x%llx)"),
-		  address, GRUB_EFI_MAX_USABLE_ADDRESS);
+		  N_("invalid memory address (0x%"PRIxGRUB_UINT64_T
+                     " > 0x%"PRIxGRUB_UINT64_T")"),
+		  address, (grub_efi_uint64_t) GRUB_EFI_MAX_USABLE_ADDRESS);
       return NULL;
     }
 
-- 
2.27.0


