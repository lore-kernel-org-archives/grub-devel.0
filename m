Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pWkr9-0007cM-LL
	for mharc-grub-devel@gnu.org; Mon, 27 Feb 2023 16:16:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pWkr8-0007b9-8f
 for grub-devel@gnu.org; Mon, 27 Feb 2023 16:16:22 -0500
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pWkr6-0000RF-OJ
 for grub-devel@gnu.org; Mon, 27 Feb 2023 16:16:22 -0500
Received: by mail-qt1-x82b.google.com with SMTP id l13so8348258qtv.3
 for <grub-devel@gnu.org>; Mon, 27 Feb 2023 13:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=kqW8O4DiP5psxLhFLd9y1x0zn0CXhX1oa2/egrs220U=;
 b=qTa8bDwuieU7XNVYfk+wYSmTVR1VcaV7hUwVHyUGmq0FTUbjf/C+WevdhySsXvvS0O
 l+WZleMriSsteTKxyK1v+lI1B1ltwqAOK9fAAcJngVV/yNaS73Fta1j23+/vMAEoSJv9
 M4IrEwUT+FXU+bYjFfyoUe4iIZiHeJeR3Pxg+ypTljwdLZWgRw2xcy2QRtPL9zjRYXD+
 O1JwZoXQi5tXCIIANcZCWv+rmtOBQ0YDSYW/CofCWpCX8wtKDgFLSMZlqX3lKmUvC5lk
 MTBpDsy0P82oRV2T28yQuOl5VO2T7HId75I/jSnXYnqfARNRQkhIOScjWx2g5Y02dZ1w
 UY0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=kqW8O4DiP5psxLhFLd9y1x0zn0CXhX1oa2/egrs220U=;
 b=CtXw0+VFAA5m1IXhi7VPJZHOoqYKoWH/8OpcMf/ivSxRWjxEFKS8tD5ZRnCn6lPM/L
 YDrdKMaw9nPcSHOian3mRm7mNaQqEPsuCwYYx43KJ/Mepzrp6BcIBtBlnDpzYBRbRICr
 4U4OeGP1DzAfRw8FNR5SgqOLwP5IuRQUF5qMO5vRX7OziX3IcAt39xQDY6t7XR4JIJCt
 CFMobZX3GX5/NLmbxRbTeZ6Bi4RsCSqh4oBJIYPQqS2UlXpC7Nm+px83uJ6VZuo5zpoA
 6lWREtQsI9QLVNCB8DJy6GxngKItPPrA2+yoES1dXPyPO2P3fB3XhK8DkLMRT9n6Y0Lq
 g6kQ==
X-Gm-Message-State: AO0yUKWQm7Hey0iIvLl2jGopf9Bko+Jk3XYocK9fpLTst/MNp9MOQFAO
 94jx58jRqesDH8fp8YLLed/u0XY3HoIIqel/
X-Google-Smtp-Source: AK7set+SvwCNRlN5xxoPjT3vcCELZiz/DTTNYza7IAEBZnOjTKu47BFVx2cWrjmGQlj/mTvjYzJGHg==
X-Received: by 2002:a05:622a:1a04:b0:3bd:6c4:bf99 with SMTP id
 f4-20020a05622a1a0400b003bd06c4bf99mr1602811qtb.8.1677532579506; 
 Mon, 27 Feb 2023 13:16:19 -0800 (PST)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 n76-20020a37404f000000b0071aacb2c76asm5475080qka.132.2023.02.27.13.16.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 27 Feb 2023 13:16:18 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 8/8] gdb: Add extra early initialization symbols for i386-pc
Date: Mon, 27 Feb 2023 15:15:38 -0600
Message-Id: <4f5af1cc853d5b5fc8805d421d3d22f1d9c2921e.1677532260.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1677532260.git.development@efficientek.com>
References: <cover.1677532260.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82b;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82b.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 27 Feb 2023 21:16:22 -0000

Add symbols for boot.image, disk.image, and lzma_decompress.image if the
target is i386-pc. This is only done for i386-pc because that is the only
target that uses the images. By loading the symbols for these images,
these images can be more easily debugged by allowing the setting of break-
points in that code and to see easily get the value of data symbols.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/gdb_grub.in | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/grub-core/gdb_grub.in b/grub-core/gdb_grub.in
index 8e89bbf3683b..f188a842ab93 100644
--- a/grub-core/gdb_grub.in
+++ b/grub-core/gdb_grub.in
@@ -114,12 +114,18 @@ set confirm off
 # fail.
 
 set $platform_efi = $_streq("@platform@", "efi")
+set $target = "@target_cpu@-@platform@"
 
 if ! $runonce
 	if $platform_efi
 		# Only load the executable file, not the symbols
 		exec-file kernel.exec
 	else
+		if $_streq($target, "i386-pc")
+			add-symbol-file boot.image
+			add-symbol-file diskboot.image
+			add-symbol-file lzma_decompress.image
+		end
 		file kernel.exec
 		run_on_start
 		runtime_load_module
-- 
2.34.1


