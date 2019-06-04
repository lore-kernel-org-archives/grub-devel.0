Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hYEXF-0008Q5-NM
	for mharc-grub-devel@gnu.org; Tue, 04 Jun 2019 14:51:49 -0400
Received: from eggs.gnu.org ([209.51.188.92]:42383)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hYEXD-0008Pm-1k
	for grub-devel@gnu.org; Tue, 04 Jun 2019 14:51:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hYEXC-0000Iy-2M
	for grub-devel@gnu.org; Tue, 04 Jun 2019 14:51:47 -0400
Received: from mail-wm1-x341.google.com ([2a00:1450:4864:20::341]:51075)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1hYEXB-0000Hw-SD
	for grub-devel@gnu.org; Tue, 04 Jun 2019 14:51:46 -0400
Received: by mail-wm1-x341.google.com with SMTP id f204so1149656wme.0
	for <grub-devel@gnu.org>; Tue, 04 Jun 2019 11:51:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id;
	bh=WQvGYvDdKRJsly1+ALFGLQ/D3Irt2v0rN7+jDG9YmfY=;
	b=RBxa+T8rMq5NUvTmVEjHvb5Yb9ftoPKKZ7ecKUlT8hIlLsjA/PdIVS3LeIj5zPN31j
	nG9z+9vcDnwo71Sz3OkEyCDXq6cOyzKHTLL0IG1j1NyYqiE26OTiDYh0132qHKeKq7g4
	P8C4k7h5yYFRUiCWviUvphPrtnJRYffrbcI2SkAkNksuCalB8tGEENVuG5cPLGiQEm+N
	NIGuxLhYKhzkx2firiV2iUGYSxDN045HvRKXr3G3dg7I7AIw4mTjxi0g6mDmoDAYuWt9
	+NWCwZcaG+q/gLRC0lFbMtMRP6E+63xjx7eyZO8JZ24dEw7bOPERK6V50h8ITbBml0wR
	msfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id;
	bh=WQvGYvDdKRJsly1+ALFGLQ/D3Irt2v0rN7+jDG9YmfY=;
	b=Whufx5Bb3/2WS97RthJ9xYON5mk+4hprZCU0aO7s3+APn6mAIJ2fENh8BOBFtOZo1X
	s8EMz5Esxo8ZcqU/eukmFMXd8HmR1EuOpcsTdEjHZ8H68bdZvmivvSIacWwtuaN2zoXt
	kjbe7YR3cEbwldXbRoHTrHhw+S1njG5MbMskOACZwmcIzSmhDKsKTtyL/bXv8m5d6G9r
	IHvz5ZLQPY3rRIzR8E/zc0Ji7ztsA4YdGHoYmULcZbLj7BhLH3jZ28Nbd56H43y9t6WM
	LUqvHveDzqHyBYPFz9vbrMy6opihwkD50aeW1newMzMuoL2xsVv3ECpmCwgSWy+Og9TT
	46xA==
X-Gm-Message-State: APjAAAWrAKlBOcwewW2bG/g4UFFDqnZ5cEQB8KGMe6YnvKcLXkxmOyvb
	T9hzgrq79WrJvyzjPhdfFynuOQ5bYJO+dw==
X-Google-Smtp-Source: APXvYqzalm7zLeyP1g7U69LsOOJM/yZIFpm/+Qb460Sx9zEqp5twu6sGIZmF5Q/53t/9cwz/HPBnUg==
X-Received: by 2002:a1c:e718:: with SMTP id e24mr19672552wmh.104.1559674303805;
	Tue, 04 Jun 2019 11:51:43 -0700 (PDT)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id
	y12sm15586003wrh.40.2019.06.04.11.51.42
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 04 Jun 2019 11:51:43 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Alexander Graf <agraf@csgraf.de>,
	Daniel Kiper <dkiper@net-space.pl>
Subject: [PATCH] ia64: build fix in cache.h
Date: Tue,  4 Jun 2019 19:51:42 +0100
Message-Id: <20190604185142.5316-1-leif.lindholm@linaro.org>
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
X-List-Received-Date: Tue, 04 Jun 2019 18:51:48 -0000

Add ia64 to the architectures excluding a declaration for
grub_arch_sync_dma_caches.

IA64 does not include any of the source files that require the function,
but was overlooked for d8901e3ba115 ("cache: Fix compilation for ppc,
sparc and arm64").

Add it to the list of excluding architectures in order to not get
missing symbol errors when running grub-mkimage.

Reported-by: Alexander Graf <agraf@csgraf.de>
Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 include/grub/cache.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/include/grub/cache.h b/include/grub/cache.h
index ccfa717e6..85819fe2d 100644
--- a/include/grub/cache.h
+++ b/include/grub/cache.h
@@ -34,7 +34,8 @@ void EXPORT_FUNC(grub_arch_sync_caches) (void *address, grub_size_t len);
 #endif
 
 #ifndef GRUB_MACHINE_EMU
-#if defined (__aarch64__) || defined (__powerpc__) || defined (__sparc__)
+#if defined (__aarch64__) || defined (__powerpc__) || defined (__sparc__) || \
+    defined (__ia64__)
 
 #elif defined (__i386__) || defined (__x86_64__)
 static inline void
-- 
2.11.0


