Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kYFpp-0000lv-Ar
	for mharc-grub-devel@gnu.org; Thu, 29 Oct 2020 17:51:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40472)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kYFpm-0000lY-8h
 for grub-devel@gnu.org; Thu, 29 Oct 2020 17:51:51 -0400
Received: from mail-pf1-x442.google.com ([2607:f8b0:4864:20::442]:40669)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kYFpj-00057u-Ej
 for grub-devel@gnu.org; Thu, 29 Oct 2020 17:51:49 -0400
Received: by mail-pf1-x442.google.com with SMTP id w21so3498303pfc.7
 for <grub-devel@gnu.org>; Thu, 29 Oct 2020 14:51:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=K0rfo5kwTd4zeONCTPOJDjqIG7rHX1x4Fj2Yp5NmSI8=;
 b=eO053kHF8nXdenD7ig2jAQBfzhjIrOfRDgnPMNAZylvfvAgO8rHSiRftH1ebIHeG04
 Zij/lfm3Xgle8p1HoMzPhF6HIYjWXvXlxKqonLZw+oumkv7F6dGerEAyEzmP6VPmALoT
 FlOOg0baFmElnH6kqM2JrdDHzlpe/CdlttLC0X57P6CWovesBVplCZtCifIVbzWOMSAm
 KuLVT3ZpR052rJSbYT/n+p9YiZAQMZ6MRv6n9uy77+rUO0DDu/hzI6ZX1hmZHaPmlMQA
 nsSU0UDshEnnRPbaVWBjpc2xldV8+gxeRvVHV1s9CQpnmChgsfxD/VasgGmTBe9K3uuM
 9g4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=K0rfo5kwTd4zeONCTPOJDjqIG7rHX1x4Fj2Yp5NmSI8=;
 b=gquBsUOtoqI3e9McmoiZMbh3+YQfwsKyNAmBiD1BOrN6fpmpVkXyXoqdgm4j9NU6X1
 Vk0nkSyQW04JipmHcZ3DPqK4uvqMjTNPUhQ+6V5uNqqzE+5iHdZfRgRgtYM1kBSbwEk8
 V8xVzFwOD9et/gEGeqGzO2m1hkO6YttQ0jK+/1Hj5aY4S34lX0OQQkOZ0GzyD5HqTPUn
 psXeMMQUSBcrfEaaSM7c/HcCQO03KMdTu+oClAmWfmalg2t+Gt3H+GT82QhZR0AA9W+w
 YmQZJxL8o3zp4cWzoANXi2rQIMYsK8Uuro7ZkD3qUcy6BwqQiTnxCtp+VJI7EUlgE0QR
 qMYg==
X-Gm-Message-State: AOAM532VWJEvo7A6QMVXU1wZRikfUdUlpKL5iDV9hIqblkikgiHEwUIu
 LDKLvCyEGLWnWoPgrHJvPHsfZg==
X-Google-Smtp-Source: ABdhPJxUskWiCCiiucgTk1KAGGcwNf5fEQeiil07pLdSfYjuFik4EiKYo0OkBkRAQ9LE06dTGxMZOQ==
X-Received: by 2002:a63:3041:: with SMTP id w62mr5781462pgw.166.1604008305752; 
 Thu, 29 Oct 2020 14:51:45 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:aaec:9b00:a660:23be:a82a:dcf2])
 by smtp.gmail.com with ESMTPSA id z7sm4233907pfz.5.2020.10.29.14.51.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 29 Oct 2020 14:51:45 -0700 (PDT)
Date: Thu, 29 Oct 2020 16:51:37 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v3 07/10] cryptodisk: Replace some literals with
 constants in grub_cryptodisk_endecrypt.
Message-ID: <20201029165137.49831dc7@crass-HP-ZBook-15-G2>
In-Reply-To: <20201027180336.55dwapi3sdxoe2lg@tomti.i.net-space.pl>
References: <20201009100122.GH2088@tanuki>
 <cover.1603148098.git.development@efficientek.com>
 <3918a9013156f71e01de05971b5441c0d9d09102.1603148099.git.development@efficientek.com>
 <20201027180336.55dwapi3sdxoe2lg@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::442;
 envelope-from=development@efficientek.com; helo=mail-pf1-x442.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 29 Oct 2020 21:51:51 -0000

