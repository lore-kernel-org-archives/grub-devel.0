Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hYI0b-00046n-HB
	for mharc-grub-devel@gnu.org; Tue, 04 Jun 2019 18:34:21 -0400
Received: from eggs.gnu.org ([209.51.188.92]:38895)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hYI0Y-00046b-W6
	for grub-devel@gnu.org; Tue, 04 Jun 2019 18:34:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hYI0Q-0002i0-DM
	for grub-devel@gnu.org; Tue, 04 Jun 2019 18:34:16 -0400
Received: from mail-wm1-x343.google.com ([2a00:1450:4864:20::343]:51961)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1hYI0K-0002WP-Uo
	for grub-devel@gnu.org; Tue, 04 Jun 2019 18:34:06 -0400
Received: by mail-wm1-x343.google.com with SMTP id f10so333445wmb.1
	for <grub-devel@gnu.org>; Tue, 04 Jun 2019 15:34:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=AkBw4hUY+0CQVYJGxr4Pik76ur+iM0BS6baWYt2HhWU=;
	b=G+KWRemeQhWsKCD+xPcarCfIxNuh8zw6r6Cbm/XO8fH9dsmQ6x1pbD6BiPl+yM/J37
	Qs7Xv+MrY/wviTyINQNfqu0HNZE7KzWDTyAxf0NoLHeN4FTbZBC18leROY2JoD7hVzeo
	s10ACYMuHF1Rr8FZli32+CihG23QkJ9ebAfzUi0sY6n2240dYdRv55BI6sew2AJN1f42
	4ldlDVhaffsHFkrMVZZPElShFA67iqJTqaKy4G0ZvjjHx+RhKPD5L3RyMv1yVyPggad/
	TbZbF8nSQVM4dgREevzXyFcG8pQc04PCbQyghYp5X+H3peX38lTecRJW995ybo6znjeh
	MLYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=AkBw4hUY+0CQVYJGxr4Pik76ur+iM0BS6baWYt2HhWU=;
	b=fsiyTuPxYD+VJDRqjNTy+vi8yfeeworFutsBnOaUSkoshiD0sL8op7iY5xYu+eB01f
	Fh3rDHI8rwIl4jL5iMklcjKiUZGWD+ohfoM7HfH3pXkSDq29/iX7dHsCygJnFrHwYHQ+
	Wx1vqANE1GqoB8DyH29w1QVavt8MFOhjw3NqgWc5JeKuqZkMYircu6CQw+QD3W1g+n79
	Lxnnu6mY2+fgEYIUxMPWBdr/CKWPMwOFG/OFl7rmRzkxeMyPFLTYlzt4/OraumKPUuEO
	aWVGiFUNLzu0tu3WN2ZMmt7dro2RALhgDCVPprOVUYnnT5NeZlo454EwFLG5bLNsglrr
	hVgg==
X-Gm-Message-State: APjAAAVrzjhcNb8HmV7MasixlmTkQCk7+QgSfyaNSzewrT8h3No1QYwV
	9Ngx1dyZr4b+KyZl4W1GdLvYNw==
X-Google-Smtp-Source: APXvYqyhSKsYILqfNRmz8+4WXwvkICA5UFm+pakQEDubjzVvGv4r0KClNR9PpU8kbikq2VLZ0Of2OA==
X-Received: by 2002:a7b:cd84:: with SMTP id y4mr20464921wmj.41.1559687638746; 
	Tue, 04 Jun 2019 15:33:58 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	c12sm18990306wmb.1.2019.06.04.15.33.57
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 04 Jun 2019 15:33:57 -0700 (PDT)
Date: Tue, 4 Jun 2019 23:33:56 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Alexander Graf <agraf@csgraf.de>, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH] ia64: build fix in cache.h
Message-ID: <20190604223356.hzokxmgf3c2m2h6i@bivouac.eciton.net>
References: <20190604185142.5316-1-leif.lindholm@linaro.org>
	<9bcb2042-a2aa-d8f3-eea2-771b51744a62@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9bcb2042-a2aa-d8f3-eea2-771b51744a62@physik.fu-berlin.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::343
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
X-List-Received-Date: Tue, 04 Jun 2019 22:34:20 -0000

On Wed, Jun 05, 2019 at 12:11:00AM +0200, John Paul Adrian Glaubitz wrote:
> On 6/4/19 8:51 PM, Leif Lindholm wrote:
> > Add ia64 to the architectures excluding a declaration for
> > grub_arch_sync_dma_caches.
> > 
> > IA64 does not include any of the source files that require the function,
> > but was overlooked for d8901e3ba115 ("cache: Fix compilation for ppc,
> > sparc and arm64").
> > 
> > Add it to the list of excluding architectures in order to not get
> > missing symbol errors when running grub-mkimage.
> 
> Ah, now I get what the actual problem is. I'll test that tomorrow on real hardware. 
> 
> >  #ifndef GRUB_MACHINE_EMU
> > -#if defined (__aarch64__) || defined (__powerpc__) || defined (__sparc__)
> > +#if defined (__aarch64__) || defined (__powerpc__) || defined (__sparc__) || \
> > +    defined (__ia64__)
> 
> Nitpick, but could you actually put the arch names in alphabetical order?
> 
> It looks weird adding ia64 at the end when everything is already sorted.

Haha, you're worse than me - I love it :)

If you can confirm the end result actually works on hardware, I'm
happy to resubmit with macros sorted. (If not, I'm with Alex on
dropping the CI until it's actually testable.)

/
    Leif

> Adrian
> 
> -- 
>  .''`.  John Paul Adrian Glaubitz
> : :' :  Debian Developer - glaubitz@debian.org
> `. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
>   `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

