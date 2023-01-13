Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pGEwR-0000fH-Io
	for mharc-grub-devel@gnu.org; Fri, 13 Jan 2023 02:57:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1pGEwF-0000cS-1q
 for grub-devel@gnu.org; Fri, 13 Jan 2023 02:57:25 -0500
Received: from mail-qt1-x835.google.com ([2607:f8b0:4864:20::835])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1pGEwB-0003uS-Ue
 for grub-devel@gnu.org; Fri, 13 Jan 2023 02:57:22 -0500
Received: by mail-qt1-x835.google.com with SMTP id a25so11350125qto.10
 for <grub-devel@gnu.org>; Thu, 12 Jan 2023 23:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=wmjNl8y3zcUkQiOc2etO9jRuIwEkecoeH5bjvthXVpg=;
 b=RwsfUFYCKFw0vIyKk7rvQU8P+8pOX8es0ELhi95Yo+VumXh7DnDpdLrtQfsM6T4EeH
 ZZ/viNuEnikDEeHbxP+uqE6dsuqSBu/OyRSS7AICwdzZtFd17ASIekVaYQea10zn9J5c
 6fXrr5q6ZAxQSZmWWdpOKTMcJpjc9IHuJw8yP9e4/xeeIJ8I+naU2JyFZuNXO0X4jm8c
 jC7lg5I0lxSaWHaAyGXkBDhyX0LNVA8nI+S2npYi2Wr4dZ+oQ8zwU5/TozXn4GDUVojf
 z3I3Bq6/GPedhE56PGGcm9CzUV39cea3zpFfIfVQwxJI6Cl2KHJLFQUstHIQnUx7bu1V
 XQBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=wmjNl8y3zcUkQiOc2etO9jRuIwEkecoeH5bjvthXVpg=;
 b=tu8CQqqepX96Lo6e4K5dmFcXwEIsfQs0IQU1o9i/I+RTLlpcSq9mL5FsNrGhfUKBku
 nMALWF20vLOXsVTWmjRL37QmyoHl4bnzfh9YdToDOBZ5woxeHYZFk0GTH1EmFuI+AnCd
 VKtpJCcDL0s16SypdAyqe9yat0+Bd1FryCeykL6h7wNoVhagWvKa73YrZyZ6mqKAbLlv
 plO30K4ARndHMAhr5q60GANCqpsZdWeOVzvqbVHsilKl5xm7cQjqagNC9dHxrJvTIcA/
 6wK6hjl1kdLQ1wtmxSokLZhmOHYUDyJYQH3Fc3fDRq9xHPTefpqO7ciYf5uXAPvHgV2Y
 qGyQ==
X-Gm-Message-State: AFqh2kpnH2XkQvikym1yy1r/0inbbutv1SNqcEF5di9SbjwMSuOG3zrs
 s31O3oMGII8qftABX6OkxL+N+pBXRfU=
X-Google-Smtp-Source: AMrXdXt/cocAGWFlnqFIf0o0fC0Fstgv7SEwPPWMLaLMt8lrGDrQ+3xrh2rf4I0nlBUCt2ZQwyS7vw==
X-Received: by 2002:ac8:538b:0:b0:3ae:ac9f:de7 with SMTP id
 x11-20020ac8538b000000b003aeac9f0de7mr20986692qtp.47.1673596635119; 
 Thu, 12 Jan 2023 23:57:15 -0800 (PST)
Received: from localhost.localdomain ([2602:ae:1367:5100:a11d:19b2:36f5:1b80])
 by smtp.googlemail.com with ESMTPSA id
 m8-20020a05620a290800b006fb8239db65sm12394852qkp.43.2023.01.12.23.57.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 12 Jan 2023 23:57:14 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>
Subject: [PATCH 1/1] gentpl.py: Remove .interp section from .img files.
Date: Fri, 13 Jan 2023 02:56:35 -0500
Message-Id: <afc217e8ce907a8a97bd407175d2ff782e8c5714.1673596114.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.39.0
In-Reply-To: <cover.1673596114.git.nvinson234@gmail.com>
References: <cover.1673596114.git.nvinson234@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::835;
 envelope-from=nvinson234@gmail.com; helo=mail-qt1-x835.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 13 Jan 2023 07:57:31 -0000

Whn building .img files, a .interp section from the .image files will
sometimes be copied into the .img file. This additional section pushes
the .img file beyond the 512-byte limit and causes grub-install to fail
to run for i386-pc platforms.

Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
---
 gentpl.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/gentpl.py b/gentpl.py
index 9f51e4fb6..88abe5b0a 100644
--- a/gentpl.py
+++ b/gentpl.py
@@ -766,7 +766,7 @@ def image(defn, platform):
 if test x$(TARGET_APPLE_LINKER) = x1; then \
   $(MACHO2IMG) $< $@; \
 else \
-  $(TARGET_OBJCOPY) $(""" + cname(defn) + """_OBJCOPYFLAGS) --strip-unneeded -R .note -R .comment -R .note.gnu.build-id -R .MIPS.abiflags -R .reginfo -R .rel.dyn -R .note.gnu.gold-version -R .note.gnu.property -R .ARM.exidx $< $@; \
+  $(TARGET_OBJCOPY) $(""" + cname(defn) + """_OBJCOPYFLAGS) --strip-unneeded -R .note -R .comment -R .note.gnu.build-id -R .MIPS.abiflags -R .reginfo -R .rel.dyn -R .note.gnu.gold-version -R .note.gnu.property -R .ARM.exidx -R .interp $< $@; \
 fi
 """)
 
-- 
2.39.0


