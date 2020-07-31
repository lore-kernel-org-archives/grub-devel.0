Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k1W74-0008Ec-4m
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2020 10:34:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54444)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1W71-00089y-Vj
 for grub-devel@gnu.org; Fri, 31 Jul 2020 10:34:19 -0400
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429]:39734)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1W70-0007b0-Fk
 for grub-devel@gnu.org; Fri, 31 Jul 2020 10:34:19 -0400
Received: by mail-pf1-x429.google.com with SMTP id z188so6742596pfc.6
 for <grub-devel@gnu.org>; Fri, 31 Jul 2020 07:34:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=uxLjuNrLxs2FrbkB/3G6xIIyTSzpDvtajBjqTXG0+No=;
 b=p2S5Twy7eAz9BMxJBUR9T6g5e2l+6l1nC8AVLftCzp/Qb9OwVQ26BSo/71DjrYP1ik
 u9rbZYrmIUexh9nT2xRkP8kBxgvbb5sdF1zkGNaGlIGywj//dpfaxqVoLlwNGldeM7uI
 woyOvW/n09jeBrcPt5XZLaSUXXeZ4alfedrktINHcaoGd3y7XQSlvhVvh8mqwRqXKUWC
 rsxlPP7pPF612Ih+MAAT8iXStBv29cMugLBFbwlSxLkQeTb9Xcjb1VOto2aJR9QKDusP
 P5VP8aQ2KP2RXcQZ/1BWau3aJfsI5DTo+XBLkGzVRx4q72fK/vGhPXwmn9yz+Akk+ZgH
 1vug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=uxLjuNrLxs2FrbkB/3G6xIIyTSzpDvtajBjqTXG0+No=;
 b=HVKlarSpgwQY2aX4SoRYGQMj+mIwhYyxOfN7l8nK6Vimtjnfueh5jaPbFpjyHHUxZm
 5jCWzIzNdkU2Xg+dfAMI+yOFhUabGyxdDEgRY1W7uNyD9IgqBWUkNCHi3crTmqymWY5s
 rru+ce7Hjwc0Uz0qYMhX9Vge1nhYrcyRkTj3HY56RT7hgNBZY03LUt9O3R+iyC9zgdCV
 wKN299j9sxIU2yAHSzzMo8FUEn7xnOyrfyZLBSeWtWUWXVH02b4BUWMspbxMaQsMfV0J
 MqipRfYJeP0tEGC40adNKK/0qp/Jy8mIg5lY0tFBvoKv1dG6fgxxfCGqspcNkyNtW9Sg
 726w==
X-Gm-Message-State: AOAM533fII7DCsUh3cumeZYnNbF7Q01yMZvq8vtPS7CdHSSYMnj7fck+
 LJMYkKVdEIz0dAXr4TRmzLDo01a12Lw=
X-Google-Smtp-Source: ABdhPJyw61CQSXnCVuBivP1m69syu2Zj03ZlaHH+s7EnWLOiNRYRQDGooNp7Qao/4dgwf/zniDB7zQ==
X-Received: by 2002:a63:1b42:: with SMTP id b2mr3748721pgm.397.1596206056937; 
 Fri, 31 Jul 2020 07:34:16 -0700 (PDT)
Received: from localhost.localdomain ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id x136sm9856240pfc.28.2020.07.31.07.34.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 31 Jul 2020 07:34:16 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] crypto: Remove GPG_ERROR_CFLAGS from gpg_err_code_t enum.
Date: Fri, 31 Jul 2020 09:33:23 -0500
Message-Id: <20200731143323.1650165-6-development@efficientek.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20200731143323.1650165-1-development@efficientek.com>
References: <20200731143323.1650165-1-development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=development@efficientek.com; helo=mail-pf1-x429.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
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
X-List-Received-Date: Fri, 31 Jul 2020 14:34:20 -0000

This was probably added by accident when originally creating the file.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 include/grub/crypto.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/include/grub/crypto.h b/include/grub/crypto.h
index a24e89dd9..21cd1f75a 100644
--- a/include/grub/crypto.h
+++ b/include/grub/crypto.h
@@ -56,7 +56,6 @@ typedef enum
     GPG_ERR_NOT_FOUND,
     GPG_ERR_NOT_IMPLEMENTED,
     GPG_ERR_NOT_SUPPORTED,
-    GPG_ERROR_CFLAGS,
     GPG_ERR_PUBKEY_ALGO,
     GPG_ERR_SELFTEST_FAILED,
     GPG_ERR_TOO_SHORT,
-- 
2.25.1


