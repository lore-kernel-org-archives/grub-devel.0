Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gm110-0000uR-0a
	for mharc-grub-devel@gnu.org; Tue, 22 Jan 2019 13:43:14 -0500
Received: from eggs.gnu.org ([209.51.188.92]:41949)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gm10x-0000sF-NS
	for grub-devel@gnu.org; Tue, 22 Jan 2019 13:43:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gm10o-0002VM-4H
	for grub-devel@gnu.org; Tue, 22 Jan 2019 13:43:07 -0500
Received: from mail-wm1-x341.google.com ([2a00:1450:4864:20::341]:55815)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gm10n-0002Ql-06
	for grub-devel@gnu.org; Tue, 22 Jan 2019 13:43:01 -0500
Received: by mail-wm1-x341.google.com with SMTP id y139so15128372wmc.5
	for <grub-devel@gnu.org>; Tue, 22 Jan 2019 10:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id;
	bh=NID/xMVEQqFSuxLPkkLKQ9LnFUsi1uGZi5+ZBq9BH+0=;
	b=aeSZojLUvp2k/WDBtvESPO0CLckv2u0aXm+7ngxgH6+NuTOIsqtLh1rl80GkB1uqZo
	gxOYQ4yveNNUSeDV89MG5fvbWfPYm0jVmTZmP/7Fgc3ff9QmTB1ZaHVRusZ6zKv+Nk2J
	fXrX0NElZbdMoyi98YFWCAzo1cE6/FnU1G1vs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id;
	bh=NID/xMVEQqFSuxLPkkLKQ9LnFUsi1uGZi5+ZBq9BH+0=;
	b=K7qjuYwSAeTTjrbA05hiub5X9W5cz+eiMCkKo436Fzrd6y/ur+c386sLAb4gAHaLr7
	XiLMhMLhuT0os0ZpF1B2XhB5TvhifZ5y6oux/WrSj+6GENa/rpUcpw2Fk3Qwvo4sEujm
	xErQiDNT2kj1gx9LiVUPd7gjO/sVdeR5/EstXmbWKa2MdmdE6vsn07IjojjbaKp8iK3F
	ZrP7B/LRZ9L0gsyrhbletqHDaTludtnPZuwo3cUSY9f7r3Ou8DK+OAKpXtzHGuWJ9rRe
	ZPCSnUAjrHoeuzcGANhQFhBECFNiadUYBAS9QX3R5IrtTbIp7AjAxhb8S1cf1TVYT4LD
	8ryg==
X-Gm-Message-State: AJcUuke8JC9blE7mCgAqKq7ob1Ij1hrUqMH2Lp9WpMEuVnSZQzMaPFkn
	wYPqhqX4R7X+ryi0/lR1mGoY3H7bQ2A=
X-Google-Smtp-Source: ALg8bN4jp1kmUB3dVfYEZPwifXXJJ5NUt7hxHYdCmBRaAQtIEO1YHu4hCeisa7pKAlVrrWrJuxNHtw==
X-Received: by 2002:a1c:8b44:: with SMTP id n65mr4729715wmd.104.1548176383393; 
	Tue, 22 Jan 2019 08:59:43 -0800 (PST)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id
	x81sm55975618wmg.17.2019.01.22.08.59.42
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 22 Jan 2019 08:59:42 -0800 (PST)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
	Alexander Graf <agraf@suse.de>
Subject: [PATCH] linux, efi, arm*,
	fdt: break FDT extra allocation space out into a #define
Date: Tue, 22 Jan 2019 16:59:41 +0000
Message-Id: <20190122165941.3034-1-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::341
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 22 Jan 2019 18:43:12 -0000

A certain amount of dynamic space is required for the handover from
GRUB/Linux-EFI-stub. This entails things like initrd addresses,
address-cells entries and associated strings.

But move this into a proper centralised #define rather than live-code
it in the loader.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---

There are many possible locations for the #define. This one felt least bad.

 grub-core/loader/arm64/linux.c | 2 +-
 include/grub/fdt.h             | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.c
index c37295c0b..7c6d8daa1 100644
--- a/grub-core/loader/arm64/linux.c
+++ b/grub-core/loader/arm64/linux.c
@@ -71,7 +71,7 @@ finalize_params_linux (void)
 
   void *fdt;
 
-  fdt = grub_fdt_load (0x400);
+  fdt = grub_fdt_load (GRUB_EFI_LINUX_FDT_EXTRA_SPACE);
 
   if (!fdt)
     goto failure;
diff --git a/include/grub/fdt.h b/include/grub/fdt.h
index 158b1bc4b..e609c7e41 100644
--- a/include/grub/fdt.h
+++ b/include/grub/fdt.h
@@ -22,6 +22,9 @@
 #include <grub/types.h>
 #include <grub/symbol.h>
 
+/* Space required when preparing the /chosen node after boot has been called. */
+#define GRUB_EFI_LINUX_FDT_EXTRA_SPACE 0x400
+
 #define FDT_MAGIC 0xD00DFEED
 
 typedef struct {
-- 
2.11.0


