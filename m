Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hYCGg-0001L4-OA
	for mharc-grub-devel@gnu.org; Tue, 04 Jun 2019 12:26:34 -0400
Received: from eggs.gnu.org ([209.51.188.92]:39577)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hYCGe-0001IV-8r
	for grub-devel@gnu.org; Tue, 04 Jun 2019 12:26:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hYCGc-0004KL-FI
	for grub-devel@gnu.org; Tue, 04 Jun 2019 12:26:32 -0400
Received: from mail-wr1-x442.google.com ([2a00:1450:4864:20::442]:45094)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1hYCGc-0004Ik-6R
	for grub-devel@gnu.org; Tue, 04 Jun 2019 12:26:30 -0400
Received: by mail-wr1-x442.google.com with SMTP id f9so1783219wre.12
	for <grub-devel@gnu.org>; Tue, 04 Jun 2019 09:26:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=NMvdbxA7JvoxFefGDz97P09/905Oa5uxwP/TZdaPRo4=;
	b=JaDHQJLO+Wd0wraDTr0d/l4fS+KuhBBAmQb8keoC7p0MkHcF0GYJ0H7471fed2qCrC
	HmKTrFtyxhMJrOqgE3Tx9m5jPngs4xz87NhlXB+IjDEs8LGPC+bM0I6FRp6AO2As7Jr5
	33ZnYvsy7LqwLNp4Y5MQtl+j6LOTLVxeZajwd0aALZbTKqMF16Xnkk4KK/SfAOJZJDOC
	ogD8JZbW4xF8OsZldKXYJbjKaG9ZLjGhenuciRnFoXB+6VR1cdJwMMr8OJIY5wvOYwIB
	M29AP9yhyo4zszsC18X3wTGeZVjpLsfrarSjXMty2uhSASRtrEoGda3hu2nHrQlNBFTr
	NY2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=NMvdbxA7JvoxFefGDz97P09/905Oa5uxwP/TZdaPRo4=;
	b=G1iJYFA3Ogm1uRpbEzOJAjYgKhgUi+yqil9dZvleIjC0y//HX9rrIO0wAk13RR1Eiq
	TYEs17BnjFgRlYiOl1EIrKA1h6Mv09ZvQMgmc+VUC/jyUJ6EQO2vT7VkSF6eDYY4IGQ+
	OPtBrPPAWEk9ZRLwPoE81cQdKxCCSUQ173SLvRGHR/pkRwKuWA8kxR7Ik+0i5E0J63G3
	iHU6le4N25ifWiCmWxwnmD/RbtFukpjYqk6sHxV9Hiu38owzC4ICOWcSGfEwstWl5fUk
	5QlzOV3ev2llVXGuAvOb772A3UOe/RViWj+TUYtuPPtpwwXkygmmv5stiDUTMwpRN1bw
	/3oA==
X-Gm-Message-State: APjAAAXdbhcwlK4RRMGRR/maodQfBIEArp2uCeeLdeOtU/uR3LVf50cX
	2c44F+P2IdPKYFiAFGob0b5fvQ==
X-Google-Smtp-Source: APXvYqzYckrEv3IYv996Qb1ZW+bQ6B7DLCwW5XoUFyvH40fL6NXv2vwDEQqwuWl615O70i8zvSqpng==
X-Received: by 2002:a05:6000:1c6:: with SMTP id
	t6mr22142534wrx.236.1559665588363; 
	Tue, 04 Jun 2019 09:26:28 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	g11sm15865222wrq.89.2019.06.04.09.26.27
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 04 Jun 2019 09:26:27 -0700 (PDT)
Date: Tue, 4 Jun 2019 17:26:26 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Alexander Graf <agraf@csgraf.de>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3 09/10] travis: Disable MIPS target
Message-ID: <20190604162626.jb5x2oogupfrlxfi@bivouac.eciton.net>
References: <20190604102734.1525-1-agraf@csgraf.de>
	<20190604102734.1525-10-agraf@csgraf.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190604102734.1525-10-agraf@csgraf.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::442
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
X-List-Received-Date: Tue, 04 Jun 2019 16:26:33 -0000

On Tue, Jun 04, 2019 at 12:27:33PM +0200, Alexander Graf wrote:
> The MIPS target currently does not compile due to the following error
> message:
> 
>   configure: error: could not force big-endian
> 
> If anyone cares enough about MIPS to fix it up, be my guest and revert
> this commit afterwards. For now, we really need to move forward with
> a fully successful travis run to ensure that we catch regressions early
> on.

Having looked into this, I could possibly stitch something together.

As Alex and I found in parallel, the fault mentioned above is caused
by configure failing to identify the target (ending up with
mips-unknown-elf), and it then falling back to use the host cc for the
tests.

The way to work around that is to fully override the target
specification (--target=mips-linux, --target=mips64-linux). But a
further complication is that mips and mips64 use different
toolchains. And --target=mips*el-linux fails in the original way, so
we'd also need to override the toolchain name.

And then there are the different platforms: yeeloong, fuloong,
loongson, arc, qemu_mips.

So in order to enable CI for mips, we would need to:
- add the mips-linux toolchain from the same location as the others
- split up 64-bit and 32-bit targets into different jobs
- fix overriding toolchain name to support -el flavours with this
  prebuilt toolchain. (Or revamp toolchain support in some other way.)
and the killer
- figure out which cpu/platform combos actually make sense

But until someone steps up to clean up and look after mips, from my
point of view:
Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>

> Signed-off-by: Alexander Graf <agraf@csgraf.de>
> ---
>  .travis.yml | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/.travis.yml b/.travis.yml
> index 5867efea5..b63a992aa 100644
> --- a/.travis.yml
> +++ b/.travis.yml
> @@ -112,10 +112,13 @@ matrix:
>        env:
>          - GRUB_TARGETS="ia64-efi"
>          - CROSS_TARGETS="ia64-linux"
> -    - name: "mips"
> -      env:
> -        - GRUB_TARGETS="mips-arc mipsel-arc mipsel-qemu_mips-elf mips-qemu_mips-flash"
> -        - CROSS_TARGETS="mips64-linux"
> +    # MIPS fails with the following error currently. If anyone cares about MIPS
> +    # testing, please reenable it after resolving the problem:
> +    #    configure: error: could not force big-endian
> +    #- name: "mips"
> +    #  env:
> +    #    - GRUB_TARGETS="mips-arc mipsel-arc mipsel-qemu_mips-elf mips-qemu_mips-flash"
> +    #    - CROSS_TARGETS="mips64-linux"
>      - name: "arm"
>        env:
>          - GRUB_TARGETS="arm-coreboot-vexpress arm-efi arm-uboot"
> -- 
> 2.16.4
> 