On Tue, 27 Oct 2020 19:03:36 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Mon, Oct 19, 2020 at 06:09:55PM -0500, Glenn Washburn wrote:
> > This should improve readability of code by providing clues as to
> > what the value represents.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/cryptodisk.c | 12 +++++++-----
> >  include/grub/types.h        |  3 +++
> >  2 files changed, 10 insertions(+), 5 deletions(-)
> >
> > diff --git a/grub-core/disk/cryptodisk.c
> > b/grub-core/disk/cryptodisk.c index 623f0f396..1a91c2d55 100644
> > --- a/grub-core/disk/cryptodisk.c
> > +++ b/grub-core/disk/cryptodisk.c
> > @@ -297,19 +297,21 @@ grub_cryptodisk_endecrypt (struct
> > grub_cryptodisk *dev, }
> >  	  break;
> >  	case GRUB_CRYPTODISK_MODE_IV_BYTECOUNT64:
> > -	  iv[1] = grub_cpu_to_le32 (sector >> (32 -
> > log_sector_size));
> > +	  /* The IV is the 64 bit byte offset of the sector. */
> > +	  iv[1] = grub_cpu_to_le32 (sector >> (GRUB_TYPE_BIT(iv[0])
> 
> Missing space between macro name and "(".
> 
> > +					       - log_sector_size));
> >  	  iv[0] = grub_cpu_to_le32 ((sector << log_sector_size)
> > -				    & 0xFFFFFFFF);
> > +				    & GRUB_TYPE_MAX(iv[0]));
> >  	  break;
> >  	case GRUB_CRYPTODISK_MODE_IV_BENBI:
> >  	  {
> >  	    grub_uint64_t num = (sector << dev->benbi_log) + 1;
> > -	    iv[sz - 2] = grub_cpu_to_be32 (num >> 32);
> > -	    iv[sz - 1] = grub_cpu_to_be32 (num & 0xFFFFFFFF);
> > +	    iv[sz - 2] = grub_cpu_to_be32 (num >>
> > GRUB_TYPE_BIT(iv[0]));
> 
> Ditto.
> 
> > +	    iv[sz - 1] = grub_cpu_to_be32 (num &
> > GRUB_TYPE_MAX(iv[0]));
> 
> Ditto.
> 
> >  	  }
> >  	  break;
> >  	case GRUB_CRYPTODISK_MODE_IV_ESSIV:
> > -	  iv[0] = grub_cpu_to_le32 (sector & 0xFFFFFFFF);
> > +	  iv[0] = grub_cpu_to_le32 (sector & GRUB_TYPE_MAX(iv[0]));
> 
> Ditto.
> 
> >  	  err = grub_crypto_ecb_encrypt (dev->essiv_cipher, iv, iv,
> >  					 dev->cipher->cipher->blocksize);
> >  	  if (err)
> > diff --git a/include/grub/types.h b/include/grub/types.h
> > index 035a4b528..8b4267ebd 100644
> > --- a/include/grub/types.h
> > +++ b/include/grub/types.h
> > @@ -319,4 +319,7 @@ static inline void grub_set_unaligned64 (void
> > *ptr, grub_uint64_t val)
> >
> >  #define GRUB_CHAR_BIT 8
> 
> I think we should not change the name of this constant. It seems to
> me that it was named in similar way to C/gcc/clang CHAR_BIT and/or
> __CHAR_BIT__. However, I think we should change its definition. It
> should be
> 
>   #define GRUB_CHAR_BIT __CHAR_BIT__

I can add that into this commit.

> Additionally, the build should stop if __CHAR_BIT__ is not defined nor
> GRUB_CHAR_BIT is not equal 8.

I'm not sure exactly how you want that done.

> Last but not least, the GRUB_CHAR_BIT definition should be right
> behind includes in the include/grub/types.h.
> 
> > +#define GRUB_TYPE_BIT(type) (sizeof(type) * GRUB_CHAR_BIT)
> 
> I agree with Patrick, it should be named GRUB_TYPE_BITS.

Patrick says my logic makes sense for him.  I can still change it, yes?

> > +#define GRUB_TYPE_MAX(type) ((2 * ((1ULL << (GRUB_TYPE_BIT(type) -
> > 1)) - 1)) + 1)
> 
> This only works for unsigned types. So, I think we should have three
> (four?) macros here: (GRUB_TYPE_U_MIN? (which is obviously 0)),
> GRUB_TYPE_U_MAX, GRUB_TYPE_S_MIN and GRUB_TYPE_S_MAX.

How about I just rename GRUB_TYPE_MAX to GRUB_TYPE_U_MAX and someone
(you?) can add in the rest?  I'm not sure how I'd do the signed
variants that works across all architectures.

> Daniel

