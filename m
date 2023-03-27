Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pgnU0-0007tE-Of
	for mharc-grub-devel@gnu.org; Mon, 27 Mar 2023 10:06:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1pgnTt-0007oG-1h
 for grub-devel@gnu.org; Mon, 27 Mar 2023 10:05:53 -0400
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1pgnTm-0002sZ-Qj
 for grub-devel@gnu.org; Mon, 27 Mar 2023 10:05:52 -0400
Received: by mail-pj1-x102d.google.com with SMTP id
 f6-20020a17090ac28600b0023b9bf9eb63so8942169pjt.5
 for <grub-devel@gnu.org>; Mon, 27 Mar 2023 07:05:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=axtens.net; s=google; t=1679925935;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Edjon8V4Q0Z60EFBYte3hBVh4+5avaE2i3LYoHH3oJw=;
 b=G+drqsD/y+pQiWjkLx6OciR7d+9sX1c7QD0iDPmxfQOrQYRUOoFkLkAhVEnjPnLYEU
 XGmDJXfnh+6LNWWiKGIU/Rs8EXANVuygZ0WVzbNnNHXQIpjI6cFYFlsh8PxAH4PmkvS3
 dnLZY1N4OcJGHezjc4w/hRLoMyS3b8OwJif/E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112; t=1679925935;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Edjon8V4Q0Z60EFBYte3hBVh4+5avaE2i3LYoHH3oJw=;
 b=lewMyB/pFsj4aDSSM/UhRS6pDhW5gZDfWsIKSj/uUZQ/Ad5VM8mrwNIhpUaPFAUJzc
 SqTxeAxN/PcIU8fXMVnsiE2JfoWhPZeLjUW7fmPL+j+2EKBrMADe/O+zTk2z2VEkYpeV
 CPOLaRab1DND4ZhkbWP9u/x+HgZ0jR1jwr/l0DRkf0TGxMji4cWFSwToB6m+fRvBDvOz
 zz1N9NjV2OCM2lVoIWUo76SoTwMoUblWXqXpQvMu2Srggr1NzjxLFkIWnwDJRBLu4Zvq
 8UyH91gOT8sO5NchZRAT6Sbvt8VuYkxOFrL/r1ztzchBUK/WXeALyHIU3VKfHaQrLAG/
 UcQQ==
X-Gm-Message-State: AAQBX9d2pYGG1AAw/fwjM4+8uCLuEjZErqow0QxIo7B85rspKXeQK43U
 +cMAd3I/SM/fEhfAsBiGmYoqlj8dV4nAYLQCj7M=
X-Google-Smtp-Source: AKy350Z3izcstFZW9HrJANvsE1rvpXOhXJNlIXp/af108fgGn3F9C0irsnJ+/H9WNgKGSJ15wESupQ==
X-Received: by 2002:a17:902:daca:b0:19c:d7a9:8bf0 with SMTP id
 q10-20020a170902daca00b0019cd7a98bf0mr11986788plx.10.1679925935606; 
 Mon, 27 Mar 2023 07:05:35 -0700 (PDT)
Received: from linkitivity.lan (123-243-125-234.tpgi.com.au. [123.243.125.234])
 by smtp.gmail.com with ESMTPSA id
 c11-20020a170902aa4b00b001a1fe42a141sm8493032plr.115.2023.03.27.07.05.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 27 Mar 2023 07:05:34 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: grub-devel@gnu.org
Cc: Daniel Axtens <dja@axtens.net>
Subject: [PATCH 5/6] tests: create a fuzzer for the tga image format
Date: Tue, 28 Mar 2023 01:04:58 +1100
Message-Id: <20230327140459.601018-6-dja@axtens.net>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20230327140459.601018-1-dja@axtens.net>
References: <20230327140459.601018-1-dja@axtens.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=dja@axtens.net; helo=mail-pj1-x102d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-List-Received-Date: Mon, 27 Mar 2023 14:05:53 -0000

TGA, the only parser where I didn't find any memory-corruption bugs. Yet.

Signed-off-by: Daniel Axtens <dja@axtens.net>
---
 .gitignore                 |  1 +
 Makefile.util.def          | 21 +++++++++++++++++++++
 grub-core/tests/fuzz/tga.c |  3 +++
 3 files changed, 25 insertions(+)
 create mode 100644 grub-core/tests/fuzz/tga.c

diff --git a/.gitignore b/.gitignore
index 1e0340662033..f148cfaf9a75 100644
--- a/.gitignore
+++ b/.gitignore
@@ -39,6 +39,7 @@ grub-emu-lite.exe
 grub-emu.exe
 grub-fuzz-jpeg
 grub-fuzz-png
+grub-fuzz-tga
 grub-macho2img
 grub_emu_init.c
 grub_emu_init.h
diff --git a/Makefile.util.def b/Makefile.util.def
index 49d2c67a29f1..a5107e48ed42 100644
--- a/Makefile.util.def
+++ b/Makefile.util.def
@@ -1508,3 +1508,24 @@ program = {
 
   condition = COND_ENABLE_FUZZERS;
 };
+
+program = {
+  name = grub-fuzz-tga;
+
+  nostrip = common;
+
+  common = grub-core/video/readers/tga.c;
+  common = grub-core/video/bitmap.c;
+  common = grub-core/io/bufio.c;
+
+  extra_dist = grub-core/tests/fuzz/imageXX.c;
+  common = grub-core/tests/fuzz/tga.c;
+
+  ldadd = 'libfuzzkern.a grub-core/lib/gnulib/libgnu.a $(LIBDEVMAPPER)';
+
+  cppflags = '-DFUZZING_BUILD_MODE_UNSAFE_FOR_PRODUCTION';
+  cflags='-fsanitize=fuzzer-no-link';
+  ldflags='-fsanitize=fuzzer';
+
+  condition = COND_ENABLE_FUZZERS;
+};
diff --git a/grub-core/tests/fuzz/tga.c b/grub-core/tests/fuzz/tga.c
new file mode 100644
index 000000000000..66ae9b32a584
--- /dev/null
+++ b/grub-core/tests/fuzz/tga.c
@@ -0,0 +1,3 @@
+#define IMG_EXTENSION "tga"
+#define MODULE_INIT grub_tga_init
+#include "imageXX.c"
-- 
2.25.1


