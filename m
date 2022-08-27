Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oRzFk-0004HG-E5
	for mharc-grub-devel@gnu.org; Sat, 27 Aug 2022 13:05:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56952)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oRzFg-0004Fb-9o
 for grub-devel@gnu.org; Sat, 27 Aug 2022 13:05:44 -0400
Received: from mail-qt1-x833.google.com ([2607:f8b0:4864:20::833]:33694)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oRzFc-0002df-FG
 for grub-devel@gnu.org; Sat, 27 Aug 2022 13:05:44 -0400
Received: by mail-qt1-x833.google.com with SMTP id cb8so3482186qtb.0
 for <grub-devel@gnu.org>; Sat, 27 Aug 2022 10:05:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=8alIHa7Zn3rme7hCgJN6+zmIt3hCdNlP+BakfxYr9WY=;
 b=FyCmgSP1R1d4yT0esY/tnwHYfb4g0UUf9BTpk3wkup4UTgp7vdTcDZxjK64LZIIxeA
 yP/Ah917UQPTzu0x6O9mKfhIEcpVgbnLjIy41i1Ee7UNbR4toTwQE9IFoSZVcimEHFkX
 RWZkWTfcLoFee6hCJc42GL3WfUSxj5TU8c89wrosYHX2pPW9oJwfAhwV/+GNDmdv1Bl4
 Vz8Rt0DXNZ7hKfKe/3WS/vqv+iEMNBi/pfDu8cGFhlMPiZkSasKACpwMtHzhdzzPVIpv
 llggaSPDdmZtLM2Rf13RAAB2jqtrRAvmJfdo4jvrSoC8aFmQit2gfu/4mQ81iY4+7aRt
 MV0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=8alIHa7Zn3rme7hCgJN6+zmIt3hCdNlP+BakfxYr9WY=;
 b=pDTlqSscDtQbXATeqzou0oTg2F+8cz8457C94ohfs1a49BMW5GobGTxaQ3D5ez5259
 8pocdEtMKzDY2z0ajWk0tsPanw7sqXUAujjtgbUUg4VHHzfA1Ps1BQh046UzmRrxaz86
 iKka0yMnEaXKtnsaYKFnioTNrjstawLP5bESGKQr5POrdpQ5+aw8Rv2vW6haAxXMPWek
 owthVxf4Z8Ng7N/6vC/IkvNQDYVjjYEo5skuxfGkbMHeUhT+W49GCKv/hePHCwp4PcbF
 UbLjuL3g7WLsYCAjG6QJTvNwT4TQnLmc1Wxmeq4jQE8ZFabCQKBupWqLCgk4SuEzaUVM
 fQ2A==
X-Gm-Message-State: ACgBeo3iG7651l5TJCGnLMxnycAJ17bfjgWFGDcCLr8NTtY14nH/grVz
 e32ayVLOw8upSIJXyFRIMi+jLabMKiRLhA==
X-Google-Smtp-Source: AA6agR5sA4OVTavjWBwr83MOo/k5ORn2kxHALGJgzn28vvrwxRqzy2idb9y4kv68w7T89f4tpKl2Kg==
X-Received: by 2002:ac8:59c6:0:b0:344:6f73:da07 with SMTP id
 f6-20020ac859c6000000b003446f73da07mr4056035qtf.199.1661619923138; 
 Sat, 27 Aug 2022 10:05:23 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 ay19-20020a05620a179300b006af08c26774sm2214088qkb.47.2022.08.27.10.05.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 27 Aug 2022 10:05:23 -0700 (PDT)
Date: Sat, 27 Aug 2022 12:05:19 -0500
From: Glenn Washburn <development@efficientek.com>
To: Maxim Fomin <maxim@fomin.one>, "grub-devel@gnu.org" <grub-devel@gnu.org>
Cc: "ps@pks.im" <ps@pks.im>
Subject: Re: [PATCH v6 1/1] plainmount: Support plain encryption mode
Message-ID: <20220827120519.262d4c06@crass-HP-ZBook-15-G2>
In-Reply-To: <E0MUwj-Y3ZOKmEG6Pt2fIhHnDAIhBIV0AnnNDzSseXbEo47eSX-s1Nm0FLAC8FH6lvdPVF-BYEmCl3iWery_RoohohKn9UhfcjKwPlZAk7Q=@fomin.one>
References: <A4xXyFnWk7olgGo4EprgiU_Vez1zS5a0qiEdkWAo6CV2U8h6SBjIW9EH7tcIbTr-He_9Iw03Mb_ePxgCSk_WpEZtl8PkcV_m3_wO90kBVuI=@fomin.one>
 <20220823011417.2598923f@crass-HP-ZBook-15-G2>
 <E0MUwj-Y3ZOKmEG6Pt2fIhHnDAIhBIV0AnnNDzSseXbEo47eSX-s1Nm0FLAC8FH6lvdPVF-BYEmCl3iWery_RoohohKn9UhfcjKwPlZAk7Q=@fomin.one>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::833;
 envelope-from=development@efficientek.com; helo=mail-qt1-x833.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 27 Aug 2022 17:05:44 -0000

On Sat, 27 Aug 2022 12:06:30 +0000
Maxim Fomin <maxim@fomin.one> wrote:

