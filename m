Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ggRfg-0007tC-Kq
	for mharc-grub-devel@gnu.org; Mon, 07 Jan 2019 04:58:12 -0500
Received: from eggs.gnu.org ([209.51.188.92]:52557)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ggRfe-0007rU-5S
	for grub-devel@gnu.org; Mon, 07 Jan 2019 04:58:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ggRfd-0005p7-8w
	for grub-devel@gnu.org; Mon, 07 Jan 2019 04:58:10 -0500
Received: from mail-wr1-x444.google.com ([2a00:1450:4864:20::444]:36004)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1ggRfc-0005oN-Qe
	for grub-devel@gnu.org; Mon, 07 Jan 2019 04:58:09 -0500
Received: by mail-wr1-x444.google.com with SMTP id u4so42471321wrp.3
	for <grub-devel@gnu.org>; Mon, 07 Jan 2019 01:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=V7HJn/SlRu50BEyk/SD2kT2ioknBhY8UfbGTcgSqR68=;
	b=Qu3HXplYrSp4qc+mwyFlfKMMyVuq1+M09DNfmIxklwbC1vymIuVtf2J4K8aaaLBsv4
	pcNsKzSG1fD/I5sWDzpQtdB12190YMS/tr8IAKfnt6XonYeHDyusrcFrkG4uZNflEL1B
	bI5I6TKukez2h2HA526aBm963uBhW9yloVpik=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=V7HJn/SlRu50BEyk/SD2kT2ioknBhY8UfbGTcgSqR68=;
	b=E5yMH6M6m+yfGgFPByMUsGzDz8mJQYG1ZuGXT6H2YBmL6dYAfZOU5HESMw1RUlWDcv
	bS6jLtDpHEzuvcywLxT93Q8gBWKiZ0/cHHipV1BGU7pz7Z3k2gHxWnuQ6VbK/5leMHEx
	hD/A2Ycj6LCe7sLKWWQo73Cdf8l3cNXSw4pRAMWvnxW+/eQGCMVrxpD5T0UQKMFoRdt/
	c+wxoTbyj4gfHdoH3kHyAgJH2jMaO1drv6kbUgA+VJnFK8ySyeoBGsMNVPcg1+JHN2IB
	z2ufhMTKNPUNyjZVkoNST8mV+6mDrryMhEwxeA+jDWcJXJ6wHRCCac4XHXhpb0nn0LVP
	2bFQ==
X-Gm-Message-State: AJcUukdOub0h02ij+I4mWR0pj7r5mR6ptdv2UtCGjPq9GFk3D8yy89Vd
	jBS87Kut1Y7eJc6LWuKQ/+V4sQ==
X-Google-Smtp-Source: ALg8bN5o1EOnTKku2uJlHf+zM3e3yixfMocRRVeH2UtUTSjn+kXCdRfp6u3fhpwj8vudeAVXjg94cw==
X-Received: by 2002:a5d:4ec1:: with SMTP id s1mr48279362wrv.225.1546855087022; 
	Mon, 07 Jan 2019 01:58:07 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	r77sm8110501wmd.22.2019.01.07.01.58.06
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Mon, 07 Jan 2019 01:58:06 -0800 (PST)
Date: Mon, 7 Jan 2019 09:58:04 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
	Jon Masters <jcm@redhat.com>, Ard Biesheuvel <ard.biesheuvel@linaro.org>
Subject: Re: [PATCH v2 0/2] arm64: Support HP Envy X2
Message-ID: <20190107095804.vmjhqs4kybdxmwm2@bivouac.eciton.net>
References: <20181223025207.40755-1-agraf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181223025207.40755-1-agraf@suse.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::444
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
X-List-Received-Date: Mon, 07 Jan 2019 09:58:11 -0000

On Sun, Dec 23, 2018 at 03:52:05AM +0100, Alexander Graf wrote:
> I got a new toy this week: An HP Envy X2 system. This is one of those shiny
> new Qualcomm Snapdragon based Windows tablet/notebook hybrid things.
> 
> While running Windows on those is actually not a terribly bad experience now
> that WSL is out, I would like to see Linux run on those as well in the future.
> 
> Unfortunately as far as I'm aware so far nobody was able to run self built
> binaries on the built-in UEFI version.
> 
> Turns out, it's a problem with aligning the start of the header to 4k. Once
> we do that, binaries can be loaded just fine and run.
> 
> The reason behind that is simple: Its firmware tries to ensure NX protection
> flags and can do so only when the code is 4K aligned.
> 
> So to maintain compatibility with that device, this patch set just bumps the
> header alignment to 4K always on arm64-efi. This way we improve overall
> compatibility - there surely will be more devices coming with similar
> constraints.
> 
> v1 -> v2:
> 
>   - Remove explicit device wording from patch
>   - Use GRUB_EFI_PAGE_SIZE

Looks good to me, thanks!
Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>
Tested-by: Leif Lindholm <leif.lindholm@linaro.org>

> Alexander Graf (2):
>   mkimage: Simplify header size logic
>   mkimage: arm64-efi: Align first section to page
> 
>  util/mkimage.c | 8 +++-----
>  1 file changed, 3 insertions(+), 5 deletions(-)
> 
> -- 
> 2.12.3
> 

