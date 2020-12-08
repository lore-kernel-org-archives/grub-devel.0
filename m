Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kmUGZ-00026q-2e
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2020 23:06:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:47690)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kmUGY-00026j-4A
 for grub-devel@gnu.org; Mon, 07 Dec 2020 23:06:18 -0500
Received: from mail-ot1-x343.google.com ([2607:f8b0:4864:20::343]:42440)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kmUGW-0005FU-Eb
 for grub-devel@gnu.org; Mon, 07 Dec 2020 23:06:17 -0500
Received: by mail-ot1-x343.google.com with SMTP id 11so14706361oty.9
 for <grub-devel@gnu.org>; Mon, 07 Dec 2020 20:06:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=FMeQd4gmkVDm7BQZReyE7lVCteXBq+NdwqgXzV2u+2M=;
 b=PWqwAdefzspSqVAIvcoeWJdU0wELQKH5nkMxv4RxUb4XpcJ+d1BHa7SPOwl3X4AIVK
 Gh0K7eXObf9gwJ15zPrye0/7BMs8yD7KYgmjLY75Tx8BiCuNcbvbfhnF8wrQUosfhHqK
 HBLT1LqB0Xxt94fPeaIlkKp6L1yCYXjOopi3gFrtnVRZWohyKHabTB6BuLvUgy99P5UB
 OJWSCOAThpjkHU/JbPWRVsImx3HCkYCnsFYvugtBDbxZcZqXis2cjAJOAor9uaGdIB/z
 nH/JPTgqEOl6T/8SD9222P0LRC7GJwdy5aVmQITDXWngWottfUC1ZfHsd/6deZorJ6sP
 hkMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=FMeQd4gmkVDm7BQZReyE7lVCteXBq+NdwqgXzV2u+2M=;
 b=owFmDwsmxF9LzYOxMYRIVRfoCmlHPk14mDDuWuivbf70+PYhFF47UbR+fH8jsXeZeM
 0/BUkt8C+mavH5fMpW0fyLx996b0pNGiBevtnCOXI7V/0ZKwBekSsulwTk4A9zHoNdOv
 6wPEP+PGA5M06pn5J5VT8cBhomzKr1IVmy/mYQrM0LqzyRJHQsjTRcfuoFLDX6PjlTLg
 5xX3iAtfhf5NH0mbQZfFnU3G/Llgv6wZffM4WbQQGK0qQHMLEWxJ9QeEkfMPCLwa8R5E
 BlcDlPEdNIfaTkXOIUqJJ0BUAtr7m3OPS7MuThSTdWgw4qZS5rvmUAAtxZLztPNl3jMN
 WM8g==
X-Gm-Message-State: AOAM532ulabuCRNoUuPCq8dzrKKYZeBZcu6wwNt+7pM2NBhAyPYqjy8/
 yWZjTXozr05b8lvbcSXyjk219w==
X-Google-Smtp-Source: ABdhPJx12zOhebYSrg9DthaGrNHEpCUx6C+isG5wPGPY3U1wyJDzMSLRokwv7IQK61qZfMHcBCABIA==
X-Received: by 2002:a9d:3be3:: with SMTP id k90mr15561158otc.50.1607400375225; 
 Mon, 07 Dec 2020 20:06:15 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id t24sm345963oou.4.2020.12.07.20.06.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2020 20:06:15 -0800 (PST)
Date: Mon, 7 Dec 2020 22:06:13 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v7 09/17] cryptodisk: Add macros
 GRUB_TYPE_U_MAX/MIN(type) to replace literals
Message-ID: <20201207220613.4e968135@crass-HP-ZBook-15-G2>
In-Reply-To: <20201207202209.uppujarbd4cscybd@tomti.i.net-space.pl>
References: <cover.1604723348.git.development@efficientek.com>
 <cover.1607098915.git.development@efficientek.com>
 <d18993a638415ceead1deea626a619a325354b6e.1607098915.git.development@efficientek.com>
 <20201207202209.uppujarbd4cscybd@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::343;
 envelope-from=development@efficientek.com; helo=mail-ot1-x343.google.com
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
X-List-Received-Date: Tue, 08 Dec 2020 04:06:18 -0000

