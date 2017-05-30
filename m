Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dFj44-0007HD-4x
	for mharc-grub-devel@gnu.org; Tue, 30 May 2017 11:28:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42737)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dFj42-0007F8-7G
	for grub-devel@gnu.org; Tue, 30 May 2017 11:28:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dFj41-0003xS-7A
	for grub-devel@gnu.org; Tue, 30 May 2017 11:28:06 -0400
Received: from mail-wm0-x229.google.com ([2a00:1450:400c:c09::229]:35506)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1dFj40-0003wB-W6
	for grub-devel@gnu.org; Tue, 30 May 2017 11:28:05 -0400
Received: by mail-wm0-x229.google.com with SMTP id b84so95336787wmh.0
	for <grub-devel@gnu.org>; Tue, 30 May 2017 08:28:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=gBKr0LkM8U0mPn9lS49KAZ/ysRoUp8hLxRWDpYsPN9k=;
	b=eUatzkMk8ldUV901CoHkxL/zlWyIGaiwS4x4jnhYQmTThSjHC+46szJ7yL8+lcLf1f
	XCMedItLVyiV1yN001QLkTFrjTt72la/lzBD7y8DvWCjaJWF920ObgbBYFUQ10903nLn
	tPB41B7Qv8cWBP0RG69MVPIrD+JFYQEL/3WcA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=gBKr0LkM8U0mPn9lS49KAZ/ysRoUp8hLxRWDpYsPN9k=;
	b=lIs8q4HiJ0FrsC4GCJqwcn1ueiF9/V5dj0Bk/E5fAYLGOBiH2P/QLAnSie22NN9yop
	QLm8tjZkegrpoPhI48Wbq/Ctkxk4vv3jSEbfTJUJZeRp30NM4UcajEIfcYQ+vk2KVbZL
	lmoquccZHDsHQP+Z4nDmDYArIJjTubc2U9FgV+56DBjg1Tmflruy32fXWwLu/eSSoB+B
	OwF0P7zqqHLPhIR2IJVL7VsOpxqk+NnNGbla3Q9e+2WpCRSZLLxaUtnPHLXPYgNZo+64
	aRc+VNhvTAWUd5GqF67h+jJwlTZKMVuk6R4bwOD7pGjbsGokNEd/hjjlsr/DTbMp52HG
	XafA==
X-Gm-Message-State: AODbwcA8MRVgVuA+Ol9PtsMADNaVXz7qhU9Tk6TylTRLsjeSHwOQeTSx
	Uo5YTZJa9xrboRztFA1Bow==
X-Received: by 10.28.131.15 with SMTP id f15mr2053546wmd.47.1496158083429;
	Tue, 30 May 2017 08:28:03 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	p139sm12990634wmg.14.2017.05.30.08.28.02 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 30 May 2017 08:28:02 -0700 (PDT)
Date: Tue, 30 May 2017 16:28:01 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: "arm_coreboot: Support DMA" breaks arm64
Message-ID: <20170530152801.GN32240@bivouac.eciton.net>
References: <CAF7UmSw0GfWDiLEwf2f6JnWrJ-Qpx3Rp1OZJ-DNUJx1VrerX3w@mail.gmail.com>
	<CAEaD8JNBu87EbiWZYGREkeZYF+6fnOFrkKhxEW5doWfb7zUQhQ@mail.gmail.com>
	<20170524113551.GF32240@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170524113551.GF32240@bivouac.eciton.net>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::229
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
X-List-Received-Date: Tue, 30 May 2017 15:28:07 -0000

On Wed, May 24, 2017 at 12:35:51PM +0100, Leif Lindholm wrote:
> Apologies for delay, got knocked out by a bad cold.
> 
> On Thu, May 11, 2017 at 06:33:34PM +0000, Vladimir 'phcoder' Serbinenko wrote:
> > > Thoughts?
> > >
> > I don't think that functions in cache.h are used outside of kernel on arm64
> > currently. We can just remove cache.h from the list of exported headers
> 
> That's true. So, would something like the below be acceptable?

Or would a new AM_CONDITIONAL be preferable?
Once the 32/64-bit ARM UEFI linux loaders are unified, the same change
should probably be made for the 32-bit port, so there is a case for
doing it that way.
Maybe COND_efi? Although that could require a workaround for ia64.

/
    Leif

> diff --git a/grub-core/Makefile.am b/grub-core/Makefile.am
> index 1045138..622f946 100644
> --- a/grub-core/Makefile.am
> +++ b/grub-core/Makefile.am
> @@ -66,7 +66,9 @@ CLEANFILES += grub_script.yy.c grub_script.yy.h
> 
>  include $(srcdir)/Makefile.core.am
> 
> +if !COND_arm64
>  KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/cache.h
> +endif
>  KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/command.h
>  KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/device.h
>  KERNEL_HEADER_FILES += $(top_srcdir)/include/grub/disk.h

