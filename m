Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VgbEq-0003Pg-Nl
	for mharc-grub-devel@gnu.org; Wed, 13 Nov 2013 09:16:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46580)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VgbEi-0003Ft-H6
	for grub-devel@gnu.org; Wed, 13 Nov 2013 09:16:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VgbEc-0000oh-IJ
	for grub-devel@gnu.org; Wed, 13 Nov 2013 09:16:04 -0500
Received: from mail-wi0-f182.google.com ([209.85.212.182]:52901)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VgbEc-0000od-CJ
	for grub-devel@gnu.org; Wed, 13 Nov 2013 09:15:58 -0500
Received: by mail-wi0-f182.google.com with SMTP id i19so773804wiw.15
	for <grub-devel@gnu.org>; Wed, 13 Nov 2013 06:15:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition
	:content-transfer-encoding:in-reply-to:user-agent;
	bh=/aUHi4stNS6ToJNezdMYim4PdD+nZukY1sFKKHV+RbE=;
	b=btDT7njvjzmhbb4JnbGCFwGxSU18pCEvVGCa8HriDluyr0eDj5KKC60uvhOYWXOT8l
	+syt6MJ6Z11M1DUmCPA7xV5MzbQqeB+DQeUHtbDGtjJqB7gKP9750a6GvOQkUt1x0uJ+
	Cov3OyhWd3C3IITqfZsK1ObmSYJdpWzziGgrwbIebHtgZkkyDQF/+LdkwIlajz3p4a8h
	BqZ59URr0aD2OODRsNNyeXOTF4e4O+3JKdD1gjNpjKlPr3m/yfaXou73BHKuuuPg6myz
	wL+sjIeI0g+TzqdQqVotOrqSxZbpzdjdWSgG5HxniD72mNaOxnZL22WNuNN4KDtNMNFR
	+Pew==
X-Gm-Message-State: ALoCoQldjI11U5L16G+EJwARXOqGJ6kTC0wEPrv64Ez8DFBw18tcKnfwufNF/gJmvDcsKACGTuKo
X-Received: by 10.180.189.132 with SMTP id gi4mr21083777wic.19.1384352157173; 
	Wed, 13 Nov 2013 06:15:57 -0800 (PST)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id pi6sm55498864wic.3.2013.11.13.06.15.55
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Wed, 13 Nov 2013 06:15:56 -0800 (PST)
Date: Wed, 13 Nov 2013 15:16:08 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFT] Use pair of shifts instead of and in ARM code
Message-ID: <20131113141608.GT1557@rocoto.smurfnet.nu>
References: <5282C111.70100@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <5282C111.70100@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.212.182
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 13 Nov 2013 14:16:10 -0000

On Wed, Nov 13, 2013 at 01:00:17AM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> 1ff and 3fff can't be easily loaded on ARM. This patch replaces load+and
> with pair of shift to keep only wanted bits.
 
Actually, on ARMv7 we could just use MOVW instead:

> diff --git a/grub-core/kern/arm/cache_armv7.S
> b/grub-core/kern/arm/cache_armv7.S
> index 0c16b10..454bad3 100644
> --- a/grub-core/kern/arm/cache_armv7.S
> +++ b/grub-core/kern/arm/cache_armv7.S
> @@ -58,11 +64,17 @@ clean_invalidate_dcache:
>         @ read current cache information
>         mrc     p15, 1, r8, c0, c0, 0   @ Read CCSIDR
>         lsr     r3, r8, #13             @ Number of sets -1
> -       ldr     r9, =0x3fff
	movw	r9, #0x3fff
> -       and     r3, r3, r9
> +
> +       @ Keep only 14 bits of r3
> +       lsl     r3, r3, #18
> +       lsr     r3, r3, #18
> +
>         lsr     r4, r8, #3              @ Number of ways -1
> -       ldr     r9, =0x1ff
	movw	r9, #0x1ff
> -       and     r4, r4, r9
> +
> +       @ Keep only 9  bits of r4
> +       lsl     r4, r4, #23
> +       lsr     r4, r4, #23
> +
>         and     r7, r8, #7              @ log2(line size in words) - 2
>         add     r7, r7, #2              @  adjust
>         mov     r8, #1
> 

/
    Leif

