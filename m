Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kb76Q-0002DW-Gi
	for mharc-grub-devel@gnu.org; Fri, 06 Nov 2020 14:08:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34934)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kb76P-0002CR-56
 for grub-devel@gnu.org; Fri, 06 Nov 2020 14:08:49 -0500
Received: from mail-pf1-x441.google.com ([2607:f8b0:4864:20::441]:40545)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kb76M-00029g-Ms
 for grub-devel@gnu.org; Fri, 06 Nov 2020 14:08:48 -0500
Received: by mail-pf1-x441.google.com with SMTP id 72so2219245pfv.7
 for <grub-devel@gnu.org>; Fri, 06 Nov 2020 11:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=Wgwwth3Zt7YNUxxgOOXN6nbqUZDOBkcW2VGxCgIIfQ4=;
 b=EBmsdNn1kh7g/CMIbiGkNe13rjXOHnkyiOd8Dun2rw0xR45uIB77qNKRl2oeIB9Lp9
 sTB5VPBMlb1ovlRyGgjztjPtUsjnRUTnt8YaksXmgffg7RxBWoQXwkwf6R+6NekrWcky
 ybkv9hV9M2j7BILEusGGRvCrewl29VwEzWcMVrYWO4ZgaQ9TB4LYlbnUymqGZs+Ly9SY
 e9UnWT66QsMHkB3gJQf2ZmHcR/kZE/RYfsRPgsWtRRefhwtwTqBZ59V1VrfAl5AdeuAZ
 lCQ1/iD6Qi2L649V1WS+OH16CTRvi1lLCGKKKRexorQPUje6+8LyPOoqHPAqvSqhv0fn
 3wgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=Wgwwth3Zt7YNUxxgOOXN6nbqUZDOBkcW2VGxCgIIfQ4=;
 b=SmpFxTofr1wtFCb86/qYx0aDvWxg4n0yY5teyWMXQXHrEF5t/w9i+S3hNgyXf1Zdtx
 TmJutcLTEp9kTARi9rol95eeCEaIMGfFLrXyrsz6PV0MWV+cdYijdoL8uY/zLdJcVcMG
 fH7pYW6Jnr0dTOg5YJRLjOwo+nXIYRwjfzwmaiD4UIX7/px6o5szSt8Me4j70cWAXJjJ
 Zwl6kx71Q/HFHEIQU1ZvjhVqyGq3kvJ6yCTaRdg3hMJHg2bis3HpOhLHPiT4XuGW76PN
 OcQ3C/Uz6M2o2slx17kMA2/MzDZd5vUFd3VL6DqtM39/U8dA2wKWRKIs3cD38jUBEWnZ
 kuMg==
X-Gm-Message-State: AOAM530//vg3+to+F6QZxrIQc4a1vTTQlR5K3pGdr6kG6XYXiKzdHZNZ
 ZFqhrFO4zVsFzJh58xin9bzb7LU2Taqa/kOl
X-Google-Smtp-Source: ABdhPJzkHnnzrbZBY+AIY5YtlIYNARIy39xq+airurKamcs3JPgMugYzWIDGw7VEAbdGd8QDYfkFPA==
X-Received: by 2002:a17:90b:1098:: with SMTP id
 gj24mr1083370pjb.140.1604689724897; 
 Fri, 06 Nov 2020 11:08:44 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.44.103])
 by smtp.gmail.com with ESMTPSA id 5sm3018337pfx.63.2020.11.06.11.08.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 Nov 2020 11:08:44 -0800 (PST)
Date: Fri, 6 Nov 2020 13:08:28 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v3 06/10] cryptodisk: Properly handle non-512 byte sized
 sectors.
Message-ID: <20201106130810.54c48e31@crass-HP-ZBook-15-G2>
In-Reply-To: <20201030204714.dslalmta4ayavnk7@tomti.i.net-space.pl>
References: <20201009100122.GH2088@tanuki>
 <cover.1603148098.git.development@efficientek.com>
 <6fe26ba56862040d53b03d3d83f393e89156505b.1603148099.git.development@efficientek.com>
 <20201030204714.dslalmta4ayavnk7@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::441;
 envelope-from=development@efficientek.com; helo=mail-pf1-x441.google.com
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
X-List-Received-Date: Fri, 06 Nov 2020 19:08:49 -0000