> ------- Original Message -------
> On Tuesday, August 23rd, 2022 at 6:14 AM, Glenn Washburn <development@efficientek.com> wrote:
> > > +/ Hashes a password into a key and stores it with cipher. /
> > > +static grub_uint8_t
> > > +plainmount_configure_password (grub_cryptodisk_t dev, const char *hash,
> > > + grub_uint8_t *key_data, grub_size_t key_size)
> >
> >
> > Why does the return type changed from v5? I like it was better before,
> > and I'm thinking the signature should be more like hash() in
> > cryptsetup, that is have password and password_size arguments, to get
> > rid of the non-NULL byte assumption. Moving the password asking code
> > out of this function is fine though.
> 
> I changed signature because configure_password() modifies password data sent from the caller.
> It does so in a such way, that new pointer must be returned (that's what I was thinking when
> changing function signature). This does not happen with the configure_keyfile() because it
> does not modify the buffer. So, moving the call to setkey() into the main func (out from
> configure_password() and configure_keyfile()) required changing one of the function signatures.
> I will reconsider this issue to make signatures look like hash() in cryptsetup and also will
> check the issue with NULL byte.
> 
> >
> > > + grub_printf_ (N_("warning: hash is ignored if keyfile is specified\n"));
> > > +
> > > + /* Warn if -p option is specified with keyfile /
> > > + if (state[OPTION_PASSWORD].set && state[OPTION_KEYFILE].set)
> > > + grub_printf_ (N_("warning: password specified with -p option "
> > > + "is ignored if keyfile is provided\n"));
> > > +
> > > + / Warn of -O is provided without keyfile /
> > > + if (state[OPTION_KEYFILE_OFFSET].set && !state[OPTION_KEYFILE].set)
> > > + grub_printf_ (N_("warning: keyfile offset option -O "
> > > + "specified without keyfile option -d\n"));
> > > +
> > > + grub_dprintf ("plainmount", "parameters: cipher=%s, hash=%s, key_size=%"
> > > + PRIuGRUB_SIZE", keyfile=%s, keyfile offset=%"PRIuGRUB_SIZE"\n",
> > > + cipher, hash, key_size, keyfile, keyfile_offset);
> > > +
> > > + err = plainmount_configure_sectors (dev, disk, sector_size);
> > > + if (err != GRUB_ERR_NONE)
> > > + goto exit;
> > > +
> > > + / Configure keyfile or password */
> > > + if (keyfile != NULL)
> > > + {
> > > + err = plainmount_configure_keyfile (keyfile, key_data, key_size, keyfile_offset);
> > > + if (err != GRUB_ERR_NONE)
> > > + goto exit;
> > > + err = plainmount_setkey (dev, key_data, key_size);
> > > + if (err != GRUB_ERR_NONE)
> > > + goto exit;
> > > + }
> > > + else
> > > + {
> > > + hashed_key_data = plainmount_configure_password (dev, hash, key_data, key_size);
> >
> >
> > It looks like you're limiting key_data, which could be a string from
> > -p, to key_size. The cryptsetup code does not appear to do this, so I
> > think this does not work for passwords longer than the hash length.
> 
> In one of the old versions of the patch I removed the option which allowed to set key size
> from password or keyfile. I considered it is strange to specify key size option (-s 512,
> for example) and then implicitly specify different key size from password, hash or keyfile
> argument. I think it was that version of the patch where you pointed on possible buffer
> overflow attack because of this feature.

The password nor should keyfile does not set the keysize, implicitly or
otherwise.

> 
> Also, I am confused about maximum key data and password size allowed by cryptomount.h. It
> limits GRUB_CRYPTODISK_MAX_KEYLEN to 128, GRUB_CRYPTODISK_MAX_PASSPHRASE to 256 and
> GRUB_CRYPTODISK_MAX_KEYFILE_SIZE to 8192. So, it looks like the passphrase (before hashing)
> is limited to 256 bytes, when it is hashed - it is limited to hash size, which cannot be
> larger than 128 bytes. Why then GRUB_CRYPTODISK_MAX_KEYFILE_SIZE is limited to 8192 bytes
> (or bits?)? Also, if password is not hashed (-h plain) then 129 byte password becomes illegal,
> because it is used directly as a key, which is limited to 128 bytes. Am I correct?

The max keyfile size 4096 bytes, and I believe that is the cryptsetup
default compiled in maximum. Yes, an unhashed 129 byte password will be
longer than the max key length, this is okay because it should just be
truncated to keysize. Cryptsetup looks like it fails when the password
using the plain hash is of length _less_ than key size. If it is _more_
than keysize, then its fine, it just copies up to keysize bytes.

As far as keyfiles, plainmount is different than cryptomount, because
keyfile data in plainmount is used as the encryption key, but in
cryptomount its used as the password (ie the keyfile is hashed). I'm
actually not sure if this conforms with cryptsetup, can you verify
this? The documentation doesn't seem to specify.

> 
> > > + if (hashed_key_data == NULL)
> > > + goto exit;
> > > + err = plainmount_setkey (dev, hashed_key_data, key_size);
> > > + if (err != GRUB_ERR_NONE)
> > > + {
> > > + grub_free (hashed_key_data);
> > > + goto exit;
> > > + }
> > > + }
> >
> >
> > I was hoping that when moving plainmount_setkey() out of the
> > plainmount_configure_*() functions that it could be only called once in
> > the code, instead of twice as done here. Why can't we refactor and have
> > this code here:
> >
> > err = plainmount_setkey (dev, key_data, key_size);
> > if (err != GRUB_ERR_NONE)
> > goto exit;
> >
> > Glenn
> 
> I will check this in the next version (see my comment above about changing data buffer
> in one of configure_*() function explaining why I changed the function signature).

Sure that makes sense, but I think having the signature more like hash()
in cryptsetup doesn't have this issue.

Glenn


