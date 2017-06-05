Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dHp3G-00033a-ID
	for mharc-grub-devel@gnu.org; Mon, 05 Jun 2017 06:15:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39502)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dHp3E-00032G-6E
	for grub-devel@gnu.org; Mon, 05 Jun 2017 06:15:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dHp3D-0005Ac-2i
	for grub-devel@gnu.org; Mon, 05 Jun 2017 06:15:56 -0400
Received: from mail-wm0-x236.google.com ([2a00:1450:400c:c09::236]:38799)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1dHp3C-00058F-SH
	for grub-devel@gnu.org; Mon, 05 Jun 2017 06:15:54 -0400
Received: by mail-wm0-x236.google.com with SMTP id n195so71799883wmg.1
	for <grub-devel@gnu.org>; Mon, 05 Jun 2017 03:15:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=kb/p9FlIakgFvXzkK+Firn085mSKLeYSNcIwcSx8qgU=;
	b=QbB7yYPcWaAnwD3fVciPK7ZwAItS+3un5qHUzgB//KMCZ96Z6ENXu5gfe+g5KA/Xw+
	Y/xc/uNiOh5Jk/vVNaCe8aC11RfWlHjVuFNSoONT0lpj3eYrmTszG5U+1ZbP7HdG72qX
	SwGiBKzOSIOfx82crQxDewo0omBGtyB09Y1EM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=kb/p9FlIakgFvXzkK+Firn085mSKLeYSNcIwcSx8qgU=;
	b=ftwDtvZDxp+UmNrIvH+/3lLTFz3xkBCErjdMccJ8PCOe1rBWZK9qV8iN6yXG56PNwM
	HALHtM/jf43HxDXJPdPo/nLTpzvuCt7DajrVpUKU88igXHdHR69NBLgQUtbmVrDeFAiO
	bnxt0CP6J4uqdLfDOZ563pyIIFf0AxAHl2F4G9irPZJcc7J9dNWzkAViLiLO45yvY7vf
	raG9rfj8LrgTbqPsSBizZlglWmfOITLLjUsuSoXzYQPDG8BGv/mxJzPRlfZ9zhgchgoy
	JDuOMgoA84UCFdVA9XgsFPAAxuCTdDvcqTuJ/6lI+ftWJf4KTcV7Xv803fREIXCXSy8N
	7qpQ==
X-Gm-Message-State: AODbwcC65kHDIWMkW1N/LR+/CuUmBjYsOQQxT32wAzoPCcoClY38DGQh
	/7I71bzFr2KWBl6Jh9MX/g==
X-Received: by 10.28.55.84 with SMTP id e81mr7586237wma.36.1496657751969;
	Mon, 05 Jun 2017 03:15:51 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	y17sm41342629wrb.39.2017.06.05.03.15.51 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 05 Jun 2017 03:15:51 -0700 (PDT)
Date: Mon, 5 Jun 2017 11:15:49 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: "arm_coreboot: Support DMA" breaks arm64
Message-ID: <20170605101549.GQ7556@bivouac.eciton.net>
References: <CAF7UmSw0GfWDiLEwf2f6JnWrJ-Qpx3Rp1OZJ-DNUJx1VrerX3w@mail.gmail.com>
	<CAEaD8JNBu87EbiWZYGREkeZYF+6fnOFrkKhxEW5doWfb7zUQhQ@mail.gmail.com>
	<20170524113551.GF32240@bivouac.eciton.net>
	<CAEaD8JO36xqScQEu=p7+MV=ucUCNYbEPoyoFEbWZHDCf7yaGXQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JO36xqScQEu=p7+MV=ucUCNYbEPoyoFEbWZHDCf7yaGXQ@mail.gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::236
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
X-List-Received-Date: Mon, 05 Jun 2017 10:15:57 -0000

On Tue, May 30, 2017 at 04:06:52PM +0000, Vladimir 'phcoder' Serbinenko wrote:
> LGTM

Thanks - so am I OK to push the following?:

From bb9aa73e172ee284d9b41a0a4657154c355d6f63 Mon Sep 17 00:00:00 2001
From: Leif Lindholm <leif.lindholm@linaro.org>
Date: Mon, 5 Jun 2017 10:47:35 +0100
Subject: [PATCH] arm64: don't export cache.h

arm64 does not implement grub_arch_sync_dma_caches(), which causes an
error when running grub-mkimage due to the missing exported symbol.
Make the exporting of cache.h conditional on !COND_arm64.
---
 grub-core/Makefile.am | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/grub-core/Makefile.am b/grub-core/Makefile.am
index 1045138..622f946 100644
--- a/grub-core/Makefile.am
+++ b/grub-core/Makefile.am
@@ -66,7 +66,9 @@ CLEANFILES += grub_script.yy.c grub_script.yy.h
 
 include $(srcdir)/Makefile.core.am
 
+if !COND_arm64
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/cache.h
+endif
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/command.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/device.h
 KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/disk.h
-- 
2.1.4