On Fri, 30 Oct 2020 21:47:14 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Mon, Oct 19, 2020 at 06:09:54PM -0500, Glenn Washburn wrote:
> > By default, dm-crypt internally uses an IV that corresponds to
> > 512-byte sectors, even when a larger sector size is specified. What
> > this means is that when using a larger sector size, the IV is
> > incremented every sector. However, the amount the IV is incremented
> > is the number of 512 byte blocks in a sector (ie 8 for 4K sectors).
> > Confusingly the IV does not corespond to the number of, for
> > example, 4K sectors. So each 512 byte cipher block in a sector will
> > be encrypted with the same IV and the IV will be incremented
> > afterwards by the number of 512 byte cipher blocks in the sector.
> >
> > There are some encryption utilities which do it the intuitive way
> > and have the IV equal to the sector number regardless of sector
> > size (ie. the fifth sector would have an IV of 4 for each cipher
> > block). And this is supported by dm-crypt with the iv_large_sectors
> > option and also cryptsetup as of 2.3.3 with the --iv-large-sectors,
> > though not with LUKS headers (only with --type plain). However,
> > support for this has not been included as grub does not support
> > plain devices right now.
> >
> > One gotcha here is that the encrypted split keys are encrypted with
> > a hard- coded 512-byte sector size. So even if your data is
> > encrypted with 4K sector sizes, the split key encrypted area must
> > be decrypted with a block size of 512 (ie the IV increments every
> > 512 bytes). This made these changes less aestetically pleasing than
> > desired.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/cryptodisk.c | 52
> > ++++++++++++++++++++++--------------- grub-core/disk/luks.c       |
> >  5 ++-- grub-core/disk/luks2.c      |  7 ++++-
> >  include/grub/cryptodisk.h   |  8 +++++-
> >  4 files changed, 47 insertions(+), 25 deletions(-)
> >
> > diff --git a/grub-core/disk/cryptodisk.c
> > b/grub-core/disk/cryptodisk.c index a3d672f68..623f0f396 100644
> > --- a/grub-core/disk/cryptodisk.c
> > +++ b/grub-core/disk/cryptodisk.c
> > @@ -224,7 +224,8 @@ lrw_xor (const struct lrw_sector *sec,
> >  static gcry_err_code_t
> >  grub_cryptodisk_endecrypt (struct grub_cryptodisk *dev,
> >  			   grub_uint8_t * data, grub_size_t len,
> > -			   grub_disk_addr_t sector, int do_encrypt)
> > +			   grub_disk_addr_t sector, grub_size_t
> > log_sector_size,
> > +			   int do_encrypt)
> >  {
> >    grub_size_t i;
> >    gcry_err_code_t err;
> > @@ -237,7 +238,7 @@ grub_cryptodisk_endecrypt (struct
> > grub_cryptodisk *dev, return (do_encrypt ? grub_crypto_ecb_encrypt
> > (dev->cipher, data, data, len) : grub_crypto_ecb_decrypt
> > (dev->cipher, data, data, len));
> >
> > -  for (i =3D 0; i < len; i +=3D (1U << dev->log_sector_size))
> > +  for (i =3D 0; i < len; i +=3D (1U << log_sector_size))
> >      {
> >        grub_size_t sz =3D ((dev->cipher->cipher->blocksize
> >  			 + sizeof (grub_uint32_t) - 1)
> > @@ -270,7 +271,7 @@ grub_cryptodisk_endecrypt (struct
> > grub_cryptodisk *dev, if (!ctx)
> >  	      return GPG_ERR_OUT_OF_MEMORY;
> >
> > -	    tmp =3D grub_cpu_to_le64 (sector <<
> > dev->log_sector_size);
> > +	    tmp =3D grub_cpu_to_le64 (sector << log_sector_size);
> >  	    dev->iv_hash->init (ctx);
> >  	    dev->iv_hash->write (ctx, dev->iv_prefix,
> > dev->iv_prefix_len); dev->iv_hash->write (ctx, &tmp, sizeof (tmp));
> > @@ -281,14 +282,23 @@ grub_cryptodisk_endecrypt (struct
> > grub_cryptodisk *dev, }
> >  	  break;
> >  	case GRUB_CRYPTODISK_MODE_IV_PLAIN64:
> > -	  iv[1] =3D grub_cpu_to_le32 (sector >> 32);
> > -	  /* FALLTHROUGH */
> >  	case GRUB_CRYPTODISK_MODE_IV_PLAIN:
> > -	  iv[0] =3D grub_cpu_to_le32 (sector & 0xFFFFFFFF);
> > +	  /*
> > +	   * The IV is a 32 or 64 bit value of the dm-crypt native
> > sector
> > +	   * number. If using 32 bit IV mode, zero out the most
> > significant
> > +	   * 32 bits.
> > +	   */
> > +	  {
> > +	    grub_uint64_t *iv64 =3D (grub_uint64_t *)iv;
>=20
> ./configure --target=3Darm-linux-gnueabihf --with-platform=3Dcoreboot ...
> make
>=20
> ...and you get this:
>=20
>   disk/cryptodisk.c: In function =E2=80=98grub_cryptodisk_endecrypt=E2=80=
=99:
>   disk/cryptodisk.c:292:28: error: cast increases required alignment
> of target type [-Werror=3Dcast-align] grub_uint64_t *iv64 =3D
> (grub_uint64_t *)iv; ^
>   cc1: all warnings being treated as errors
>=20
> I think every 32-bit build will/may fail. It seems to me that
>   (grub_uint64_t *)(void *) iv;
> or
>   (grub_uint64_t *)(grub_addr_t) iv;
> should help.

I'm having issues building for arm-linux-gnueabihf, so I can't
effectively test this.  This code does compile for
--target=3Di386 --with-platform=3Dpc, which I believe is 32-bit.

Since I can't test your suggestion, I can't verify that it works.
However, I suspect it may get rid of the compiler problem, but not
solve the underlying issue, which is that iv may not be 8-byte aligned.
My guess is that if the compiler message goes away you could get a
crash at the next line if iv is not 8-byte aligned.  Can you see if the
warning disappears if you define iv like this:

  grub_uint32_t iv[(GRUB_CRYPTO_MAX_CIPHER_BLOCKSIZE + 3) / 4]
  __attribute__((aligned(sizeof(grub_uint64_t))));

I'm not sure the best way to handle this the "grub way". Do you see a
better way to do this?

Glenn

