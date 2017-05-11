Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d8pmW-0005J1-Vq
	for mharc-grub-devel@gnu.org; Thu, 11 May 2017 11:13:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54811)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1d8pmQ-0005Cs-9H
	for grub-devel@gnu.org; Thu, 11 May 2017 11:13:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1d8pmP-0007C4-CR
	for grub-devel@gnu.org; Thu, 11 May 2017 11:13:26 -0400
Received: from mail-qk0-x22c.google.com ([2607:f8b0:400d:c09::22c]:33089)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1d8pmP-0007Bc-6i
	for grub-devel@gnu.org; Thu, 11 May 2017 11:13:25 -0400
Received: by mail-qk0-x22c.google.com with SMTP id y201so25112456qka.0
	for <grub-devel@gnu.org>; Thu, 11 May 2017 08:13:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:from:date:message-id:subject:to;
	bh=GeTbBfntoeF0/zO4KKulPuAcRIXPKYhsWJIYvyvA8eA=;
	b=V9Xw/ZKkngl5vU8aZMB+13818l/j+45o0Q4ODbbLVsErk52nXyi/UUuBNdBwyBfkW5
	2SL/t11Aa1TgP0r8W/19ZcCx3xcPBMz68IAGfEDwIJGz/ad77b2c/peL1QPzY0nIVWP6
	q4BqMnuTm6X4L/YkBL79iKoRKNelpd9+lWpc4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=GeTbBfntoeF0/zO4KKulPuAcRIXPKYhsWJIYvyvA8eA=;
	b=g2/+iEJ73nJpfQIb5gHIzCDFg/5AP154SNtun9a1c9JQeSkFZdBO4/ASQXg5i9V/uD
	pe5sYtckkMGgECL3fvlqwfoQIBDyIEFETxwLhERaY7vBaGSVUtZ7oj8ASJ08k4K3V3J/
	2iTTW1gb23i6L5fVbtLUH+MywB4tZL2ZIHQIE2rSRbczKiGrVT/6Y8Oa9Jh1Zvt9U4ld
	3KHM9Gq7St5PGv8LvbO99MKX6wld4f09F3UCYVXMabdOW6l1pE2NLZBvjSWRTDTL77a3
	IOFdULqIeytkMLBX/TPl5DOEMbkHHhVBAqjKQNxaj9w7IXgz9S9rmAr2fk5Pa3h0yJhc
	Tb9Q==
X-Gm-Message-State: AODbwcB3VQKR87LNow6eTTozMQRqryc+Vx+7dwjvn/mpCl8a3prUQ8jQ
	4gSDAlN7fTPQd90HkWg1uEIYIAG0LBBxmCX9oA==
X-Received: by 10.55.188.5 with SMTP id m5mr843984qkf.195.1494515604299; Thu,
	11 May 2017 08:13:24 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.200.54.119 with HTTP; Thu, 11 May 2017 08:13:23 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
Date: Thu, 11 May 2017 16:13:23 +0100
Message-ID: <CAF7UmSw0GfWDiLEwf2f6JnWrJ-Qpx3Rp1OZJ-DNUJx1VrerX3w@mail.gmail.com>
Subject: "arm_coreboot: Support DMA" breaks arm64
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400d:c09::22c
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
X-List-Received-Date: Thu, 11 May 2017 15:13:32 -0000

Commit 265292f ("arm_coreboot: Support DMA") breaks arm64 grub-mkimage with:
/work/local/bin/grub-mkimage: error: undefined symbol grub_arch_sync_dma_caches.

This appears to be caused purely by the false symbol dependency
created by the non-x86 version being an EXPORT_FUNC, in order to be
usable by modules.

A not very pretty but functional workaround is:

diff --git a/include/grub/cache.h b/include/grub/cache.h
index 1c98ce2..cc4c833 100644
--- a/include/grub/cache.h
+++ b/include/grub/cache.h
@@ -40,7 +40,7 @@ grub_arch_sync_dma_caches (volatile void *address
__attribute__ ((unused)),
                           grub_size_t len __attribute__ ((unused)))
 {
 }
-#else
+#elif !defined (__aarch64__)
 void EXPORT_FUNC(grub_arch_sync_dma_caches) (volatile void *address,
grub_size_t len);
 #endif
 #endif

Thoughts?

/
    Leif