On Mon, 7 Dec 2020 21:22:09 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Dec 04, 2020 at 10:43:38AM -0600, Glenn Washburn wrote:
> > Add GRUB_TYPE_U_MAX/MIN(type) macros to get the max/min values for
> > an unsigned number with size of type.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> 
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> 
> But one nit below...
> 
> > ---
> >  grub-core/disk/cryptodisk.c | 8 ++++----
> >  include/grub/types.h        | 7 +++++++
> >  2 files changed, 11 insertions(+), 4 deletions(-)
> >
> > diff --git a/grub-core/disk/cryptodisk.c
> > b/grub-core/disk/cryptodisk.c index 0e955a020..5aa0c4720 100644
> > --- a/grub-core/disk/cryptodisk.c
> > +++ b/grub-core/disk/cryptodisk.c
> > @@ -284,23 +284,23 @@ grub_cryptodisk_endecrypt (struct
> > grub_cryptodisk *dev, iv[1] = grub_cpu_to_le32 (sector >>
> > GRUB_TYPE_BITS (iv[0])); /* FALLTHROUGH */
> >  	case GRUB_CRYPTODISK_MODE_IV_PLAIN:
> > -	  iv[0] = grub_cpu_to_le32 (sector & 0xFFFFFFFF);
> > +	  iv[0] = grub_cpu_to_le32 (sector & GRUB_TYPE_U_MAX
> > (iv[0])); break;
> >  	case GRUB_CRYPTODISK_MODE_IV_BYTECOUNT64:
> >  	  iv[1] = grub_cpu_to_le32 (sector >> (GRUB_TYPE_BITS
> > (iv[1])
> >  					       -
> > dev->log_sector_size)); iv[0] = grub_cpu_to_le32 ((sector <<
> > dev->log_sector_size)
> > -				    & 0xFFFFFFFF);
> > +				    & GRUB_TYPE_U_MAX (iv[0]));
> >  	  break;
> >  	case GRUB_CRYPTODISK_MODE_IV_BENBI:
> >  	  {
> >  	    grub_uint64_t num = (sector << dev->benbi_log) + 1;
> >  	    iv[sz - 2] = grub_cpu_to_be32 (num >> GRUB_TYPE_BITS
> > (iv[0]));
> > -	    iv[sz - 1] = grub_cpu_to_be32 (num & 0xFFFFFFFF);
> > +	    iv[sz - 1] = grub_cpu_to_be32 (num & GRUB_TYPE_U_MAX
> > (iv[0])); }
> >  	  break;
> >  	case GRUB_CRYPTODISK_MODE_IV_ESSIV:
> > -	  iv[0] = grub_cpu_to_le32 (sector & 0xFFFFFFFF);
> > +	  iv[0] = grub_cpu_to_le32 (sector & GRUB_TYPE_U_MAX
> > (iv[0])); err = grub_crypto_ecb_encrypt (dev->essiv_cipher, iv, iv,
> >  					 dev->cipher->cipher->blocksize);
> >  	  if (err)
> > diff --git a/include/grub/types.h b/include/grub/types.h
> > index 9989e3a16..0542011cc 100644
> > --- a/include/grub/types.h
> > +++ b/include/grub/types.h
> > @@ -161,6 +161,13 @@ typedef grub_int32_t	grub_ssize_t;
> >  #endif
> >  # define GRUB_LONG_MIN (-GRUB_LONG_MAX - 1)
> >
> > +/*
> > +  Cast to unsigned long long so that the "return value" is always
> > a consistent
> > +  type and to ensure an unsigned value regardless of type
> > parameter.
> > + */
> 
> Incorrect comment formatting...

I'll fix it, and get it right one of these days.

> > +#define GRUB_TYPE_U_MAX(type) ((unsigned long long)((typeof
> > (type))(~0))) +#define GRUB_TYPE_U_MIN(type) 0ULL
> > +
> >  typedef grub_uint64_t grub_properly_aligned_t;
> >
> >  #define GRUB_PROPERLY_ALIGNED_ARRAY(name, size)
> > grub_properly_aligned_t name[((size) + sizeof
> > (grub_properly_aligned_t) - 1) / sizeof (grub_properly_aligned_t)]
> 
> Daniel

