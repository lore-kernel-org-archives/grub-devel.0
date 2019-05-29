Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hW0no-0004wg-RW
	for mharc-grub-devel@gnu.org; Wed, 29 May 2019 11:47:44 -0400
Received: from eggs.gnu.org ([209.51.188.92]:55150)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hW0nl-0004ts-4z
	for grub-devel@gnu.org; Wed, 29 May 2019 11:47:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hW0nk-0005aR-4g
	for grub-devel@gnu.org; Wed, 29 May 2019 11:47:41 -0400
Received: from mail-wm1-x342.google.com ([2a00:1450:4864:20::342]:34200)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1hW0nj-0005ZO-Tv
	for grub-devel@gnu.org; Wed, 29 May 2019 11:47:40 -0400
Received: by mail-wm1-x342.google.com with SMTP id e19so4549488wme.1
	for <grub-devel@gnu.org>; Wed, 29 May 2019 08:47:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:content-transfer-encoding:in-reply-to
	:user-agent; bh=dHIcm2RVptZp6G53PXNIx/fhZ6S6TfsI63+YxM0rdTc=;
	b=Rrpl99oQxruRKJg29tDleBYsqb9p+Nvj4r9Y0Ffp9qu88dTP5VgenL4TbBc1Hn9b0C
	wH67vEfYQBVTVdYVaz+FLEwTgiABaVQnViCOikO2L81YlguLssWeqgYzXGRb6XJ/vLZR
	qT7jwv1snTV75qI+eMv+DZiqVfCfcUwvZ9IMQJprOu3y2pYj/dpzJeGJfqhEVmDElUMR
	i1NWWunxFwiVrwzo41o0w62uTsrry0MU+MnRAAjEg+ZinpfdAzpjMkqU5O7mzs9CUjNO
	dEOh53e+ZfdKRKhKAXujEeUC4/yj8zjglXktnXmk9qAsW/lXWw28oDBIP07eYQEfRJMP
	AuyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=dHIcm2RVptZp6G53PXNIx/fhZ6S6TfsI63+YxM0rdTc=;
	b=Zse3N+ZO+gE1/1ch93KIiTjMYp/Xm3+qb8wACDFZPldFUKSuEaHGrCAwze3iM1Xzth
	pNkkFK9RLeu7NVKjyyeyvQGyBY4xnYt8KTHCIl9dCm8uyDDapEG/x3apcGgvXAXGt+of
	3WEFxiGBDxKQXDYWTJfHEOXG+RKk2gXFOIWKMC4z8lZ044Jefap2zeAOWOP3k++Ez2yW
	UWLiZsYzMbU1X8ZrtqvLxniPFIMTtVPP4MJgiTZyv338pukDaIwzKA0839XkEchHxNzr
	jlnSAuitDuAkcXHc2EW2rmmK/enBW8dV/335fdHkPB7j6z59tVKCknd95HhQqI86RgGA
	nFeA==
X-Gm-Message-State: APjAAAXjPDGV2Ohl06LtVt9JKRu8hQrGvr9W7DWEs+eJnZ6KDbdG+weV
	MXaLrws3kMq9rUJ8GJ4k231itg==
X-Google-Smtp-Source: APXvYqyKVRAgjlM7v+rUwnImptpqnkUjCGLgRtqVaqrsj/HDwO2zfROxWogqdsGfchlYuj8j4z/heQ==
X-Received: by 2002:a1c:104:: with SMTP id 4mr7073452wmb.97.1559144857893;
	Wed, 29 May 2019 08:47:37 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	95sm15359464wrk.70.2019.05.29.08.47.37
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Wed, 29 May 2019 08:47:37 -0700 (PDT)
Date: Wed, 29 May 2019 16:47:35 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Alexander Graf <agraf@csgraf.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 7/8] travis: Add ARM thumb target to tests
Message-ID: <20190529154735.6kzfamuh7dfdwbcj@bivouac.eciton.net>
References: <20190502065537.25636-1-agraf@csgraf.de>
	<20190502065537.25636-8-agraf@csgraf.de>
	<20190514100504.glgnspe26wkf3vet@bivouac.eciton.net>
	<b3ea0618-ffa4-1f1d-cd71-29c7e68848cf@csgraf.de>
	<20190514140644.iadjsveqw2bfcjqn@bivouac.eciton.net>
	<d9326cf6-8b6c-7365-0f09-4c50118d04a7@csgraf.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d9326cf6-8b6c-7365-0f09-4c50118d04a7@csgraf.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::342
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
X-List-Received-Date: Wed, 29 May 2019 15:47:42 -0000

On Wed, May 29, 2019 at 05:41:07PM +0200, Alexander Graf wrote:
> On 14.05.19 16:06, Leif Lindholm wrote:
> > On Tue, May 14, 2019 at 06:32:06AM -0700, Alexander Graf wrote:
> >>> But, wait...
> >>> arm-linux-gnueabi is the softfloat (v5te) toolchain - if we want to
> >>> test that, fine - but we definitely need to test arm-linux-gnueabihf.
> >>>
> >>> First of all, I would expect that this toolchain will not use T32
> >>> (Thumb-2) instructions by default, so much of the code will end up
> >>> being compiled as A32 anyway.
> >>
> >> Yeah, that's why we don't need to pass in -marm I guess. But I also
> >> don't see an explicit hardfloat cross gcc on kernel.org?
> >>
> >>   https://mirrors.kernel.org/pub/tools/crosstool/files/bin/x86_64/8.1.0/
> > Urgh.
> > Yeah, so the default output of that toolchain gives
> >   File Attributes
> >   Tag_CPU_name: "5T"
> >   Tag_CPU_arch: v5T
> >   Tag_ARM_ISA_use: Yes
> >   Tag_THUMB_ISA_use: Thumb-1
> >
> > In theory, you should be OK just adding
> > "-mfloat-abi=hard -march=armv7-a+vfpv3-d16" to CFLAGS, since we're not
> > using any toolchain-provided libraries:
> 
> In configure we're already forcing soft float, so there's little point
> in adding these cflags :). In fact, when I do add them, I only get
> configure errors because setting both -mhard-float and -msoft-float at
> the same time confuses gcc.

OK, that bit is less of an issue then.
We only need -march=armv7-a.

/
    Leif

